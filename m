From: "sylfn" <sylfn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] anthy-unicode: init at 1.0.0.20260213 and replace anthy
Date: Wed, 11 Mar 2026 13:58:36 +0000
Message-ID: <498882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498882
X-GitHub-Login: sylfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

This pull request changes several packages to use anthy-unicode:
- `maliit-keyboard` (no maintainer)
- `hime` @yanganto
- `uim` @oxij
- `fcitx5-anthy` @ElnuDev
- `ibus-anthy` (no maintainer)

nixpkgs-review local run:
> --------- Report for 'x86_64-linux' ---------
> 1 package blacklisted:
> tests.nixos-functions.nixos-test
>
> 1 package failed to build:
> hime
>
> 14 packages built:
> anthy-unicode anthy-unicode.dev fcitx5-anthy ibus-engines.anthy lomiri.lomiri lomiri.lomiri-session lomiri.lomiri-system-settings lomiri.lomiri-system-settings-unwrapped lomiri.lomiri-system-settings-unwrapped.dev maliit-keyboard mlterm mlterm-wayland nixpkgs-manual uim

`hime` was already broken on hydra, see #498878.

I have manually tested `ibus-anthy` on my system and confirm that it works. I have tried adding a test to `fcitx5`, but it looks like the test is flaky and I couldn't manage to run it successfully.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/498882
base-commit: 68d26685bfe09586862c795723316c63576f1ec3
