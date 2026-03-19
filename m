From: "vitorpavani" <vitorpavani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] gnome: 49.4 -> 50.0
Date: Thu, 19 Mar 2026 11:25:44 +0000
Message-ID: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump core GNOME packages from 49.x to 50.0 ("Tokyo"), released 2026-03-18.

Packages updated:
- mutter: 49.4 → 50.0 (also bumps libmutter_api_version 17 → 18)
- gnome-shell: 49.4 → 50.0
- gnome-control-center: 49.5 → 50.0
- nautilus: 49.4 → 50.0
- gdm: 49.2 → 50.0

Dependency bumps required by GNOME 50:
- gjs: 1.86.0 → 1.88.0
- libinput: 1.29.2 → 1.30.2
- pipewire: 1.4.10 → 1.6.2
- libglycin: 2.0.8 → 2.1.0
- blueprint-compiler: 0.18.0 → 0.20.2
- gexiv2: 0.14.6 → 0.16.0
- gsettings-desktop-schemas: 49.1 → 50.0

Notable changes in GNOME 50:
- Wayland-only: X11 session removed from Mutter (X11 apps still work via XWayland)
- Parental controls with screen time, bedtime schedules, auto-lock
- Accessibility: Orca overhaul, Reduced Motion option, improved braille
- Remote Desktop: hardware acceleration (Vulkan/VA-API), HiDPI, camera redirection
- Display: improved VRR, fractional scaling, HDR screen sharing, color management v2

Release notes: https://release.gnome.org/50/

## Things done

- Built on platform:
  - [x] x86_64-linux
    - mutter ✅
    - gnome-shell ✅
    - gnome-control-center ✅
    - nautilus ✅
    - gdm ✅
    - gjs ✅
    - libinput ✅
    - pipewire ✅
    - libglycin ✅
    - blueprint-compiler ✅
    - gexiv2 ✅
    - gsettings-desktop-schemas ✅
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
    - mutter: `passthru.tests.libdirExists` ✅ (verifies libmutter-18 dir exists)
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - `gjs --version` → `gjs 1.88.0` ✅
  - `gnome-shell --version` → `GNOME Shell 50.0` ✅
  - `mutter --version` → `mutter 50.0` ✅
  - `gnome-control-center --version` → `gnome-control-center 50.0` ✅
  - `gdm --version` → `GDM 50.0` ✅
  - nautilus: tarball hash verified (50.0), `--version` hangs on Tracker3 D-Bus (expected outside session)
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module update: when the change is significant.
    - Added release note for X11 session removal in `nixos/doc/manual/release-notes/rl-2605.section.md`
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/501286
base-commit: 122be4c160ae3d64f5c58b2948ee2dffd84d2a73
