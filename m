From: "gen740" <gen740@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cc-wrapper: fix `import std` support with Clang + LLVM libc++
Date: Tue, 28 Apr 2026 06:06:02 +0000
Message-ID: <514323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514323
X-GitHub-Login: gen740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes two issues that prevented C++23 `import std` from working in nixpkgs with Clang + LLVM libc++. In particular, this resolves CMake build failures caused by `clang-scan-deps` being invoked without the correct libc++ include paths — a breakage that silently affects any C++20 package declaring `cmake_minimum_required(VERSION 4.0)` or later in standard `stdenv`.

Closes #370217, Closes #452260

---
## Problem 1: `libc++.modules.json` not found

CMake locates `libc++.modules.json` by running:
```
clang++ --print-file-name=libc++.modules.json
```
Without `-B${getLib libcxx}/lib` in the wrapper, the libc++ lib directory is absent from the search path used by `--print-file-name`, so `libc++.modules.json` cannot be located. Adding `-B${getLib libcxx}/lib` makes the directory discoverable to this lookup.

**Fix:** add `-B${getLib libcxx}/lib` to `nix-support/libcxx-cxxflags` when wrapping with LLVM libc++. This also supersedes the manual workaround via `NIX_CFLAGS_COMPILE` described in #370217.

## Problem 2: `clang-scan-deps` is not wrapped

CMake invokes `clang-scan-deps` to scan `std.cppm` for dependencies. The cc-wrapper setup-hook puts the unwrapped compiler's `bin/` on `PATH`, so the unwrapped `clang-scan-deps` is picked up directly — without any libc++ include paths — and fails to discover the stdlib, causing the scan to fail. The workaround has been to add `clang-tools` to `nativeBuildInputs` (#452260), but this is wrong for two reasons:

1. **Wrong package.** `clang-scan-deps` is a build tool invoked automatically by CMake — it is not a developer tool. Placing it in `clang-tools` forces every C++20 CMake package to explicitly pull in a developer-tool collection just to get basic compilation working.

2. **Silently breaks all affected C++20 packages.** CMake 4.0+ automatically invokes `clang-scan-deps` when both `cmake_minimum_required(VERSION 4.0)` or later is declared and a C++20 target is present. Every such package silently fails in standard `stdenv` unless `clang-tools` is manually added.
Reproducer ([source](https://github.com/gen740/nixpkgs-fails-on-cxx20)): `nix build github:gen740/nixpkgs-fails-on-cxx20`

**Fix:** wrap `clang-scan-deps` in cc-wrapper using the same wrapper script as `clang-tools`, so it can discover the stdlib.

---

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/514323
base-commit: 503dba33698dc6572870e4538235a6de5fa01e92
