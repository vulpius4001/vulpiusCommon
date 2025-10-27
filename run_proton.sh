#!/usr/bin/env bash

export PROTON_INSTALL_PATH="${HOME}/.steam/steam/compatibilitytools.d/GE-Proton9-27"
export STEAM_COMPAT_DATA_PATH="${HOME}/.proton/"
export STEAM_COMPAT_CLIENT_INSTALL_PATH="/tmp/temp_proton_steam_dummy"

mkdir -p $STEAM_COMPAT_CLIENT_INSTALL_PATH
mkdir -p $STEAM_COMPAT_DATA_PATH

if [[ "$@" == "-s" ]]; then
    if [[ $EUID -ne 0 ]]; then
        echo "Precisa executar como root."
        exit
    fi

    INSTALLPATH="/usr/local/share/vulpius"
    SELFPATH="$(pwd)/$(basename $0)"
    mkdir -p $INSTALLPATH
    cp $SELFPATH $INSTALLPATH/run_proton.sh
    chmod +x $INSTALLPATH/run_proton.sh
    ln -s $INSTALLPATH/run_proton.sh /usr/local/bin/proton
    chmod +x /usr/local/bin/proton

    echo "[Desktop Entry]
Name=ProtonGE
Comment=Abre usando a versão configurada do ProtonGE em run_proton.sh
MimeType=application/x-ms-dos-executable;application/x-msdownload
Exec=proton %U
Icon=wine
Type=Application
Categories=Utility;" >> /usr/share/applications/run_proton.desktop
    chmod +x /usr/share/applications/run_proton.desktop


    exit
fi

if ! command -v gamemoderun >/dev/null 2>&1; then
    $PROTON_INSTALL_PATH/proton run $*
else
    gamemoderun $PROTON_INSTALL_PATH/proton run $*
fi
