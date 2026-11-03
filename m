From: "aharper967" <aharper967@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gdb: use stdenv.cc's libstdc++ for the safe path when host == target
Date: Tue, 03 Nov 2026 17:54:27 +0000
Message-ID: <582766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582766
X-GitHub-Login: aharper967
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Human description
I was cross-compiling a nixos closure that had gdb in the system packages against nixos-unstable when it was still pinned to a version that had a now-fixed libgomp problem (#577654) and before noticing that it was fixed there already, noticed that the toolchain being depended on is not really required as a dependency.

ie this is confusion from build/host/target packages for toolchains.

GDB is meant to have reference to the toolchain that was used to compile a program and so that changes depending on if things are being cross-compiled or not. The current GDB packaging will pull in a native toolchain that can compile on-target to its own target when you cross-compile a closure that has gdb included.

This change will have a substantive change for someone who wants GDB to be setup for their programs that they compile on target to then debug instead of debugging programs already compiled. eg
- Before this PR: cross compile for something like a Pi, and then GDB is ready to debug something you are compiling live on the Pi
- After this PR: cross compile for the Pi, GDB is ready to debug a program already in the closure on the pi and not for something compiled live on the pi

If you are cross-compiling for a target platform, I believe it is most sensible to assume that future changes to a program that you are debugging will also be cross-compiled, and so GDB should be setup for that situation. Does this really matter for the GDB functionality? Probably not. This really is just removing the need to compile a second toolchain to be referenced that probably never would get used.

### The AI description below

The default `safePaths` uses `targetPackages.stdenv.cc.cc`. That was added in 7ee98d8bb3d0 so that `buildPackages.gdb` trusts the target's libstdc++. But for a gdb that is cross-compiled to run on its own target (what a cross-built NixOS system installs, e.g. `pkgsCross.aarch64-multiplatform.gdb`), `targetPackages.stdenv.cc.cc` resolves to a gcc *built to run on* the target (`gcc-16.2.0-aarch64-unknown-linux-gnu`), not the cross compiler that produced the system:

| gdb | `targetPackages.stdenv.cc.cc` | after this PR |
|---|---|---|
| native | same as `stdenv.cc.cc` | unchanged |
| `buildPackages.gdb` (host ≠ target) | cross gcc, correct | unchanged |
| cross-built gdb (host = target ≠ build) | extra target-hosted gcc | `stdenv.cc.cc` (the cross gcc) |

The extra gcc is not cached by Hydra, so cross-building gdb (and things that depend on it, like valgrind) has to build a whole extra compiler. With GCC 16 that compiler currently fails to build (#577062; the libgomp fix #577654 is still in staging). Its libstdc++ is also not the one the cross-built programs link against: a cross-built C++ binary has `RUNPATH` into `aarch64-unknown-linux-gnu-gcc-16.2.0-lib`, which is what the safe path now points at.

Since cross-built gdb is built without Python, this mostly matters for the closure and the extra build rather than pretty-printers.

Relates to #577062, which asked whether this dependency could be broken.

### Verification

- Compared `.drv` paths against master: unchanged for `gdb` on x86_64-linux, aarch64-linux and aarch64-darwin, and for `pkgsCross.{aarch64-multiplatform,riscv64}.buildPackages.gdb`. Changed only for `pkgsCross.{aarch64-multiplatform,aarch64-multiplatform-musl,riscv64}.gdb`.
- Built `pkgsCross.aarch64-multiplatform.gdb` on x86_64-linux. Its closure no longer contains `gcc-16.2.0-aarch64-unknown-linux-gnu`, and `gdb --configuration` (run via binfmt) reports `--with-auto-load-safe-path=$debugdir:$datadir/auto-load:/nix/store/…-aarch64-unknown-linux-gnu-gcc-16.2.0-lib`.

Assisted-by: OpenCode (Claude Opus 5.5) was used to investigate, write the change and this description; I reviewed both.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582766
base-commit: b556c98e02812aa5a67fa37a2be8e25904c37a56
