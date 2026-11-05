From: "igorgbr" <igorgbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/plasma6: add qtwebengine to required packages
Date: Thu, 05 Nov 2026 20:21:02 +0000
Message-ID: <583773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583773
X-GitHub-Login: igorgbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Web Browser (`org.kde.plasma.webbrowser`) and Dictionary applets from
kdeplasma-addons fail to load with:

    module "QtWebEngine" is not installed

kdeplasma-addons is built against qtwebengine (it's in `extraBuildInputs`),
so upstream CMake installs these applets and they show up in the widget
explorer, but the QtWebEngine QML module is never linked into the system
profile, so plasmashell can't import it at runtime.

qtwebengine is already part of the system closure when Plasma 6 is enabled
(checked with `nix-store -qR` on a config without it), so adding it to
`requiredPackages` doesn't increase closure size; it only exposes
`lib/qt-6/qml/QtWebEngine` via the system profile.

Other distros ship this as a dependency as well (Debian/Ubuntu:
`plasma-widgets-addons` depends on `qml6-module-qtwebengine`).

Tested on NixOS 26.05 (x86_64-linux) with Plasma 6 by adding
`kdePackages.qtwebengine` to my system config: after a rebuild and a
plasmashell restart, both the Web Browser and Dictionary applets load and work.

AI disclosure: I used Claude Code (Claude Opus 5.5) to help diagnose the
issue and to draft this description. I reviewed and tested the change myself;
the commit carries an `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583773
base-commit: a340c984a9dd5abf1ca1924dfda288e183ba9685
