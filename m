From: "katrinafyi" <katrinafyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib.customisation: add `prevScope` to `makeScope`'s output set
Date: Mon, 18 May 2026 11:01:10 +0000
Message-ID: <521535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521535
X-GitHub-Login: katrinafyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds `prevScope` (name subject to change) to the attribute set returned by `makeScope`. prevScope can be used to access the outer/parent scope of a nested package scope, which is particularly useful when there are name clashes.

## Example
Here, the parent scope is `basePackages` and the sub-scope is `ocamlPackages`. This shows some different usage. Note that the `prevScope` is a callPackage function with an additional scope argument in front, hence the `.prevScope {} ({ x }: x) {}` calls.
```nix
let
  pkgs = import (fetchTarball https://github.com/katrinafyi/nixpkgs/archive/patch-1.tar.gz) {};

in rec {
  basePackages = pkgs.lib.makeScope pkgs.lib.callPackageWith (_: {
    x = "parent scope";
  });

  ocamlPackages = pkgs.lib.makeScope basePackages.newScope (_: {
    x = "child scope";
  });

  x = ocamlPackages.x;
  x-using-prev = ocamlPackages.prevScope {} ({ x }: x) {};

  overriding = ocamlPackages.overrideScope (final: _: {
    parent-x = final.prevScope {} ({ x }: x) {};

    # we can now use x and parent-x side-by-side!
    combined = final.callPackage ({ x, parent-x }: x + parent-x) {};
  });

  # prevScope accesses basePackages directly and is not confused by overrides
  skips-override = (ocamlPackages.overrideScope (final: _: {
    x = "overriding scope";
  })).prevScope {} ({ x }: x) {};
}
```
... results in this:
```console
$ for attr in basePackages.x ocamlPackages.x x x-using-prev overriding.parent-x overriding.combined skips-override; do printf '%s = ' $attr; nix-instantiate ./prevscope.nix --eval -A $attr; done
basePackages.x = "parent scope"
ocamlPackages.x = "child scope"
x = "child scope"
x-using-prev = "parent scope"
overriding.parent-x = "parent scope"
overriding.combined = "child scopeparent scope"
skips-override = "parent scope"
```
## Discussion
Presently, when there is a clash between a parent scope and a sub-scope, the parent scope's package is inaccessible; it has to be accessed using a separate reference to the parent package set. This explicit reference to the parent is at risk of differing from the actual parent scope, e.g., in case of overrides. Moreover, the explicit reference also makes it *impossible* to write a portable self-contained overlay - it forces you to reference an external parent package set.

I'd like tips on how to add the tests. I've also made minor changes to other lines of the docs (this can be reverted if you want). I promise I'll fix the commits after review.

This change causes no rebuild of pkgs.hello.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/521535
base-commit: d6535c37de71eff50d2d2d401c74e3b117adfe5f
