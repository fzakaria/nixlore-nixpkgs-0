From: "Daviey" <Daviey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] conduit: fix reproducibility by not leaking kernel version
Date: Fri, 10 Oct 2025 23:38:49 +0000
Message-ID: <450843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450843
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Fixes #450434 by ensuring bit-for-bit reproducible builds for the conduit package.

## Problem

Building the conduit package multiple times produced different results due to the build host's kernel version being embedded in the output. The CMake variable `CMAKE_SYSTEM` (composed of `CMAKE_SYSTEM_NAME` and `CMAKE_SYSTEM_VERSION`) was being set at build time using `uname`, resulting in values like "Linux-6.12.47" or "Linux-6.16.9" depending on the build environment.

This kernel version was then embedded in:
- The `CONDUIT_SYSTEM_TYPE` macro in `conduit_config.h`
- The compiled `libconduit.so` shared library

This made builds non-reproducible and complicated:
- CI breach detection
- Build verification across different environments
- Content-addressed storage systems

## Solution

Override `CMAKE_SYSTEM_VERSION` to an empty string by adding `-DCMAKE_SYSTEM_VERSION=""` to the CMake flags. This follows the same approach used in Qt6 packages (see `pkgs/development/libraries/qt-6/qtModule.nix:43`) to ensure reproducible builds.

With this fix:
- Before: `CONDUIT_SYSTEM_TYPE "Linux-6.12.47"` (varies by build host)
- After: `CONDUIT_SYSTEM_TYPE "Linux"` (constant across all builds)

## Changes

- `pkgs/by-name/co/conduit/package.nix`: Add `CMAKE_SYSTEM_VERSION` override to `cmakeFlags`

## Testing

### Reproducibility Verification

Multiple builds with `nix-build --check` confirmed bit-for-bit identical outputs:

```
First build hash:  c222083d520530da868f55ffcc9f2d105e6db8a2468266e863d17e20663f2345
Second build hash: c222083d520530da868f55ffcc9f2d105e6db8a2468266e863d17e20663f2345
Store path: /nix/store/v6j38vlzjxfm79b0dg8ccz40k4ib9b2c-conduit-0.9.5
```

### Build Validation

All 96 tests passed successfully during the reproducibility verification build.

## Related Work

This fix follows the pattern established in:
- Qt6 packages: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-6/qtModule.nix#L43
- Related Qt bug: https://bugreports.qt.io/browse/QTBUG-136060

## Impact

This change only affects the kernel version string embedded in build metadata. The functionality of the conduit library remains completely unchanged, but builds will now be reproducible across different build environments and kernel versions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/450843
base-commit: 7102474911ada02bb60795528c1b1c9909e9574e
