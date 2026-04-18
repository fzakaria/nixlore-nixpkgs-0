From: "WonderMr" <WonderMr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] handy: init at 0.8.2
Date: Sat, 18 Apr 2026 19:55:57 +0000
Message-ID: <511221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511221
X-GitHub-Login: WonderMr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds [handy.computer](https://handy.computer) — a free, open-source, privacy-preserving speech-to-text desktop app (Tauri + Rust + onnxruntime). Push a shortcut, speak, the transcription is inserted into the active text field. All audio stays on-device.

Upstream: https://github.com/cjpais/Handy (MIT).

### Packaging notes

The package repackages the upstream Debian archive. A source build is not practical today:

- Upstream pins a patched fork of Tauri (`cjpais/tauri`) plus several git-sourced Rust crates (`rdev`, `vad-rs`, `rodio`).
- `transcribe-rs` ships bundled `whisper.cpp` with Vulkan features enabled.
- The frontend is built with Bun.

All three combined make a reproducible offline build significantly more expensive than is justified for a first-cut init. If there's interest, a follow-up can move to source once upstream's Tauri patches land or when we have ergonomic Bun-lockfile fetching in nixpkgs.

### Packaging details

- `autoPatchelfHook` resolves all direct `DT_NEEDED` entries; `runtimeDependencies` covers `libayatana-appindicator` (Tauri tray icon) and `xdotool` (libxdo for `enigo`/`rdev` keystroke simulation).
- `wrapGAppsHook3` sets up the GTK/GSettings environment.
- The `.desktop` file's empty `Categories=` (upstream bug) is filled in with sensible defaults.
- The non-standard `hicolor/256x256@2` icon directory emitted by the Tauri bundler is renamed to `hicolor/512x512`.
- `meta.longDescription` notes that Linux users may need to switch the in-app Paste Method from "Direct" to "Clipboard + Ctrl+V" under Wayland — the default keystroke simulation via `rdev` can be blocked by some compositors.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux (hash + attribute wired, not built — no aarch64 hardware available)
  - [ ] x86_64-darwin (not applicable — Linux-only package)
  - [ ] aarch64-darwin (not applicable — Linux-only package)
- Tested, as applicable:
  - [ ] [NixOS tests]
  - [ ] [Package tests] at `passthru.tests`
  - [ ] Tests in [lib/tests] or [pkgs/test]
- [x] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`. `handy --help` exits 0; launching `handy --start-hidden --no-tray --debug` cleanly initialises the SQLite history store, Whisper/ORT accelerators and the GTK window under Wayland.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/511221
base-commit: 98f92e9c002b492ead64703d6097bc17de4b779a
