From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ONLYOFFICE DesktopEditors: updates
Date: Sun, 31 May 2026 12:05:29 +0000
Message-ID: <526315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526315
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR updates onlyoffice-desktopeditors and adds a NixOS module to make system-wide fonts available to onlyoffice-desktopeditors.

- Updates onlyoffice-desktopeditors from 9.1.0 to 9.4.0. See  changelog https://github.com/ONLYOFFICE/DesktopEditors/blob/master/CHANGELOG.md#940
- Adds `programs.onlyoffice` NixOS module. This is different from the `services.onlyoffice` module, which is for the web-based build.

This PR replaces https://github.com/NixOS/nixpkgs/pull/498961

## About fonts

For a number of years, system-wide fonts, such as those installed via `fonts.packages` have been unavailable to users who run ONLYOFFICE on NixOS due to the way ONLYOFFICE loads fonts. You can read about the details here: https://github.com/ONLYOFFICE/DocumentServer/issues/1859

The NixOS module included in this PR installs ONLYOFFICE in such a way that system-wide fonts are now usable within ONLYOFFICE. It does this by utilizing a new attribute added to the `onlyoffice-desktopeditors` package, which in turn makes the fonts available in the bwrap container.

One downside to the implementatioin is that because ONLYOFFICE doesn't load font files which are symlinks, the fonts are dereferenced by the derivation. With large font packages, such as `google-fonts` this can take some time and use up more disk space. Disk space can be reclaimed with `nix store optimise`.

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/526315
base-commit: 073f02577a8676d358c658623798db4ae8f1e63b
