From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vdu_controls: 2.4.3 -> 2.6.9
Date: Sun, 25 Oct 2026 19:59:44 +0000
Message-ID: <578962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578962
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `vdu_controls` to version `2.6.9`.

* Release notes / Changelog: https://github.com/digitaltrails/vdu_controls/releases/tag/v2.6.9

### Key changes in package.nix

* Updated `version` and `hash`.
* Removed obsolete `fetchpatch` patch (upstream adopted `pyproject.toml`).
* Replaced `python3.pkgs.sphinx` with `python3.pkgs.wheel` in `build-system`.
* Moved `/usr/share` to `$out/share` path replacements from `preBuild` to `postPatch`.
* Added `pyudev` and `pyserial` to `dependencies`.
* Added `ddcutil` and `brightnessctl` to `buildInputs` and exposed them to runtime `PATH` in `preFixup` via `makeWrapperArgs`.
* Updated `postInstall`: switched from `.png` to `.svg` icon, removed manual man page compilation (`make -C docs man`), and fixed copying of `icons`, `sample-scripts`, and `translations` to `$out/share/vdu_controls`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/578962
base-commit: ae8f4ce6d56e4ef2c276c3c37aa365099e646c93
