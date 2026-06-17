From: "nmoya" <nmoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vpinball: init at 10.8.1-unstable-2026-06-15
Date: Wed, 17 Jun 2026 01:33:29 +0000
Message-ID: <532518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532518
X-GitHub-Login: nmoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `vpinball`, the Linux Visual Pinball X standalone player.
This package builds the Linux BGFX backend from source and installs one public executable: `vpinball`.
Tables and ROMs are not packaged. Users must provide their own `.vpx` tables and PinMAME ROMs. PinMAME ROMs can be provided under `~/.pinmame/roms` or a table-local `pinmame/roms` directory.
The wrapper defaults `SDL_AUDIODRIVER=alsa`, which was runtime-tested on NixOS. Vulkan runtime access is handled through the standard NixOS OpenGL driver link via `addDriverRunpath.driverLink`.
The upstream source is pinned to tested commit `2c83fd2249c4406f15232ce6b6d6d4f913fd7883`.
Upstream is migrating Visual Pinball from an old MAME-like noncommercial license to GPLv3+. Some files may still be under the older license, and bundled third-party components retain their own licenses, so the package is marked with mixed licensing: `gpl3Plus` and `unfreeRedistributable`.
## Things done
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`: `NIXPKGS_ALLOW_UNFREE=1 nix-build -A vpinball.passthru.tests.smoke --no-out-link`
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality: `nix-build lib/tests/maintainers.nix --no-out-link`
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`: `SDL_VIDEODRIVER=dummy SDL_AUDIODRIVER=dummy ./result/bin/vpinball -h`
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/532518
base-commit: 72cf9fa282c4be0ae052cf981e6f9b83aa135a2b
