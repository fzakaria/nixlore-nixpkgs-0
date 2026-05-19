From: "DArtagan" <DArtagan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qbz: wrap pactl and pw-metadata into PATH
Date: Tue, 19 May 2026 19:40:12 +0000
Message-ID: <522036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522036
X-GitHub-Login: DArtagan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qbz's PipeWire audio backend shells out to external CLI tools at runtime:
- `pactl` (from `pulseaudio`) for device enumeration, default sink detection, and sink routing
- `pw-metadata` (from `pipewire`) for sample rate queries used in bit-perfect playback mode

Without these on PATH, the PipeWire backend fails to start playback:
```
Failed to load devices for PipeWire: Failed to run pactl: No such file or directory (os error 2)
```

This wraps both into qbz's PATH via `gappsWrapperArgs`, matching the existing pattern used for `LD_LIBRARY_PATH`.

Relevant source references: `crates/qbz-audio/src/pipewire_backend.rs` and `crates/qbz-audio/src/backend.rs`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests in nixos/tests.
  - [ ] Package tests at `passthru.tests`.
  - [ ] Tests in lib/tests or pkgs/test for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/522036
base-commit: 89bd4efcc1560dd8ee8e4562f3cf768b23be8513
