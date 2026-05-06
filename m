From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] treewide: fix strictDeps regressions surfaced by GNOME ISO build
Date: Wed, 06 May 2026 17:48:11 +0000
Message-ID: <517385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517385
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Towards #178468.

Per-package `nativeBuildInputs`/`buildInputs` corrections, with each affected package opted into `strictDeps = true` so the fix is enforced going forward.

Reproduced by temporarily setting `strictDepsByDefault = true` in `pkgs/top-level/config.nix` and building `nixos.config.system.build.isoImage` against `nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix`.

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

### Out of scope

When `strictDepsByDefault = true` is exercised on top of these fixes, two further root failures remain — both pre-existing on `staging` and unrelated to dep classification:

- **xdg-utils**: resholve fails because `binlore`'s yara 4.5.5 silently skips classifying `gnugrep`'s `grep` binary (yara 4.5.0 classifies it correctly).
- **libhandy**: `test-avatar` fails because meson's test runner doesn't see `adwaita-icon-theme` on `XDG_DATA_DIRS`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/517385
base-commit: 368f7bf3578faf2f0619e7ffe752d9aef4daf1c5
