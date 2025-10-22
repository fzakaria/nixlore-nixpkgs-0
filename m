From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] buildPythonPackage: add fix-point argument support
Date: Wed, 22 Oct 2025 02:49:02 +0000
Message-ID: <454428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454428
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Draft PR adding `finalAttrs`-style fix-point argument support to python's `buildPythonPackage`.

This PR's diff is largely indentation changes, so an "ignore whitespace" diff may be helpful.

> [!NOTE]
> The "final attrs" in the fix-point are the attrs passed _by_ `buildPythonPackage` _to_ the underlying `mkDerivation` invocation, **NOT** the attrs passed by the user to `buildPythonPackage`. I.e. _after_ `buildPythonPackage`'s transformations.
>
> This is consistent with other derivation helpers that use `lib.extendMkDerivation`.
>
> This may be confusing, since `buildPythonPackage` makes a number of unintuitive changes under the hood, principally mapping everything `checkPhase`-related to `installCheckPhase` equivalents.

TODO:
- [ ] Get feedback
- [ ] Fix or deprecate custom stdenv support?
- [ ] Run tests (which ones?)
- [ ] Investigate rebuilds
- [ ] Update documentation

Current rebuilds

- [opensplatWithCuda](https://search.nixos.org/packages?channel=unstable&show=opensplatWithCuda&from=0&size=50&sort=relevance&type=packages&query=opensplatWithCuda)
- [python312Packages.cupy](https://search.nixos.org/packages?channel=unstable&show=python312Packages.cupy&from=0&size=50&sort=relevance&type=packages&query=python312Packages.cupy)
- [python312Packages.dmt-core](https://search.nixos.org/packages?channel=unstable&show=python312Packages.dmt-core&from=0&size=50&sort=relevance&type=packages&query=python312Packages.dmt-core)
- [python312Packages.torchWithCuda](https://search.nixos.org/packages?channel=unstable&show=python312Packages.torchWithCuda&from=0&size=50&sort=relevance&type=packages&query=python312Packages.torchWithCuda)
- [python312Packages.verilogae](https://search.nixos.org/packages?channel=unstable&show=python312Packages.verilogae&from=0&size=50&sort=relevance&type=packages&query=python312Packages.verilogae)
- [python313Packages.cupy](https://search.nixos.org/packages?channel=unstable&show=python313Packages.cupy&from=0&size=50&sort=relevance&type=packages&query=python313Packages.cupy)
- [python313Packages.dmt-core](https://search.nixos.org/packages?channel=unstable&show=python313Packages.dmt-core&from=0&size=50&sort=relevance&type=packages&query=python313Packages.dmt-core)
- [python313Packages.torchWithCuda](https://search.nixos.org/packages?channel=unstable&show=python313Packages.torchWithCuda&from=0&size=50&sort=relevance&type=packages&query=python313Packages.torchWithCuda)
- [python313Packages.verilogae](https://search.nixos.org/packages?channel=unstable&show=python313Packages.verilogae&from=0&size=50&sort=relevance&type=packages&query=python313Packages.verilogae)
- [webmacs](https://search.nixos.org/packages?channel=unstable&show=webmacs&from=0&size=50&sort=relevance&type=packages&query=webmacs)
- [xpraWithNvenc](https://search.nixos.org/packages?channel=unstable&show=xpraWithNvenc&from=0&size=50&sort=relevance&type=packages&query=xpraWithNvenc)

Future work:
- [ ] Add "overlay extension function" support to `overridePythonAttrs` (matching `overrideAttrs`)
- [ ] Provide access to the "final python attrs" passed to `buildPythonPackage` or `overridePythonAttrs` (maybe via a passthru?)

## Things done

So far I've only spot-tested locally, by verifying specific packages are not rebuilt.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/454428
base-commit: 6afbd37faac53e9f935aecea2535a77122d1187f
