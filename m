From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastmail-desktop: 1.4.0 -> 1.7.0 (linux), 1.7.1 (darwin)
Date: Sun, 06 Sep 2026 16:26:15 +0000
Message-ID: <544808.c5560565748@nixpkgs.nixlore.dev>
In-Reply-To: <544808@nixpkgs.nixlore.dev>
References: <544808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544808#issuecomment-5560565748
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iedame it's still broken because libc path is missing:
```
oss/nixpkgs $ fastmail
zsh: command not found: fastmail
oss/nixpkgs $ unfree nix shell github:NixOS/nixpkgs/pull/544808/head#fastmail-desktop
[11.2 MiB DL] downloading 'https://github.com/NixOS/nixpkgs/archive/4a878d76e86fdd52216895033cf057e6625c521c.tar.
oss/nixpkgs $
oss/nixpkgs $ fastmail
[2026-09-06T16:24:24.009Z] [error] Unable to load sharp module
[2026-09-06T16:24:24.009Z] [error] Error: Could not load the "sharp" module using the linux-x64 runtime
ERR_DLOPEN_FAILED: libstdc++.so.6: cannot open shared object file: No such file or directory
Possible solutions:
- Ensure optional dependencies can be installed:
    npm install --include=optional sharp
- Ensure your package manager supports multi-platform installation:
    See https://sharp.pixelplumbing.com/install#cross-platform
- Add platform-specific dependencies:
    npm install --os=linux --cpu=x64 sharp
- Consult the installation documentation:
    See https://sharp.pixelplumbing.com/install
    at Object.<anonymous> (/nix/store/xskgizpkmk2jl2npgigb1z9lvgpd69ma-fastmail-desktop-1.7.0/opt/fastmail/app.asar.unpacked/node_modules/sharp/dist/sharp.cjs:171:9)
    at Module._compile (node:internal/modules/cjs/loader:1879:14)
    at Object..js (node:internal/modules/cjs/loader:2012:10)
    at Module.load (node:internal/modules/cjs/loader:1601:32)
    at node:internal/modules/cjs/loader:1403:12
    at Module._load (node:electron/js2c/node_init:2:18068)
    at wrapModuleLoad (node:internal/modules/cjs/loader:262:19)
    at Module.require (node:internal/modules/cjs/loader:1624:12)
    at require (node:internal/modules/helpers:153:16)
    at Object.<anonymous> (/nix/store/xskgizpkmk2jl2npgigb1z9lvgpd69ma-fastmail-desktop-1.7.0/opt/fastmail/app.asar.unpacked/node_modules/sharp/dist/constructor.cjs:10:1)
[2026-09-06T16:24:24.012Z] [info] Checking for cached environment config...
[2026-09-06T16:24:24.012Z] [info] Found cached config.
[2026-09-06T16:24:24.012Z] [info] Attempting to fetch remote config...
[849148:0906/102424.026099:ERROR:ui/ozone/platform/x11/ozone_platform_x11.cc:257] Missing X server or $DISPLAY
[849148:0906/102424.026104:ERROR:ui/aura/env.cc:246] The platform failed to initialize.  Exiting.
zsh: trace trap (core dumped)  fastmail
[
```
