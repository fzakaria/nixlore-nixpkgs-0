From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pywal16: refactor
Date: Mon, 20 Apr 2026 07:06:27 +0000
Message-ID: <511665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511665
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm creating this pull to ask for help refactoring and so that there is something on the record.

This refactors the toplevel `pywal16` package to call out to the `python314Packages` scoped [package](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/pywal16/default.nix) by using `toPythonApplication`, per the discussion on #510166. This is similar to what [beets](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/by-name/be/beets/package.nix) does.

Previously, the package was (unintentionally) duplicated in both scopes, with the python scoped package being introduced in an [automatic update](https://github.com/NixOS/nixpkgs/commit/f7d0aa8579b54381a6e06678b12cc6c1e6172971).

The new package should expose overridable attributes for color generation backends like the old package, without it needing double maintenance.

(I am currently unsure how to do this and haven't had time to figure out how, help is much appreciated.)

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/511665
base-commit: a8ad92a6d7a95e530d0d07c062dbddb6d21487de
