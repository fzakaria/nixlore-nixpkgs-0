From: "tincotema" <tincotema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.{quango,pluto}: update, install desktop files and icons
Date: Wed, 21 Oct 2026 14:22:00 +0000
Message-ID: <576862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576862
X-GitHub-Login: tincotema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates quango and pluto and installs their upstream desktop files and icons, so both apps show up in application launchers with icons.

- `python3Packages.quango`: 3.3.8 -> 3.4.2
- `python3Packages.pluto`: 3.4.5 -> 3.4.6

Both new upstream releases fix desktop integration:
- The apps now call `QGuiApplication::setDesktopFileName()`. Before this, Qt5 derived the Wayland `app_id` from the interpreter (`python3`), so compositors couldn't match windows to their `.desktop` entries and running windows showed a generic icon.
- The shipped `.desktop` files use `Icon=quango` / `Icon=pluto` (previously `Icon=<name>.png`, which many launchers don't resolve).

The derivations now install these in `postInstall`:
- quango: `etc/quango.desktop`, `res/appicon.svg` → `hicolor/scalable/apps/quango.svg`
- pluto: `resources/pluto.desktop`, `resources/logo.png` → `hicolor/128x128/apps/pluto.png`, `resources/logo-small.png` → `hicolor/48x48/apps/pluto.png`

Upstream changelogs (`debian/changelog`):
- quango 3.4.0: fix typos, replace jet colormap by plasma; 3.4.1: set default locale to C (avoids problems e.g. with `QDoubleValidator`); 3.4.2: desktop file / app_id fixes above. [Changelog](https://forge.frm2.tum.de/review/plugins/gitiles/frm2/tango/apps/quango/+/refs/tags/v3.4.2/debian/changelog)
- pluto 3.4.6: merge installer specs, `.gitignore` update, desktop file / app_id fixes above. [Changelog](https://forge.frm2.tum.de/review/plugins/gitiles/mlz/pils/pluto/+/refs/tags/v3.4.6/debian/changelog)

Tested on NixOS (niri, Wayland): both apps appear with icons and descriptions in the launcher, and `niri msg windows` reports `App ID: "quango"` / `"pluto"`. `nixpkgs-review` built all affected packages (python313Packages and python314Packages for both).

AI disclosure: I used Claude Code (Claude Opus 5.5) to help write the derivation changes and this description. I reviewed all changes, built both packages, ran `nixpkgs-review` and the CI treefmt config (nixfmt, nixf-diagnose, keep-sorted, editorconfig-checker), validated the desktop files with `desktop-file-validate`, and tested the apps on my system.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/576862
base-commit: 67c4421ad610753e77809d6c423010c953d14117
