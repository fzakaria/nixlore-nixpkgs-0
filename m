From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Heroic: fix helper programs
Date: Mon, 18 Aug 2025 22:06:53 +0000
Message-ID: <432183.c3198567643@nixpkgs.nixlore.dev>
In-Reply-To: <432183@nixpkgs.nixlore.dev>
References: <432183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432183#issuecomment-3198567643
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @keenanweaver Could you try again with the latest changes?

Yup, looks good now! It's in ProgramData and launching without error.

```
(17:03:58) [INFO]:    [Backend]:         Checking if wine version exists: Proton - proton-ge-bin
(17:03:58) [DEBUG]:   [Backend]:         Running Wine command: cmd /c winepath -u C:\ProgramData\GOG.com\Galaxy\redists\GalaxyCommunication.exe
(17:04:00) [INFO]:    [Backend]:         Checking if wine version exists: Proton - proton-ge-bin
(17:04:00) [DEBUG]:   [Backend]:         Running Wine command: sc create GalaxyCommunication binpath=C:\ProgramData\GOG.com\Galaxy\redists\GalaxyCommunication.exe
(17:04:03) [INFO]:    [Gog]:             Launching Comet!
(17:04:03) [INFO]:    [Gog]:             Launching Heretic + Hexen: HEROIC_APP_NAME=1776058590 HEROIC_APP_RUNNER=gog GAMEID=umu-0 HEROIC_APP_SOURCE=gog STORE=gog STEAM_COMPAT_INSTALL_PATH="/home/keenan/Games/Heroic/Heretic + Hexen" PULSE_SINK=Game LD_PRELOAD= STEAM_COMPAT_CLIENT_INSTALL_PATH=/home/keenan/.local/share/.steam/steam WINEPREFIX="/home/keenan/Games/Heroic/Prefixes/default/Heretic  Hexen" STEAM_COMPAT_DATA_PATH="/home/keenan/Games/Heroic/Prefixes/default/Heretic  Hexen" PROTONPATH=/home/keenan/.config/heroic/tools/proton/proton-ge-bin WINE_FULLSCREEN_FSR=0 PROTON_ENABLE_WAYLAND=1 PROTON_ENABLE_HDR=1 PROTON_USE_WOW64=1 PROTON_DISABLE_NVAPI=1 PROTON_EAC_RUNTIME=/home/keenan/.config/heroic/tools/runtimes/eac_runtime PROTON_BATTLEYE_RUNTIME=/home/keenan/.config/heroic/tools/runtimes/battleye_runtime STEAM_COMPAT_APP_ID=0 SteamAppId=0 SteamGameId="heroic-Heretic + Hexen" PROTON_LOG_DIR=/home/keenan/.local/share GOGDL_CONFIG_PATH=/home/keenan/.config/heroic/gogdlConfig /nix/store/9vm867lnr86bsp56islic68i76miplmj-heroic-unwrapped-2.18.1/opt/heroic/resources/app.asar.unpacked/build/bin/x64/linux/gogdl --auth-config-path /home/keenan/.config/heroic/gog_store/auth.json launch "/home/keenan/Games/Heroic/Heretic + Hexen" 1776058590 --no-wine --wrapper "obs-gamecapture /etc/profiles/per-user/keenan/bin/mangohud --dlsym "/usr/bin/umu-run"" --platform windows
(17:04:03) [DEBUG]:   [Gog]:             Logging to file(s) "/home/keenan/.local/state/Heroic/logs/games/1776058590_gog/launch.log", "/home/keenan/.local/state/Heroic/logs/runners/gog.log"
(17:04:03) [INFO]:    [Backend]:         Preventing display to sleep
(17:04:27) [INFO]:    [Gog]:             Killing Comet!
```
