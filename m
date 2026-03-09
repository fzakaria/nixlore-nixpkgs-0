From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ultimate-doom-builder: fix render device error by adding missing libraries
Date: Mon, 09 Mar 2026 01:07:00 +0000
Message-ID: <498085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498085
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Fixes the "Fatal Windows Forms error: Could not create render device" error when launching ultimate-doom-builder.

## Problem

The package wrapper only included `gtk2-x11` in LD_LIBRARY_PATH, but was missing `libGL`, `libpng`, and `libx11`. These libraries are already declared in `buildInputs` but weren't being added to the runtime library path.

## Solution

Added the missing libraries to the `wrapProgram` call. These libraries need to be dynamically loaded by Mono at runtime for proper OpenGL rendering support.

## Testing

- Built and tested the package locally
- Confirmed the application launches without render device errors
- Verified all required libraries are now in LD_LIBRARY_PATH

## Checklist

- [x] Tested on Linux (x86_64)
- [x] Package builds successfully
- [x] Application runs without errors

---
GitHub: https://github.com/NixOS/nixpkgs/pull/498085
base-commit: f512d4e638cda11df87bf427287349c3da69953d
