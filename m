From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib, mkDerivation: Document overriding functions
Date: Sat, 26 Jul 2025 10:03:43 +0000
Message-ID: <428563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428563
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These doc comments are mainly for consumption in the repl.
```
nix-repl> :doc hello.override
Function defined at /home/user/src/nixpkgs-master/lib/customisation.nix:177:11

    Change the arguments with which a certain function is called.

    In some cases, you may find a list of possible attributes to pass in this function's __functionArgs attribute, but it will not be complete for an original function like args@{foo,
    ...}: ..., which accepts arbitrary attributes.

    This function was provided by lib.makeOverridable.

nix-repl> :doc hello.overrideAttrs
Function overrideAttrs
    … defined at /home/user/src/nixpkgs-master/lib/customisation.nix:198:13

    Override the attributes that were passed to mkDerivation in order to generate this derivation.

    This function is provided by lib.makeOverridable, and indirectly by callPackage among others, in order to make the combination of override and overrideAttrs work. Specifically, it
    re-adds the override attribute to the result of overrideAttrs.

    The real implementation of overrideAttrs is provided by stdenv.mkDerivation.

nix-repl> :doc (stdenv.mkDerivation { name = "foo"; }).overrideAttrs
Function overrideAttrs
    … defined at /home/user/src/nixpkgs-master/pkgs/stdenv/generic/make-derivation.nix:92:9

    Override the attributes that were passed to mkDerivation in order to generate this derivation.

```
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/428563
base-commit: 6a56b14976d469a9f943400698244a4c1a4c1608
