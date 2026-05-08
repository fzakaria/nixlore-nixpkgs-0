From: "singhc7" <singhc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ac-library: fix tests on platforms where char is unsigned
Date: Fri, 08 May 2026 21:26:09 +0000
Message-ID: <518192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518192
X-GitHub-Login: singhc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_Please apply the `0.kind: ZHF Fixes` label._

## Description

Fixes a long-standing build failure of `ac-library` on `aarch64-linux` (and any other platform where `char` is unsigned by default).

The unit test `type_traits_test.cpp` contains a `static_assert` that assumes `char` is signed:
```cpp
static_assert(is_same<unsigned char, internal::to_unsigned_t<char>>::value, "");
```
On platforms where `char` is unsigned (`aarch64-linux`, `ppc64`, etc.), `internal::is_signed_int<char>` is `false`, so `to_unsigned_t<char>` resolves to `char` rather than `unsigned char`, and the assertion fails to compile.

This PR adds a small patch that guards the assertion with `CHAR_MIN < 0`, so the correct relationship is checked on each platform. The library itself works fine on `aarch64`; only this one test assertion was platform-unsafe.

Also drops `-Wno-character-conversion` from `NIX_CFLAGS_COMPILE` because GCC 15 does not recognize the flag — it shows up as `unrecognized command-line option` in the build log.

## Hydra build

Failing build: https://hydra.nixos.org/build/326949471

## Upstream

Reported and fixed at:

- Issue: https://github.com/atcoder/ac-library/issues/191
- PR: https://github.com/atcoder/ac-library/pull/192

## Verification

Built locally on `aarch64-linux` (the same platform Hydra was failing on):
```
100% tests passed, 0 tests failed out of 126
installCheckPhase completed in 3 minutes 44 seconds
/nix/store/j8645c90mv4ywi3h54v1kyylrw3k07kx-ac-library-1.6-dev
```
ZHF: #516381

## Things done

- [x] Built on platform(s)
  - [x] aarch64-linux
  - [ ] x86_64-linux
  - [ ] aarch64-darwin
  - [ ] x86_64-darwin
- [x] Tested basic functionality (the `installCheckPhase` runs the upstream test suite, all 126 tests pass)
- [x] Fits CONTRIBUTING.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/518192
base-commit: b3da656039dc7a6240f27b2ef8cc6a3ef3bccae7
