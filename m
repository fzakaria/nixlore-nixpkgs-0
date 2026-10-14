From: "owainxyz" <owainxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] uncord: init at 0.75b
Date: Wed, 14 Oct 2026 16:46:51 +0000
Message-ID: <574061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574061
X-GitHub-Login: owainxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [uncord](https://github.com/epwv/uncord), a Discord client for the terminal with voice and video calls, inline images (sixel and kitty graphics) and screen sharing.

It needs three Python libraries that aren't in nixpkgs yet, so this also adds:

- `python3Packages.davey`: Discord's DAVE end-to-end encryption, built from source with maturin
- `python3Packages.discord-protos`: Discord's protobuf definitions
- `python3Packages.discord-py-self`: Discord user API wrapper. Pinned to a recent master commit because the last release (2.1.0) lacks the voice and DAVE support uncord needs.

uncord has a small C extension that is built and import-checked. ffmpeg, libopus, chafa, PipeWire tools, mpv and wl-clipboard are wired in through the wrapper. gpu-screen-recorder is left to the system (`programs.gpu-screen-recorder`) because it needs its setcap wrapper, so the wrapper appends to PATH instead of prepending.

I'm the upstream author and added myself as maintainer.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files (`uncord --help`, `uncord --doctor`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)
- [x] Formatted with nixfmt
- [x] `__structuredAttrs = true` (nixpkgs-vet NPV-166)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574061
base-commit: 8fde05b4ea4925c76b72b6f493f20ae3a2a90c3b
