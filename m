From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xdg-user-dirs: 0.18 -> 0.19
Date: Sat, 03 Jan 2026 21:04:17 +0000
Message-ID: <476704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476704
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates xdg-user-dirs to 0.19.

- Changes the build system to meson because I was having problems building with autoconf. Specifically, [this instruction](https://gitlab.freedesktop.org/xdg/xdg-user-dirs/-/blob/v0.19/configure.ac?ref_type=tags#L81-83) was being put into the generated configure file as-is and was causing problems because it's not valid bash code.
- `gettext` is now used in Linux systems because the `msgfmt` executable is needed by meson to install the localization files.
- `libiconv` and `libintl` were added to `buildInputs` because I think this is the correct way to specify those dependencies (please correct me if I'm wrong).
- Replaced `makeWrapper` with `makeBinaryWrapper`.

Diff: https://gitlab.freedesktop.org/xdg/xdg-user-dirs/-/compare/0.18...v0.19?from_project_id=1232
Changelog: https://gitlab.freedesktop.org/xdg/xdg-user-dirs/-/blob/v0.19/NEWS?ref_type=tags#L1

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/476704
base-commit: ecf227788a1ec7230ca1cbdaa2403e7d70cb32e6
