From: "mrdavidlaing" <mrdavidlaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnucobol: fix build with GCC 15
Date: Thu, 01 Jan 2026 16:46:25 +0000
Message-ID: <475950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475950
X-GitHub-Login: mrdavidlaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
Fixes the gnucobol package build with GCC 15 by adding compiler flags to suppress incompatible pointer type errors.

## Problem
GCC 15 changed some warnings to errors, particularly around function pointer types (C23 empty parentheses means no args, not unspecified). The build was failing with errors like:
```
error: initialization of 'void * (*)(void)' from incompatible pointer type 'void * (*)(void *)' [-Wincompatible-pointer-types]
```

## Solution
Add `-Wno-error=incompatible-pointer-types -std=gnu11` to CFLAGS when building with GCC 15+.

## Testing
- Built on platform(s):
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests` (426 programs, 9748 tests passed)
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
```
--------- Report for 'x86_64-linux' ---------
4 packages built:
gnucobol gnucobol.bin gnucobol.dev gnucobol.lib
```
- [x] Tested basic functionality of all binary files (sanity check: "Hello, COBOL!" compiled and ran successfully).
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
[lib/tests]: https://github.com/NixOS/nixpkgs/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

## Notes
- The fix is conditional on GCC version to avoid affecting other compilers
- Pre-existing warnings in gnucobol (format-overflow, stringop-overflow) remain but don't block the build
    - **`-Wformat-overflow`**: Related to potential buffer overflow in format string handling (upstream code quality issue)
    - **`-Wstringop-overflow`**: Related to string operation bounds checking (upstream code quality issue)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/475950
base-commit: 6704ff3a03322036da3d7cbfdbcb6f454d59591b
