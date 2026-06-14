From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: 1.20.4 -> 1.22.4
Date: Sun, 14 Jun 2026 11:54:40 +0000
Message-ID: <531507.c4701663049@nixpkgs.nixlore.dev>
In-Reply-To: <531507@nixpkgs.nixlore.dev>
References: <531507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531507#issuecomment-4701663049
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try running the launcher with the terminal `faugus-launcher`. There should be additional logging (as stdout) there when you launch a game. It will give you the environment variables and command to run.

Running 'winecfg':
```
=== GLOBAL ENVIRONMENT VARIABLES ===
PROTON_FSR4_RDNA3_UPGRADE=1

=== ENVIRONMENT VARIABLES ===
DRI_PRIME=1
LOG_DIR=ubisoft-connect
PROTONFIXES_DISABLE=1
PROTONPATH=Proton-CachyOS Latest
PROTON_BATTLEYE_RUNTIME=/home/keenan/.config/faugus-launcher/components/be
PROTON_EAC_RUNTIME=/home/keenan/.config/faugus-launcher/components/eac
PROTON_USE_WOW64=1
WINEPREFIX=/home/keenan/Games/faugus/ubisoft-connect

=== UMU-LAUNCHER COMMAND ===
/nix/store/ya6s37acdh037yzqy20zf69l8myvnwj8-umu-launcher-1.4.0/bin/umu-run winecfg
```
Running 'winetricks':
```
=== GLOBAL ENVIRONMENT VARIABLES ===
PROTON_FSR4_RDNA3_UPGRADE=1

=== ENVIRONMENT VARIABLES ===
DRI_PRIME=1
GAMEID=winetricks-gui
LOG_DIR=ubisoft-connect
PROTONPATH=Proton-CachyOS Latest
PROTON_BATTLEYE_RUNTIME=/home/keenan/.config/faugus-launcher/components/be
PROTON_EAC_RUNTIME=/home/keenan/.config/faugus-launcher/components/eac
PROTON_USE_WOW64=1
STORE=none
WINEPREFIX=/home/keenan/Games/faugus/ubisoft-connect

=== UMU-LAUNCHER COMMAND ===
/nix/store/ya6s37acdh037yzqy20zf69l8myvnwj8-umu-launcher-1.4.0/bin/umu-run ''
```
Compared to Flatpak, which does work:
```
=== ENVIRONMENT VARIABLES ===
GAMEID=winetricks-gui
PROTONPATH=Proton-CachyOS Latest
PROTON_BATTLEYE_RUNTIME=/home/keenan/.var/app/io.github.Faugus.faugus-launcher/config/faugus-launcher/components/be
PROTON_EAC_RUNTIME=/home/keenan/.var/app/io.github.Faugus.faugus-launcher/config/faugus-launcher/components/eac
STORE=none
WINEPREFIX=/home/keenan/Faugus/default

=== UMU-LAUNCHER COMMAND ===
/home/keenan/.var/app/io.github.Faugus.faugus-launcher/data/faugus-launcher/umu-run ''
```
https://github.com/user-attachments/assets/613b5bd8-ed4f-47d0-ae46-fef10da12092

@ikcii Are you experiencing the Winetricks issue in this version?
