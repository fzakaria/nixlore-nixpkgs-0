From: "adityakrishnan005-a11y" <adityakrishnan005-a11y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] screenguard: init at 1.1.2
Date: Sun, 08 Nov 2026 04:17:47 +0000
Message-ID: <584824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584824
X-GitHub-Login: adityakrishnan005-a11y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### ScreenGuard: Digital Wellbeing for Linux

ScreenGuard (`screenguard`) is an open-source digital wellbeing application for Linux desktop environments that provides daily application limits, screen time analytics, and focus sessions.

- **Upstream Homepage:** https://github.com/adityakrishnan005-a11y/ScreenGuard
- **Upstream Release:** https://github.com/adityakrishnan005-a11y/ScreenGuard/releases/tag/v1.1.2
- **License:** GPL-3.0-only

### Packaging Details
- Modeled on `saber` (`pkgs/by-name/sa/saber`), the canonical packaged Flutter desktop app in Nixpkgs.
- Built using `flutter344.buildFlutterApplication` with pre-generated `pubspec.lock.json` and `git-hashes.json`.
- Compiles native helper C utilities (`screenguard-watchdog`, `screenguard-killer`, `screenguard-notify`) and the standalone background Dart daemon (`screenguard-daemon`) in `postBuild`.
- Installs desktop entry, AppStream metainfo, hicolor icons, and the systemd user service (`screenguard.service`).
- Wraps application executables with necessary runtime PATH tools (`xdotool`, `xprop`, `xprintidle`, and `python3` with `pyatspi`).

### Call for Community Co-Maintainers / Wayland Contributors
ScreenGuard currently features active window tracking via GNOME Shell D-Bus extension (GNOME 45–52), AT-SPI accessibility tree, and X11/EWMH (`xdotool`/`xprop`).

We welcome NixOS community feedback, testers, and co-maintainers who are interested in collaborating to expand and test native Wayland protocol tracking for KDE Plasma (via KWin scripting / Plasma DBus) and Hyprland / wlroots (via IPC/ext-foreign-toplevel-list).

---

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584824
base-commit: a4721d4998f32ade59379e211507c2b90fdaa4d6
