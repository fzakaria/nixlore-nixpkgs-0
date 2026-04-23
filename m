From: "danielo515" <danielo515@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] surge: add darwin support
Date: Thu, 23 Apr 2026 08:39:44 +0000
Message-ID: <512675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512675
X-GitHub-Login: danielo515
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

The `surge` synthesizer (1.9.0) builds and runs correctly on `aarch64-darwin` and other Darwin platforms, but `meta.platforms` was restricted to `[ "x86_64-linux" ]`, causing evaluation to refuse building it on macOS.

Changes:
- `meta.platforms`: `[ "x86_64-linux" ]` → `lib.platforms.linux ++ lib.platforms.darwin`
- `buildInputs`: X11 libraries (`libxcb`, `libxkbcommon`, `libxcb-util`, `libxcb-cursor`, `libxcb-keysyms`) and `zenity` are now Linux-only via `lib.optionals stdenv.hostPlatform.isLinux`
- `patches`: the glibc/catch2 fix is Linux-only (glibc is not present on Darwin)
- `postPatch`: zenity path substitution and `patchShebangs scripts/linux/` are wrapped in `lib.optionalString stdenv.hostPlatform.isLinux`
- `doInstallCheck`: set to `stdenv.hostPlatform.isLinux` — the `surge-headless` binary is only built on Linux

The darwin cmake build uses the macOS SDK frameworks (CoreAudio, CoreMIDI, Cocoa, etc.) which are found automatically by cmake via the Darwin stdenv; no additional explicit framework dependencies are needed.

## Test plan

- [x] `nix-instantiate -A surge` evaluates successfully on `aarch64-darwin` (no "not available on hostPlatform" error)
- [x] `surge.meta.platforms` now includes `aarch64-darwin`
- [ ] Full build on `aarch64-darwin` (tested locally by reporter — package builds and runs)
- [ ] Existing `x86_64-linux` build unaffected (only additive changes for Linux)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/512675
base-commit: b86751bc4085f48661017fa226dee99fab6c651b
