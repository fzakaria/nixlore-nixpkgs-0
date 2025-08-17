From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Heroic: fix helper programs
Date: Sun, 17 Aug 2025 19:59:18 +0000
Message-ID: <432183.c3194617966@nixpkgs.nixlore.dev>
In-Reply-To: <432183@nixpkgs.nixlore.dev>
References: <432183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432183#issuecomment-3194617966
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting an error in the logs, but the multiplayer component is still working. (As in, I can see servers and join)
```
(14:47:48) [INFO]:    [Backend]:         Launching Heretic + Hexen (1776058590)
(14:47:48) [INFO]:    [Backend]:         Checking if wine version exists: Proton - proton-ge-bin
(14:47:48) [INFO]:    [Backend]:         Checking if wine version exists: Proton - proton-ge-bin
(14:47:48) [INFO]:    [Backend]:         Checking if wine version exists: Proton - proton-ge-bin
(14:47:48) [INFO]:    [Backend]:         Checking if wine version exists: Proton - proton-ge-bin
(14:47:48) [DEBUG]:   [Backend]:         Running Wine command: createprefix
(14:47:48) [INFO]:    [Backend]:         Preventing machine to sleep
(14:47:50) [INFO]:    [Backend]:         Checking if wine version exists: Proton - proton-ge-bin
(14:47:50) [DEBUG]:   [Backend]:         Running Wine command: cmd /c winepath -u C:\ProgramData\GOG.com\Galaxy\redists\GalaxyCommunication.exe
(14:47:52) [ERROR]:   Failed to install GalaxyCommunication dummy into the prefix: Error: ENOENT, build/bin/x64/win32/GalaxyCommunication.exe not found in /nix/store/g87rxkfkfs11r0w7wmsrcdz9hbw1f6nw-heroic-unwrapped-2.18.1/opt/heroic/resources/app.asar
    at createError (node:electron/js2c/node_init:2:2060)
    at Object.copyFile (node:electron/js2c/node_init:2:4140)
    at Ts (/nix/store/g87rxkfkfs11r0w7wmsrcdz9hbw1f6nw-heroic-unwrapped-2.18.1/opt/heroic/resources/app.asar/build/main/main.js:142:932)
    at Module.Qc [as launch] (/nix/store/g87rxkfkfs11r0w7wmsrcdz9hbw1f6nw-heroic-unwrapped-2.18.1/opt/heroic/resources/app.asar/build/main/main.js:16:5680)
    at No (/nix/store/g87rxkfkfs11r0w7wmsrcdz9hbw1f6nw-heroic-unwrapped-2.18.1/opt/heroic/resources/app.asar/build/main/main.js:128:1469)
    at Session.<anonymous> (node:electron/js2c/browser_init:2:106823)
(14:47:53) [INFO]:    [Gog]:             Launching Comet!
(14:47:53) [INFO]:    [Gog]:             Launching Heretic + Hexen: HEROIC_APP_NAME=1776058590 HEROIC_APP_RUNNER=gog GAMEID=umu-0 HEROIC_APP_SOURCE=gog STORE=gog STEAM_COMPAT_INSTALL_PATH="/home/keenan/Games/Heroic/Heretic + Hexen" PULSE_SINK=Game LD_PRELOAD= STEAM_COMPAT_CLIENT_INSTALL_PATH=/home/keenan/.local/share/.steam/steam WINEPREFIX="/home/keenan/Games/Heroic/Prefixes/default/Heretic  Hexen" STEAM_COMPAT_DATA_PATH="/home/keenan/Games/Heroic/Prefixes/default/Heretic  Hexen" PROTONPATH=/home/keenan/.config/heroic/tools/proton/proton-ge-bin WINE_FULLSCREEN_FSR=0 PROTON_ENABLE_WAYLAND=1 PROTON_ENABLE_HDR=1 PROTON_USE_WOW64=1 PROTON_DISABLE_NVAPI=1 PROTON_EAC_RUNTIME=/home/keenan/.config/heroic/tools/runtimes/eac_runtime PROTON_BATTLEYE_RUNTIME=/home/keenan/.config/heroic/tools/runtimes/battleye_runtime STEAM_COMPAT_APP_ID=0 SteamAppId=0 SteamGameId="heroic-Heretic + Hexen" PROTON_LOG_DIR=/home/keenan/.local/share GOGDL_CONFIG_PATH=/home/keenan/.config/heroic/gogdlConfig /nix/store/g87rxkfkfs11r0w7wmsrcdz9hbw1f6nw-heroic-unwrapped-2.18.1/opt/heroic/resources/app.asar.unpacked/build/bin/x64/linux/gogdl --auth-config-path /home/keenan/.config/heroic/gog_store/auth.json launch "/home/keenan/Games/Heroic/Heretic + Hexen" 1776058590 --no-wine --wrapper "obs-gamecapture /etc/profiles/per-user/keenan/bin/mangohud --dlsym "/usr/bin/umu-run"" --platform windows
(14:47:53) [DEBUG]:   [Gog]:             Logging to file(s) "/home/keenan/.local/state/Heroic/logs/games/1776058590_gog/launch.log", "/home/keenan/.local/state/Heroic/logs/runners/gog.log"
(14:47:53) [INFO]:    [Backend]:         Preventing display to sleep
(14:48:37) [INFO]:    [Gog]:             Killing Comet!
```
When installing a new game. Again, multiplayer is seemingly working as intended.
```
(14:54:24) [DEBUG]:   [Backend]:         Running Wine command: cmd /c winepath -u C:\ProgramData\GOG.com\Galaxy\redists\GalaxyCommunication.exe
(14:54:26) [ERROR]:   Failed to install GalaxyCommunication dummy into the prefix: Error: ENOENT, build/bin/x64/win32/GalaxyCommunication.exe not found in /nix/store/g87rxkfkfs11r0w7wmsrcdz9hbw1f6nw-heroic-unwrapped-2.18.1/opt/heroic/resources/app.asar
    at createError (node:electron/js2c/node_init:2:2060)
    at Object.copyFile (node:electron/js2c/node_init:2:4140)
    at Ts (/nix/store/g87rxkfkfs11r0w7wmsrcdz9hbw1f6nw-heroic-unwrapped-2.18.1/opt/heroic/resources/app.asar/build/main/main.js:142:932)
    at Module.Qc [as launch] (/nix/store/g87rxkfkfs11r0w7wmsrcdz9hbw1f6nw-heroic-unwrapped-2.18.1/opt/heroic/resources/app.asar/build/main/main.js:16:5680)
    at No (/nix/store/g87rxkfkfs11r0w7wmsrcdz9hbw1f6nw-heroic-unwrapped-2.18.1/opt/heroic/resources/app.asar/build/main/main.js:128:1469)
    at Session.<anonymous> (node:electron/js2c/browser_init:2:106823)
(14:54:26) [INFO]:    [Gog]:             Launching Comet!
(14:54:26) [INFO]:    [Gog]:             Launching Quake II: HEROIC_APP_NAME=1947927225 HEROIC_APP_RUNNER=gog GAMEID=umu-0 HEROIC_APP_SOURCE=gog STORE=gog STEAM_COMPAT_INSTALL_PATH="/home/keenan/Games/Heroic/Quake II Enhanced" PULSE_SINK=Game DXIL_SPIRV_CONFIG=wmma_rdna3_workaround LD_PRELOAD= STEAM_COMPAT_CLIENT_INSTALL_PATH=/home/keenan/.local/share/.steam/steam WINEPREFIX="/home/keenan/Games/Heroic/Prefixes/default/Quake II" STEAM_COMPAT_DATA_PATH="/home/keenan/Games/Heroic/Prefixes/default/Quake II" PROTONPATH=/home/keenan/.config/heroic/tools/proton/proton-ge-bin WINE_FULLSCREEN_FSR=0 PROTON_ENABLE_WAYLAND=1 PROTON_ENABLE_HDR=1 PROTON_USE_WOW64=1 PROTON_DISABLE_NVAPI=1 PROTON_EAC_RUNTIME=/home/keenan/.config/heroic/tools/runtimes/eac_runtime PROTON_BATTLEYE_RUNTIME=/home/keenan/.config/heroic/tools/runtimes/battleye_runtime STEAM_COMPAT_APP_ID=0 SteamAppId=0 SteamGameId="heroic-Quake II Enhanced" PROTON_LOG_DIR=/home/keenan/.local/share GOGDL_CONFIG_PATH=/home/keenan/.config/heroic/gogdlConfig /nix/store/g87rxkfkfs11r0w7wmsrcdz9hbw1f6nw-heroic-unwrapped-2.18.1/opt/heroic/resources/app.asar.unpacked/build/bin/x64/linux/gogdl --auth-config-path /home/keenan/.config/heroic/gog_store/auth.json launch "/home/keenan/Games/Heroic/Quake II Enhanced" 1947927225 --no-wine --wrapper "obs-gamecapture /etc/profiles/per-user/keenan/bin/mangohud --dlsym "/usr/bin/umu-run"" --platform windows
(14:54:26) [DEBUG]:   [Gog]:             Logging to file(s) "/home/keenan/.local/state/Heroic/logs/games/1947927225_gog/launch.log", "/home/keenan/.local/state/Heroic/logs/runners/gog.log"
(14:54:26) [INFO]:    [Backend]:         Preventing display to sleep
(14:54:26) [INFO]:    [Gog]:             Got install info from cache for 1947927225 on windows platform
(14:54:26) [INFO]:    [Gog]:             Got install info from cache for 1947927225 on windows platform
(14:55:36) [INFO]:    [Gog]:             Killing Comet!
```
GalaxyCommunication.exe isn't in either prefix's `C:\ProgramData\GOG.com\Galaxy\redists`

## `nixpkgs-review` result for [#432183](https://github.com/NixOS/nixpkgs/pull/432183)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 432183`

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/17024754733

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- comet-gog_heroic
- heroic
- heroic-unwrapped

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- comet-gog_heroic

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- comet-gog_heroic

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- comet-gog_heroic
