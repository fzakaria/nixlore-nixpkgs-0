From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filen-desktop: refactor
Date: Mon, 02 Mar 2026 04:01:00 +0000
Message-ID: <483392.rc2870391605@nixpkgs.nixlore.dev>
In-Reply-To: <483392.patch.205937cd5b86@nixpkgs.nixlore.dev>
References: <483392@nixpkgs.nixlore.dev> <483392.patch.205937cd5b86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483392#discussion_r2870391605
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filen-desktop/package.nix b/pkgs/by-name/fi/filen-desktop/package.nix
> @@ -66,36 +64,85 @@ buildNpmPackage {
> [...]
>  
> -  # Create binary wrapper and desktopItem
> -  # desktopItem auto-creates the .app bundle for Darwin
> -  postInstall = ''
> -    makeWrapper ${pkgs.electron}/bin/electron $out/bin/${packageName} \
> -      --set-default ELECTRON_IS_DEV 0 \
> -      --add-flags $out/lib/node_modules/@filen/desktop/dist/index.js \
> -      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ pkgs.stdenv.cc.cc.lib ]}"

LD_LIBRARY_PATH is still needed, at least on x86_64 linux

```
App threw an error during load
Error: libstdc++.so.6: cannot open shared object file: No such file or directory
    at process.func [as dlopen] (node:electron/js2c/node_init:2:2617)
    at Module._extensions..node (node:internal/modules/cjs/loader:1874:18)
    at Object.func [as .node] (node:electron/js2c/node_init:2:2844)
    at Module.load (node:internal/modules/cjs/loader:1448:32)
    at Module._load (node:internal/modules/cjs/loader:1270:12)
    at c._load (node:electron/js2c/node_init:2:17993)
    at TracingChannel.traceSync (node:diagnostics_channel:328:14)
    at wrapModuleLoad (node:internal/modules/cjs/loader:244:24)
    at Module.require (node:internal/modules/cjs/loader:1470:12)
    at require (node:internal/modules/helpers:147:16)
A JavaScript error occurred in the main process
Uncaught Exception:
Error: libstdc++.so.6: cannot open shared object file: No such file or directory
    at process.func [as dlopen] (node:electron/js2c/node_init:2:2617)
    at Module._extensions..node (node:internal/modules/cjs/loader:1874:18)
    at Object.func [as .node] (node:electron/js2c/node_init:2:2844)
    at Module.load (node:internal/modules/cjs/loader:1448:32)
    at Module._load (node:internal/modules/cjs/loader:1270:12)
    at c._load (node:electron/js2c/node_init:2:17993)
    at TracingChannel.traceSync (node:diagnostics_channel:328:14)
    at wrapModuleLoad (node:internal/modules/cjs/loader:244:24)
    at Module.require (node:internal/modules/cjs/loader:1470:12)
    at require (node:internal/modules/helpers:147:16)
```
