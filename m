From: "DannyDannyDanny" <DannyDannyDanny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] love: fix darwin runtime issues
Date: Fri, 17 Oct 2025 14:37:59 +0000
Message-ID: <452947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452947
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaces and addresses reviews in: #446288

* Fixed LÖVE 11.5 segfaults on macOS
* Converted from autotools to CMake
* Proper RPATH and library installation
* Full GUI and console functionality verified

## Problem

Previous attempts (PR #444969) got LÖVE building on macOS, but it would crash at runtime. The executable expected `@rpath/libliblove.dylib` but couldn't find it, causing segfaults.

## Solution

Convert to CMake build system with proper Darwin support:

* **RPATH Configuration**: `@loader_path/../lib` setup
* **Manual Installation**: Install shared library with correct filename
* **Apple Framework Linking**: Cocoa, OpenGL, IOKit, CoreVideo
* **Cross-platform**: Linux RPATH `$ORIGIN/../lib`

**CMake**
Tested minimal autotools patches but they failed:

* Autotools creates `liblove.so` as MH_BUNDLE instead of MH_DYLIB on Darwin
* libtool can't be easily patched for proper dylib creation
* CMake has native macOS RPATH and framework support

**Testing**

* Build succeeds on aarch64-darwin
* `love --version` works
* Console and GUI applications run without segfaults
* Library linking verified with `otool -l`

## Related

Follow-up to PR #444969 which added Darwin platform support but left runtime issues unresolved.

**Note**: This PR replaces #446199 which had merge conflicts due to nixpkgs restructuring. This version is based on the latest upstream master.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/452947
base-commit: 91484645881d96272b133ad577cbb314c3af446f
