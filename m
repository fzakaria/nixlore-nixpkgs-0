From: "M0streng0" <M0streng0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rcu: 4.0.34 -> 5.1.0
Date: Mon, 08 Jun 2026 10:28:05 +0000
Message-ID: <529471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529471
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update rcu from 4.0.34 to 5.1.0.

## Upstream changes

- Adds hardware compatibility with reMarkable Paper Pure
- Adds system software compatibility for 3.27.2.2
- Upgrades graphical framework from Qt 5 (PySide2) to Qt 6 (PySide6)
- Adds native support for macOS ARM
- Raises minimum Python requirement to 3.10
- Boosts performance and reduces CPU utilization while the Notebooks pane is open
- Fixes a defect with Flip Boot Partition between system software 3.26 and 2.x erroneously
  showing the Carousel widget in the Notebooks pane

Full release notes: https://www.davisr.me/projects/rcu/

## Packaging changes

- Migrate from `libsForQt5` to `qt6` (Qt 5 -> Qt 6)
- Replace `pyside2` with `pyside6` in `propagatedBuildInputs`
- Drop Python 3.12 pin: `python312Packages` was pinned solely because `shiboken2`
  (PySide2's binding generator) was broken on Python > 3.12; `pyside6` has no such constraint
- Add `qt6.qtsvg` to `buildInputs`: Qt 6 moved `QSvgWidget` into a separate `QtSvgWidgets`
  module, which the codebase now imports
- Keep the existing paramiko 4.x compatibility patch: `src/model/transport.py` is unchanged
  between versions and still references removed APIs (`DSSKey`, `py3compat`, `retry_on_signal`)

https://github.com/user-attachments/assets/32625ea2-756c-4cab-8b27-b4d6edb0de88

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/529471
base-commit: 68c58b4974513691a780f5db649b7a5a9c999f8f
