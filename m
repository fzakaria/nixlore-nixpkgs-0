From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lx-music-desktop: update electron to 44
Date: Wed, 21 Oct 2026 03:27:19 +0000
Message-ID: <576659.c6307279769@nixpkgs.nixlore.dev>
In-Reply-To: <576659@nixpkgs.nixlore.dev>
References: <576659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576659#issuecomment-6307279769
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure was caused by electron itself. I've built this package successfully on my machine with a slightly older electron 44.

```plain
electron-unwrapped>                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             
error: Cannot build '/nix/store/780chy4ln4mv85c7qn9is8dl8wys0n3i-electron-unwrapped-44.9.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/23q9674ar92cjddkx9wyc2yni2p064g0-electron-unwrapped-44.9.1
         /nix/store/ysm73bba33df779f1dnbz1ir7bw8ixw2-electron-unwrapped-44.9.1-headers
       Last 25 log lines:
       > patching file node_modules/@lit/reactive-element/reactive-element.d.ts
       > patching file node_modules/@types/trusted-types/index.d.ts
       > patching file node_modules/typescript/lib/lib.dom.d.ts
       > patching file node_modules/ts-poet/build/Code.js
       > ERROR at //third_party/electron_node/deps/v8/gni/snapshot_toolchain.gni:34:27: Duplicate build argument declaration.
       >   v8_snapshot_toolchain = ""
       >                           ^-
       > Here you're declaring an argument that was already declared elsewhere.
       > You can only declare each argument once in the entire build so there is one
       > canonical place for documentation and the default value. Either move this
       > argument to the build config file (for visibility everywhere) or to a .gni file
       > that you "import" from the files where you need it (preferred).
       > See //v8/gni/snapshot_toolchain.gni:34:27: Previous declaration.
       >   v8_snapshot_toolchain = ""
       >                           ^-
       > See also "gn help buildargs" for more on how build arguments work.
       > See //third_party/electron_node/node.gni:34:1: whence it was imported.
       > import("$node_v8_path/gni/snapshot_toolchain.gni")
       > ^------------------------------------------------
       > See //electron/BUILD.gn:12:1: whence it was imported.
       > import("//third_party/electron_node/node.gni")
       > ^--------------------------------------------
       > See the command-line "--args":1:1393: which caused the file to be included.
       > allow_runtime_configurable_key_storage=true angle_enable_vulkan_validation_layers=false
       >                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        
       For full logs, run:
         nix log /nix/store/780chy4ln4mv85c7qn9is8dl8wys0n3i-electron-unwrapped-44.9.1.drv
error: Cannot build '/nix/store/9ar9vwy4n9ibck92aym7p8y25w3i1xxf-electron-44.9.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/gwnxgm4gvr75rh9kjq5cx36cpi73mklb-electron-44.9.1
error: Cannot build '/nix/store/lvwh7v3k4kkj11vhl1m5ayrvq89j9bqc-lx-music-desktop-2.12.6.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/bn0c549x7k0ar2hp6s03nnzrkz6aaxhg-lx-music-desktop-2.12.6
error: Cannot build '/nix/store/gr25drkkddnpvncag0ivxnzqhvqdd5q6-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/113nfpyq4ab7y5fl6nbklgi2wf9b3jk9-review-shell
1 package failed to build:
lx-music-desktop
error: build log of '/nix/store/lvwh7v3k4kkj11vhl1m5ayrvq89j9bqc-lx-music-desktop-2.12.6.drv^*' is not available
```
