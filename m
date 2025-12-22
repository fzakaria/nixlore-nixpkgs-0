From: "jakubrpawlowski" <jakubrpawlowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] love: fix segfault on Darwin by using CMake build
Date: Mon, 22 Dec 2025 03:05:29 +0000
Message-ID: <473153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473153
X-GitHub-Login: jakubrpawlowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Fixes segmentation fault in LÖVE (Lua game engine) on Darwin platforms by switching from autotools to CMake build system.

## Problem

The current autotools build doesn't compile `src/common/macosx.mm` (macOS-specific module), leading to stubbed macOS functions that cause segmentation faults on Darwin.

## Solution

This PR switches to CMake for Darwin builds, which properly compiles the macOS module:

- Add `cmake` to `nativeBuildInputs` on Darwin
- Use CMake `configurePhase` instead of autotools on Darwin  
- Add custom `installPhase` (CMake doesn't define install target for LÖVE)
- Fix rpath to point to `libliblove.dylib`

## Impact

This enables LÖVE to work properly on aarch64-darwin (Apple Silicon) and should also work on x86_64-darwin.

## Testing

- **Platform**: M1 Max / macOS 15.7.3
- **Test**: `nix develop` then `love .` with a test LÖVE project
- **Before**: Segmentation fault: 11
- **After**: Application runs successfully

## Backporting

This fix should be backported to release-25.11 once merged to master.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/473153
base-commit: ddf459b2d670549472475119258e41f808776b51
