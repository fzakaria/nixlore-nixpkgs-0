From: "ajdlinux" <ajdlinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pixiecore: Fix preBuild hook check for go-modules vs main build stages
Date: Sat, 09 May 2026 15:47:20 +0000
Message-ID: <518424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518424
X-GitHub-Login: ajdlinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The preBuild hook is invoked in both stages of the two-stage Go package build process, i.e. both the main derivation and the intermediate pixiecore-go-modules derivation.

On x86_64, we rebuild ipxe in the preBuild hook, but this must only be done in the main build phase. In the go-modules phase, the build fails as we don't have xz as an input.

The hook detects which phase it's in by grepping NIX_CFLAGS_COMPILE for "xz", and compiling ipxe if there is a match.

Unfortunately, this fails if the string "xz" appears anywhere else in NIX_CFLAGS_COMPILE, which can happen if, for example, cc-wrapper adds an include directory from a derivation whose hash includes xz, e.g.:
```
-isystem /nix/store/fcn7j45ia0vf1x6cjbmmff725xza1l4b-libxcrypt-4.5.2/include
```
When this happens, the hook will incorrectly try to build ipxe in the go-modules stage, and the build will fail:
```
util/zbin.c:7:10: fatal error: lzma.h: No such file or directory
7 | #include <lzma.h>
  |          ^~~~~~~~
compilation terminated.
make[2]: *** [Makefile.housekeeping:1451: util/zbin32] Error 1
```
Fix this by checking whether the derivation name contains "go-modules" instead, which should be more reliable.

Closes: #518420 ("Build failure: pixiecore")

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/518424
base-commit: fb90d790a8dd287ca2c5652534e9e1e388b60670
