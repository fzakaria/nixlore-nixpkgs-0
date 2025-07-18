From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogihome: 1.24.0 -> 1.24.1
Date: Fri, 18 Jul 2025 04:34:23 +0000
Message-ID: <426278.r3031770840@nixpkgs.nixlore.dev>
In-Reply-To: <426278@nixpkgs.nixlore.dev>
References: <426278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426278#pullrequestreview-3031770840
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works on NixOS
```console
> nix run 'github:r-ryantm/nixpkgs/75079ff0ee02db14356f7c6b0f97a780f19a390c#shogihome'
[2025-07-18T13:31:48.595] [INFO] app - start main process: linux /nix/store/mj864ja743hivhggqk5bj6i2q3dyk18h-electron-unwrapped-37.2.2/libexec/electron/electron 66948
[2025-07-18T13:31:48.596] [INFO] app - app: electron-shogi 1.24.1
[2025-07-18T13:31:48.597] [INFO] app - process argv: /nix/store/mj864ja743hivhggqk5bj6i2q3dyk18h-electron-unwrapped-37.2.2/libexec/electron/electron /nix/store/jncr9g261s6997gi23pnw0mgd2vzq51g-shogihome-1.24.1/share/lib/shogihome/resources/app.asar --ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --inherit-argv0
[2025-07-18T13:31:48.651] [INFO] app - on will-finish-launching
[2025-07-18T13:31:48.659] [INFO] app - create BrowserWindow
[2025-07-18T13:31:48.696] [INFO] app - load app URL
[2025-07-18T13:31:48.870] [INFO] app - start renderer process: APP_VERSION=1.24.1
[2025-07-18T13:31:48.902] [INFO] app - set language: ja
[2025-07-18T13:31:48.903] [INFO] app - mount app
```
https://github.com/user-attachments/assets/72cd6716-f231-49da-9231-7d9d3cb7c52d

---

However failed on darwin sandbox mode.
I might check old versions with relax mode on darwin.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426278`
Commit: `75079ff0ee02db14356f7c6b0f97a780f19a390c`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shogihome

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- shogihome

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- shogihome

---

Error logs: `x86_64-darwin`

shogihome
<pre>  • electron-builder  version=26.0.12 os=22.6.0
  • loaded configuration  file=/nix/var/nix/builds/nix-build-shogihome-1.24.1.drv-3016-111341773/source/.electron-builder.config.mjs
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=37.2.2 arch=x64 buildFromSource=false appDir=./
  • installing native dependencies  arch=x64
  • completed installing native dependencies
  • packaging       platform=darwin arch=x64 electron=37.2.2 appOutDir=dist/mac
  • custom electronDist provided but no zip found; assuming unpacked electron directory.  electronDist=electron-dist expectedFile=electron-v37.2.2-darwin-x64.zip
  • copying Electron  source=/nix/var/nix/builds/nix-build-shogihome-1.24.1.drv-3016-111341773/source/electron-dist/Electron.app destination=/nix/var/nix/builds/nix-build-shogihome-1.24.1.drv-3016-111341773/source/dist/mac/Electron.app
  ⨯ spawn EPERM     failedTask=build stackTrace=Error: spawn EPERM
    at ChildProcess.spawn (node:internal/child_process:420:11)
    at spawn (node:child_process:754:9)
    at execFile (node:child_process:347:17)
    at /nix/var/nix/builds/nix-build-shogihome-1.24.1.drv-3016-111341773/source/node_modules/builder-util/src/util.ts:99:13
    at new Promise (<anonymous>)
    at exec (/nix/var/nix/builds/nix-build-shogihome-1.24.1.drv-3016-111341773/source/node_modules/builder-util/src/util.ts:98:10)
    at getValidIdentities (/nix/var/nix/builds/nix-build-shogihome-1.24.1.drv-3016-111341773/source/node_modules/app-builder-lib/src/codeSign/macCodeSign.ts:234:11)
    at _findIdentity (/nix/var/nix/builds/nix-build-shogihome-1.24.1.drv-3016-111341773/source/node_modules/app-builder-lib/src/codeSign/macCodeSign.ts:269:23)
    at findIdentity (/nix/var/nix/builds/nix-build-shogihome-1.24.1.drv-3016-111341773/source/node_modules/app-builder-lib/src/codeSign/macCodeSign.ts:323:14)
    at MacPackager.sign (/nix/var/nix/builds/nix-build-shogihome-1.24.1.drv-3016-111341773/source/node_modules/app-builder-lib/src/macPackager.ts:257:36)</pre>

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- shogihome

---

Error logs: `aarch64-darwin`

shogihome
<pre>  • electron-builder  version=26.0.12 os=24.5.0
  • loaded configuration  file=/nix/var/nix/builds/nix-build-shogihome-1.24.1.drv-7742-1644933055/source/.electron-builder.config.mjs
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=37.2.2 arch=arm64 buildFromSource=false appDir=./
  • installing native dependencies  arch=arm64
  • completed installing native dependencies
  • packaging       platform=darwin arch=arm64 electron=37.2.2 appOutDir=dist/mac-arm64
  • custom electronDist provided but no zip found; assuming unpacked electron directory.  electronDist=electron-dist expectedFile=electron-v37.2.2-darwin-arm64.zip
  • copying Electron  source=/nix/var/nix/builds/nix-build-shogihome-1.24.1.drv-7742-1644933055/source/electron-dist/Electron.app destination=/nix/var/nix/builds/nix-build-shogihome-1.24.1.drv-7742-1644933055/source/dist/mac-arm64/Electron.app
  ⨯ spawn EPERM     failedTask=build stackTrace=Error: spawn EPERM
    at ChildProcess.spawn (node:internal/child_process:420:11)
    at spawn (node:child_process:754:9)
    at execFile (node:child_process:347:17)
    at /nix/var/nix/builds/nix-build-shogihome-1.24.1.drv-7742-1644933055/source/node_modules/builder-util/src/util.ts:99:13
    at new Promise (<anonymous>)
    at exec (/nix/var/nix/builds/nix-build-shogihome-1.24.1.drv-7742-1644933055/source/node_modules/builder-util/src/util.ts:98:10)
    at getValidIdentities (/nix/var/nix/builds/nix-build-shogihome-1.24.1.drv-7742-1644933055/source/node_modules/app-builder-lib/src/codeSign/macCodeSign.ts:234:11)
    at _findIdentity (/nix/var/nix/builds/nix-build-shogihome-1.24.1.drv-7742-1644933055/source/node_modules/app-builder-lib/src/codeSign/macCodeSign.ts:269:23)
    at findIdentity (/nix/var/nix/builds/nix-build-shogihome-1.24.1.drv-7742-1644933055/source/node_modules/app-builder-lib/src/codeSign/macCodeSign.ts:323:14)
    at MacPackager.sign (/nix/var/nix/builds/nix-build-shogihome-1.24.1.drv-7742-1644933055/source/node_modules/app-builder-lib/src/macPackager.ts:257:36)</pre>
