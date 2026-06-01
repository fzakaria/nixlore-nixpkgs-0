From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Mon, 01 Jun 2026 16:00:53 +0000
Message-ID: <487711.rc3335492432@nixpkgs.nixlore.dev>
In-Reply-To: <487711.rc3333781042@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.rc3333781042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r3335492432
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/electron-wrap.section.md b/doc/hooks/electron-wrap.section.md
> @@ -0,0 +1,186 @@
> [...]
> +]
> +```
> +Notice that the second argument is the path to the `asar`. When the `ELECTRON_FORCE_IS_PACKAGED` is true, it is the following:
> +```js
> +[
> +  "/nix/store/aaaaaaaaaaaaaaaaaaaaaaaaaaaaa-electron/bin/electron",
> +  "--version"
> +]

https://github.com/RossSmyth/nixpkgs/tree/electron-wrapper-symlink

Ok my idea was based upon your comment that "renaming the Electron binary is what signals to Electron it is packaged." So I tried basically doing that.

1. Put a symlink to Electron in the output path of the derivation
2. Make the wrapper use that symlink as the "electron"

This works in that it does think it is packaged, but for for example, Signal fails to start because it cannot find some file in the asar:
```
Unhandled Promise Rejection: Error: ENOENT, _locales/en/messages.json not found in /nix/store/vgkns0bk1d4mp5mj6cpicx2w80hw497v-signal-desktop-8.9.1/share/signal-desktop/app.asar
    at createError (node:electron/js2c/node_init:2:2073)
    at readFileFromArchiveSync (node:electron/js2c/node_init:2:10211)
    at t.readFileSync (node:electron/js2c/node_init:2:10995)
    at Zv (bundles:///main.js:84:17097)
    at iy (bundles:///main.js:84:18633)
    at EventEmitter.<anonymous> (bundles:///main.js:84:47605)
[global_errors] Unhandled Promise Rejection: Error: ENOENT, _locales/en/messages.json not found in /nix/store/vgkns0bk1d4mp5mj6cpicx2w80hw497v-signal-desktop-8.9.1/share/signal-desktop/app.asar
    at createError (node:electron/js2c/node_init:2:2073)
    at readFileFromArchiveSync (node:electron/js2c/node_init:2:10211)
    at t.readFileSync (node:electron/js2c/node_init:2:10995)
    at Zv (bundles:///main.js:84:17097)
    at iy (bundles:///main.js:84:18633)
    at EventEmitter.<anonymous> (bundles:///main.js:84:47605)
```
which I did confirm (via `asar list result/share/signal-desktop/app.asar`) that said file is not in the .asar.
https://github.com/signalapp/Signal-Desktop/blob/bd36b19a848ec5639e827894377ee847e2c2c8b3/_locales/en/messages.json

Building and running rocketchat-desktop and mattermost-desktop works fine though, it just seems like those files aren't packaged in the Signal asar for some reason.

But it seems like this doesn't actually change anything. Looks like the symlink is dereferenced, so it is executed via the electron store path, not the symlink. Even if `--inherit-argv0` is added back.

So in the end it is a failure, nothing changed or it got worse.
