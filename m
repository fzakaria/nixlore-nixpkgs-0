From: "gabrielzschmitz" <gabrielzschmitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tomato-c: 0-unstable-2025-11-11 -> 1.2.2
Date: Thu, 05 Nov 2026 17:56:20 +0000
Message-ID: <583702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583702
X-GitHub-Login: gabrielzschmitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `tomato-c` from the unstable commit `590224cb` to the `v1.2.2` release, and builds it the same way as upstream's `default.nix`.

Upstream's `default.nix` builds from `build/` with `PREFIX` and `DATAPREFIX` set, installs the sprites, sounds, icons, desktop entry and sample config, and needs `gnumake`, `pkg-config`, `ncurses`, `libnotify`, `libpulseaudio` and `alsa-lib`. miniaudio `dlopen()`s the audio libraries at runtime, so the binary is wrapped with `LD_LIBRARY_PATH` pointing to them, as upstream does. The desktop entry icon is rewritten to the installed SVG. `mpv` is dropped because the upstream build does not use it.

The maintainer is changed from the previous maintainer to `gabrielzschmitz` (the upstream author), with a separate `maintainers: add gabrielzschmitz` commit.

#### Things done
- [x] Built on platform(s)
  - [x] `x86_64-linux`
- [ ] Tested via NixOS tests (none exist for this package)
- [x] Tested execution of all binary files (usually in `./result/bin/`)
  - `tomato bogusarg` prints the usage text, as expected by upstream's `flake.nix` smoke test
  - The wrapper sets `LD_LIBRARY_PATH` to `alsa-lib` and `libpulseaudio`
- [ ] Tested compilation of all pkgs that depend on this change using `nixpkgs-review` (no other packages depend on `tomato-c`)
- [x] Tested using sandboxing
- [x] Meets Nixpkgs contribution standards
- [x] AI assistance disclosed in the package commit (`Assisted-by: OpenCode (Claude Haiku 5.5)`). I reviewed every change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583702
base-commit: fb5c4451d5cf2f886dd2ef8c92704001a591a454
