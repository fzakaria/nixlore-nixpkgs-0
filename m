From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogihome: 1.27.3 -> 1.28.0
Date: Wed, 01 Jul 2026 01:21:51 +0000
Message-ID: <537159.r4605087831@nixpkgs.nixlore.dev>
In-Reply-To: <537159@nixpkgs.nixlore.dev>
References: <537159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537159#pullrequestreview-4605087831
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
> hydra-check electron_42 --channel=master
Build Status for electron_42.x86_64-linux on jobset nixpkgs/unstable
https://hydra.nixos.org/job/nixpkgs/unstable/electron_42.x86_64-linux
✔              electron-42.4.0  2026-06-26  https://hydra.nixos.org/build/332941488
✔              electron-42.4.0  2026-06-17  https://hydra.nixos.org/build/331535456
✔              electron-42.3.0  2026-06-11  https://hydra.nixos.org/build/331499602
⏹ (Cancelled)  electron-42.3.0  2026-06-10  https://hydra.nixos.org/build/331434002
✔              electron-42.3.0  2026-05-29  https://hydra.nixos.org/build/330645940
✔              electron-42.1.0  2026-05-20  https://hydra.nixos.org/build/329273941
✔              electron-42.1.0  2026-05-18  https://hydra.nixos.org/build/329208113

> /nix/store/bwnhw7q86jy3ymsqnblvj06y1nh6ladm-shogihome-1.28.0/bin/shogihome
[2026-07-01T09:33:43.160] [INFO] app - start main process: linux /nix/store/jsz5sl2ybv88jvszxc02x18skqafj5fn-electron-unwrapped-42.4.0/libexec/electron/electron 6484
[2026-07-01T09:33:43.161] [INFO] app - app: electron-shogi 1.28.0
[2026-07-01T09:33:43.161] [INFO] app - process argv: /nix/store/jsz5sl2ybv88jvszxc02x18skqafj5fn-electron-unwrapped-42.4.0/libexec/electron/electron /nix/store/bwnhw7q86jy3ymsqnblvj06y1nh6ladm-shogihome-1.28.0/share/lib/shogihome/resources/app.asar --ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --inherit-argv0
[2026-07-01T09:33:43.302] [INFO] app - on will-finish-launching
[2026-07-01T09:33:43.324] [INFO] app - create BrowserWindow
[2026-07-01T09:33:43.398] [INFO] app - load app URL
[2026-07-01T09:33:43.767] [INFO] app - start renderer process: APP_VERSION=1.28.0
[2026-07-01T09:33:43.801] [INFO] app - set language: ja
[2026-07-01T09:33:43.815] [INFO] app - mount app
(node:6484) [DEP0169] DeprecationWarning: `url.parse()` behavior is not standardized and prone to errors that have security implications. Use the WHATWG URL API instead. CVEs are not issued for `url.parse()` vulnerabilities.
(Use `electron --trace-deprecation ...` to show where the warning was created)
```
https://github.com/user-attachments/assets/45efa4a4-c90c-4107-b13d-560d05e71298

nixpkgs-review does not finish on Linux because electron-unwrapped-42.5.1 is still building.
However, based on this result, it works fine with Electron 42.4.0.

Also, nixpkgs-review finished on Darwin GHA runner, but there are some error logs in the result.
```
building '/nix/store/fk4sfl7grsaq2yyqidzlqpx56r0c30x6-shogihome-1.28.0.drv'...
error: Cannot build '/nix/store/fk4sfl7grsaq2yyqidzlqpx56r0c30x6-shogihome-1.28.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/cbb4bxj571djy9nks0s5hmw4pwsn41lc-shogihome-1.28.0
       Last 25 log lines:
       >
       >   background (webpack 5.107.2) compiled with 2 warnings in 9302 ms
       >   • electron-builder  version=26.15.3 os=25.4.0
       >   • loaded configuration  file=/nix/var/nix/builds/nix-8962-2001348306/source/.electron-builder.config.mjs
       >   • writing effective config  file=dist/builder-effective-config.yaml
       >   • executing @electron/rebuild  electronVersion=42.5.1 arch=arm64 buildFromSource=false workspaceRoot=/nix/var/nix/builds/nix-8962-2001348306/source projectDir=./ appDir=./
       >   • installing native dependencies  arch=arm64
       >   • completed installing native dependencies
       >   • packaging       platform=darwin arch=arm64 electron=42.5.1 appOutDir=dist/mac-arm64
       >   • using custom unpacked Electron distribution  electronDist=electron-dist
       >   • copying unpacked Electron  source=/nix/var/nix/builds/nix-8962-2001348306/source/electron-dist/Electron.app destination=/nix/var/nix/builds/nix-8962-2001348306/source/dist/mac-arm64/Electron.app
       >   • searching for node modules  pm=npm searchDir=/nix/var/nix/builds/nix-8962-2001348306/source
       >   • duplicate dependency references  dependencies=["@jimp/types@1.6.1","@jimp/utils@1.6.1","debug@4.4.3","token-types@6.1.2","@jimp/plugin-resize@1.6.1","@jimp/types@1.6.1","@jimp/utils@1.6.1","@jimp/core@1.6.1","@jimp/types@1.6.1","@jimp/utils@1.6.1","@jimp/core@1.6.1","@jimp/types@1.6.1","image-q@4.0.0","@jimp/core@1.6.1","@jimp/types@1.6.1","@jimp/core@1.6.1","@jimp/types@1.6.1","@jimp/core@1.6.1","@jimp/types@1.6.1","@jimp/types@1.6.1","@jimp/utils@1.6.1","@jimp/core@1.6.1","@jimp/utils@1.6.1","@jimp/types@1.6.1","@jimp/core@1.6.1","@jimp/types@1.6.1","@jimp/utils@1.6.1","@jimp/core@1.6.1","@jimp/plugin-blit@1.6.1","@jimp/plugin-resize@1.6.1","@jimp/types@1.6.1","@jimp/utils@1.6.1","@jimp/core@1.6.1","@jimp/plugin-crop@1.6.1","@jimp/plugin-resize@1.6.1","@jimp/types@1.6.1","@jimp/core@1.6.1","@jimp/types@1.6.1","@jimp/utils@1.6.1","@jimp/types@1.6.1","@jimp/utils@1.6.1","@jimp/types@1.6.1","@jimp/types@1.6.1","@jimp/utils@1.6.1","@jimp/types@1.6.1","@jimp/core@1.6.1","@jimp/js-bmp@1.6.1","@jimp/js-jpeg@1.6.1","@jimp/js-png@1.6.1","@jimp/js-tiff@1.6.1","@jimp/plugin-color@1.6.1","@jimp/plugin-resize@1.6.1","@jimp/types@1.6.1","@jimp/utils@1.6.1","@jimp/types@1.6.1","@jimp/core@1.6.1","@jimp/js-jpeg@1.6.1","@jimp/js-png@1.6.1","@jimp/plugin-blit@1.6.1","@jimp/types@1.6.1","@jimp/core@1.6.1","@jimp/types@1.6.1","@jimp/core@1.6.1","@jimp/plugin-crop@1.6.1","@jimp/plugin-resize@1.6.1","@jimp/types@1.6.1","@jimp/utils@1.6.1","@jimp/core@1.6.1","@jimp/plugin-color@1.6.1","@jimp/plugin-hash@1.6.1","@jimp/types@1.6.1","@jimp/utils@1.6.1","@jimp/types@1.6.1","debug@4.4.3","vue@3.5.38","@babel/parser@7.29.7","@vue/compiler-core@3.5.38","@vue/compiler-dom@3.5.38","@vue/compiler-dom@3.5.38","@vue/reactivity@3.5.38","@vue/compiler-ssr@3.5.38","vue@3.5.38"]
       >   ⨯ getaddrinfo ENOTFOUND github.com  failedTask=build stackTrace=RequestError: getaddrinfo ENOTFOUND github.com
       >     at ClientRequest.<anonymous> (/nix/var/nix/builds/nix-8962-2001348306/source/node_modules/got/dist/source/core/index.js:970:111)
       >     at Object.onceWrapper (node:events:631:26)
       >     at ClientRequest.emit (node:events:521:24)
       >     at ClientRequest.origin.emit (/nix/var/nix/builds/nix-8962-2001348306/source/node_modules/@szmarczak/http-timer/dist/source/index.js:43:20)
       >     at emitErrorEvent (node:_http_client:109:11)
       >     at TLSSocket.socketErrorListener (node:_http_client:593:5)
       >     at TLSSocket.emit (node:events:509:28)
       >     at emitErrorNT (node:internal/streams/destroy:170:8)
       >     at emitErrorCloseNT (node:internal/streams/destroy:129:3)
       >     at processTicksAndRejections (node:internal/process/task_queues:90:21)
       >     at GetAddrInfoReqWrap.onlookupall [as oncomplete] (node:dns:122:26)
       For full logs, run:
         nix log /nix/store/fk4sfl7grsaq2yyqidzlqpx56r0c30x6-shogihome-1.28.0.drv
error: Cannot build '/nix/store/8z9wwychpkzsxjcalzhak4qh61637rrx-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3z5dvnxrnwhwcb1ip8qdd4dgx9hnda09-review-shell
error: Build failed due to failed dependency
1 package failed to build:
shogihome
```
I do not have a Darwin environment with Nix now, so I cannot check it further.
