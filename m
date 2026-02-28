From: "fuchsi3010" <fuchsi3010@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] anki: add missing qt6.qtwebchannel dependency
Date: Sat, 28 Feb 2026 21:43:24 +0000
Message-ID: <495319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495319
X-GitHub-Login: fuchsi3010
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Add `qt6.qtwebchannel` to `buildInputs` for anki

## Problem

anki 25.09.2 fails at runtime with `ImportError: libQt6WebChannel.so.6: cannot open shared object file`. The `PyQt6.QtWebChannel` module (imported in `aqt/qt/qt6.py`) requires `libQt6WebChannel.so.6` which is provided by `qt6.qtwebchannel`.

The package tests also fail during collection with the same error.

Fixes #495318

## Test plan

- [x] `nix-build -A anki` succeeds
- [x] `anki` launches without ImportError

---
GitHub: https://github.com/NixOS/nixpkgs/pull/495319
base-commit: 2d23c38dec302341c41b347316fee5e9478b7a30
