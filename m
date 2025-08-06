From: "K4R7IK" <K4R7IK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Heroic: The way Heroic is packaged it's leads to GTA V not launching
Date: Wed, 06 Aug 2025 20:04:28 +0000
Message-ID: <431569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431569
X-GitHub-Login: K4R7IK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I have installed GTA V Enhanced Edition from Epic Game Store. The game was installed properly and same is true for GE-Proton. When trying to launch, the game isn't would launch.

I have tried all the fixes that I could find online.
1. Using FAKE Epic variable.
2. Using different GE-Proton other than the latest one and ofc the latest version too.
3. Disabling umu launcher.
4. Using Steam Runtime.
5. Using offline mode

I have also tried different combination of these setting to see if anything would work.
Opened an issue on heroic discord server where I found that in **heroic-unwrapped/package.nix** the **bin** folder is removed during installation. [Reference](https://github.com/NixOS/nixpkgs/blob/bec484f2336bc0e19156ec8e7318085fcd32c089/pkgs/by-name/he/heroic-unwrapped/package.nix#L81-L89)

All the stuff is moved into a Linux folder. But when launching GTA V Enhanced Edition, I get this error.
```
(00:57:27) [ERROR]:   An exception occurred when launching the game:
(00:57:27) [ERROR]:   Error: ENOENT: no such file or directory, copyfile '/nix/store/b29dl1v2lwpvvljaqqq46kcaf7mw4lb0-heroic-unwrapped-2.18.0/opt/heroic/resources/app.asar.unpacked/build/bin/x64/win32/EpicGamesLauncher.exe' -> '/home/k4r7ik/Games/Heroic/Prefixes/default/Grand Theft Auto V Enhanced/pfx/dosdevices/c:/windows/command/EpicGamesLauncher.exe'
    at Object.copyFileSync (node:fs:3085:11)
    at Object.func [as copyFileSync] (node:electron/js2c/node_init:2:2617)
    at Module.vd [as launch] (/nix/store/b29dl1v2lwpvvljaqqq46kcaf7mw4lb0-heroic-unwrapped-2.18.0/opt/heroic/resources/app.asar/build/main/main.js:95:7196)
    at Vo (/nix/store/b29dl1v2lwpvvljaqqq46kcaf7mw4lb0-heroic-unwrapped-2.18.0/opt/heroic/resources/app.asar/build/main/main.js:123:1469)
    at Session.<anonymous> (node:electron/js2c/browser_init:2:106823)
============= End of log =============
```
It needs Epic Game Launcher from ..../bin/x64/win32, but win32 doesn't exist as it was removed during the installation.

Let me know how to resolve this issue. I'm happy to help. Attaching the [discord discussion thread](https://discord.com/channels/812703221789097985/1402734000799355023).

### Steps to reproduce

1. Install Heroic
2. Login in into Epic Games.
3. Download GTA V Enhanced Edition.
4. Get the latest GE-Proton.
5. Try to launch the game.

### Expected behaviour

The Game should launch.

### Screenshots

https://github.com/user-attachments/assets/b31203d4-0617-42ca-ada9-e584d6eba188

### Relevant log output
```console
(00:57:21) [INFO]:    Launching "Grand Theft Auto V Enhanced" (legendary)
(00:57:21) [INFO]:    Native? false
(00:57:21) [INFO]:    Installed in: /home/k4r7ik/Games/Heroic/GTAVEnhanced 

(00:57:21) [INFO]:    System Info: 
CPU: 8x AMD Ryzen 5 3550H with Radeon Vega Mobile Gfx
Memory: 16.17 GB (used: 7.5 GB)
GPUs:
  GPU 0:
    Name: Advanced Micro Devices, Inc. [AMD/ATI] Picasso/Raven 2 [Radeon Vega Series / Radeon Vega Mobile Series]
    IDs: D=15d8 V=1002 SD=18f1 SV=1043
    Driver: amdgpu
  GPU 1:
    Name: NVIDIA Corporation TU117M [GeForce GTX 1650 Mobile / Max-Q]
    IDs: D=1f91 V=10de SD=10cf SV=1043
    Driver: nvidia
OS: NixOS 25.11 (Xantusia) (linux)

The current system is not a Steam Deck
We are not running inside a Flatpak container

Software Versions:
  Heroic: 2.18.0 "Waterfall Beard" Jorul
  Legendary: 0.20.37 Exit 17 (Heroic)
  gogdl: 1.1.2
  comet: comet 0.3.1
  Nile: 1.1.2 Will A. Zeppeli

(00:57:21) [INFO]:    Game Settings: {
  "autoInstallDxvkNvapi": true,
  "preferSystemLibs": false,
  "enableEsync": true,
  "enableFsync": true,
  "enableWineWayland": false,
  "enableHDR": false,
  "nvidiaPrime": false,
  "offlineMode": false,
  "enviromentOptions": [],
  "wrapperOptions": [],
  "showFps": false,
  "useGameMode": false,
  "useSteamRuntime": false,
  "battlEyeRuntime": true,
  "eacRuntime": true,
  "language": "",
  "beforeLaunchScriptPath": "",
  "afterLaunchScriptPath": "",
  "verboseLogs": true,
  "wineVersion": {
    "bin": "/home/k4r7ik/.config/heroic/tools/proton/GE-Proton-latest/proton",
    "name": "Proton - GE-Proton-latest",
    "type": "proton"
  },
  "winePrefix": "/home/k4r7ik/Games/Heroic/Prefixes/default/Grand Theft Auto V Enhanced",
  "disableUMU": false
} 

(00:57:27) [ERROR]:   An exception occurred when launching the game:
(00:57:27) [ERROR]:   Error: ENOENT: no such file or directory, copyfile '/nix/store/b29dl1v2lwpvvljaqqq46kcaf7mw4lb0-heroic-unwrapped-2.18.0/opt/heroic/resources/app.asar.unpacked/build/bin/x64/win32/EpicGamesLauncher.exe' -> '/home/k4r7ik/Games/Heroic/Prefixes/default/Grand Theft Auto V Enhanced/pfx/dosdevices/c:/windows/command/EpicGamesLauncher.exe'
    at Object.copyFileSync (node:fs:3085:11)
    at Object.func [as copyFileSync] (node:electron/js2c/node_init:2:2617)
    at Module.vd [as launch] (/nix/store/b29dl1v2lwpvvljaqqq46kcaf7mw4lb0-heroic-unwrapped-2.18.0/opt/heroic/resources/app.asar/build/main/main.js:95:7196)
    at Vo (/nix/store/b29dl1v2lwpvvljaqqq46kcaf7mw4lb0-heroic-unwrapped-2.18.0/opt/heroic/resources/app.asar/build/main/main.js:123:1469)
    at Session.<anonymous> (node:electron/js2c/browser_init:2:106823)
============= End of log =============
```
### Additional context

I have already asked on the heroic discord group and got to know it was a packaging issue, that's why I'm opening an issue here.
If any help is needed from my side, please let me know.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.8, NixOS, 25.11 (Xantusia), 25.11.20250728.dc96378`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/fy1zkcaf993w05ylfqx93b27am49i27b-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/431569
