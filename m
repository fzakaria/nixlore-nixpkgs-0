From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] {,fcitx5-}openbangla-keyboard: migrate to by-name, preserve overrides
Date: Sat, 11 Apr 2026 13:40:27 +0000
Message-ID: <508973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508973
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors and improves the packaging of `openbangla-keyboard` for Nixpkgs. The main changes include moving and updating the package definition to support both IBus and Fcitx5 input methods, adopting best practices for dependencies, and updating package references in the top-level package list.

**Packaging and module improvements:**

* Moved and renamed the `openbangla-keyboard` package from `pkgs/applications/misc/openbangla-keyboard/default.nix` to `pkgs/by-name/op/openbangla-keyboard/package.nix`, updating it to use modern Nix packaging conventions such as `__structuredAttrs = true`, `strictDeps = true`, and switching to `libsForQt5` for Qt dependencies. The default for `withIbusSupport` is now `true`, and `withFcitx5Support` is handled via override

* Added a new package module `pkgs/by-name/fc/fcitx5-openbangla-keyboard/package.nix` that provides a Fcitx5-enabled variant of `openbangla-keyboard` by overriding the base package with `withFcitx5Support`. (`[pkgs/by-name/fc/fcitx5-openbangla-keyboard/package.nix

**Top-level package list updates:**

* Removed old references to `openbangla-keyboard` and `fcitx5-openbangla-keyboard` from `pkgs/top-level/all-packages.nix` to reflect the new package locations and structure.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/508973
base-commit: 7730a67fc162c8fa9c298b9a53d39a4353484b32
