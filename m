From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-tools: fix cross compilation
Date: Fri, 09 Jan 2026 21:32:12 +0000
Message-ID: <477776.c3730638904@nixpkgs.nixlore.dev>
In-Reply-To: <477776@nixpkgs.nixlore.dev>
References: <477776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477776#issuecomment-3730638904
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477776`
Commit: `4eb5acfa1d1e350bf9d1b65abef8457d39e94e4c`

---
### `x86_64-linux`

  :white_check_mark: 19 packages built:

- corectrl
- gpu-viewer
- hardinfo2
- hw-probe
- hyperspeedcube
- kdePackages.kinfocenter
- kdePackages.kinfocenter.debug
- kdePackages.kinfocenter.dev
- kdePackages.kinfocenter.devtools
- lact
- lutris
- lutris-free
- lutris-unwrapped
- mangojuice
- qmplay2 (qmplay2-qt6)
- qmplay2-qt5
- scopehal-apps
- vkdt
- vulkan-tools

---
### `aarch64-linux`

  :x: 1 package failed to build:

- vkdt

  :white_check_mark: 14 packages built:

- corectrl
- gpu-viewer
- hardinfo2
- hw-probe
- kdePackages.kinfocenter
- kdePackages.kinfocenter.debug
- kdePackages.kinfocenter.dev
- kdePackages.kinfocenter.devtools
- lact
- mangojuice
- qmplay2 (qmplay2-qt6)
- qmplay2-qt5
- scopehal-apps
- vulkan-tools

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- scopehal-apps
- vulkan-tools

---

Error logs: `aarch64-linux`

vkdt
<pre>Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/vkdt-0.9.1/src/pipe/modules/i-raw/rawloader-c/Cargo.lock and /build/vkdt-0.9.1-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: SHELL=/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/bash DESTDIR=\$\(out\) prefix=
/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/bash: line 1: ffmpeg: command not found
/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/bash: line 1: [: -gt: unary operator expected
/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/bash: line 1: git: command not found
/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/bash: line 1: git: command not found
make -C src/
make[1]: Entering directory &#x27;/build/vkdt-0.9.1/src&#x27;
clang -Wall -pipe -I. -D_GNU_SOURCE -std=c11 -fPIC -Wall -pipe -O3 -march=x86-64 -DNDEBUG -I/nix/store/sz7kqvkzjw0vziwjkghfbsxf55070vf6-vulkan-headers-1.4.335.0/include  -c cli/main.c -o cli/main.o
clang: error: unsupported argument &#x27;x86-64&#x27; to option &#x27;-march=&#x27;
make[1]: *** [Makefile:94: cli/main.o] Error 1
make[1]: Leaving directory &#x27;/build/vkdt-0.9.1/src&#x27;
make: *** [Makefile:108: src] Error 2</pre>
```bash
hydra-check vkdt --channel master --arch aarch64-linux
Build Status for vkdt.aarch64-linux on jobset nixpkgs/unstable
https://hydra.nixos.org/job/nixpkgs/unstable/vkdt.aarch64-linux
✖ (Failed)     vkdt-0.9.1  2026-01-08  https://hydra.nixos.org/build/318548549
⏹ (Cancelled)  vkdt-0.9.1  2026-01-08  https://hydra.nixos.org/build/318488989
✖ (Failed)     vkdt-0.9.1  2025-12-31  https://hydra.nixos.org/build/318222463
✖ (Failed)     vkdt-0.9.1  2025-11-24  https://hydra.nixos.org/build/314566587
✖ (Failed)     vkdt-0.9.1  2025-11-14  https://hydra.nixos.org/build/313555319
✖ (Failed)     vkdt-0.9.1  2025-10-24  https://hydra.nixos.org/build/310772855
✖ (Failed)     vkdt-0.9.1  2025-10-19  https://hydra.nixos.org/build/310280642
✖ (Failed)     vkdt-0.9.1  2025-10-07  https://hydra.nixos.org/build/309205803
✖ (Failed)     vkdt-0.9.1  2025-09-11  https://hydra.nixos.org/build/307319814
✖ (Failed)     vkdt-0.9.1  2025-09-04  https://hydra.nixos.org/build/306686483
```
