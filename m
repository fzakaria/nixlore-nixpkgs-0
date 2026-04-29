From: "gdw2vs" <gdw2vs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python312Packages.dlinfo: fix build on Darwin
Date: Wed, 29 Apr 2026 20:57:59 +0000
Message-ID: <514853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514853
X-GitHub-Login: gdw2vs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Skip `dlinfo_glibc_test.py` on Darwin instead of marking the package broken
- Remove `broken = stdenv.hostPlatform.isDarwin` from meta

## Problem

`dlinfo` is marked `broken` on Darwin because its glibc test asserts that resolved library paths exist as files on disk (`os.path.exists(dlinfo.path)`). On macOS since Big Sur, system libraries live in a shared dyld cache and `/usr/lib/lib*.dylib` are no longer real files, causing the assertion to fail.

This cascades: `dlinfo` → `phonemizer` → `sentence-transformers` are all unbuildable on `aarch64-darwin`, preventing Hydra from caching any of them. Users who depend on `sentence-transformers` (e.g., for AI/ML tooling) face a multi-hour local `torch` rebuild.

## Fix

The glibc test file (`tests/dlinfo_glibc_test.py`) tests Linux-specific behavior. The macOS test file (`tests/dlinfo_macosx_mock_test.py`) already exists and correctly validates the Darwin codepath, including handling the shared-cache case where resolved paths don't exist as files.

Using `disabledTestPaths` to skip only the glibc test on Darwin, while keeping the macOS mock test running.

## Testing

Built and tested on aarch64-darwin (macOS 15, Apple Silicon):

```
$ nix build .#python312Packages.dlinfo
# 2 passed, 2 xfailed in 0.11s
```

Verified that `sentence-transformers` evaluates and builds successfully with this fix applied.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/514853
base-commit: 9d854f196ee410c9fd2b09cf3fc2217bcbc130d0
