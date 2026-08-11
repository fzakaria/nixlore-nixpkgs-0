From: "willfish" <willfish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] walls: init at 0.13.4
Date: Tue, 11 Aug 2026 15:09:16 +0000
Message-ID: <551527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551527
X-GitHub-Login: willfish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add [walls](https://github.com/willfish/walls), a wallpaper manager with:

- CLI + keyboard-first TUI + system tray (`walls`, `walls-tray`)
- Wallhaven and local library sources
- Apply backends for COSMIC, GNOME-family, KDE, XFCE, sway/Hyprland, and feh/nitrogen fallback (Linux desktops)

Packaged with `rustPlatform.buildRustPackage` from the `v0.13.4` tag under `pkgs/by-name/wa/walls`.

### Platforms

`meta.platforms` is **Linux + Darwin** (Hydra-supported systems: `x86_64-linux`, `aarch64-linux`, `aarch64-darwin`). Upstream flake CI also builds those three plus `x86_64-darwin` on the project side; nixpkgs 26.11 no longer evaluates `x86_64-darwin`.

| System | `meta.platforms` | Built / tested for this PR |
|--------|------------------|----------------------------|
| `x86_64-linux` | yes | yes — local sandbox `nix-build -A walls` |
| `aarch64-linux` | yes | not yet in this PR (ofborg / Hydra) |
| `aarch64-darwin` | yes | not yet in this PR (ofborg / Hydra) |

Linux-only: GTK/AppIndicator tray native deps and desktop entry/icon install. Darwin still builds `walls` and `walls-tray` without those inputs.

Upstream multi-arch packaging job: [willfish/walls CI](https://github.com/willfish/walls/blob/main/.github/workflows/ci.yml).

## Things done



- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [`nix.conf` manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and &#34;core&#34; functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/tree/master/pkgs/test)
  - based on changes in [utils](https://github.com/NixOS/nixpkgs/tree/master/pkgs/utils), [lib](https://github.com/NixOS/nixpkgs/tree/master/lib), [min-kernel](https://github.com/NixOS/nixpkgs/tree/master/pkgs/os-specific/linux/kernel/common-config.nix), or core packages like [systemd](https://github.com/NixOS/nixpkgs/tree/master/pkgs/os-specific/linux/systemd)
- [ ] Tested compilation of all packages that depend on this change using `nixpkgs-review`.
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] [Fits CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

### Tested (this PR, x86_64-linux)

- `nix-build -A walls` (sandbox)
- Workspace cargo tests (PTY integration test skipped in sandbox)
- `./result/bin/walls --help` and `./result/bin/walls -V` → `walls 0.13.4`
- Desktop entry and icon installed under `$out/share`

I am the upstream author and listed as package maintainer (`willfish`).

### Automation/AI disclosure

OpenAI Codex using `gpt-5.6-sol` assisted with all content in this contribution, including the package expression, commit message, and PR description. I drove the intent and remained actively involved in the decisions, taste, and wording. I manually reviewed the final contribution and established confidence through the sandbox build, workspace tests, binary smoke tests, and installed-asset checks listed above.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.com/blog/2119-add-reactions-to-pull-requests-issues-and-comments
[pull requests you find important]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-get-your-pull-requests-merged

---
GitHub: https://github.com/NixOS/nixpkgs/pull/551527
base-commit: 57cdda925571849f02f3546a711c44505da37029
