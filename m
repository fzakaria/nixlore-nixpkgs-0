From: "4parat" <4parat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/65] Passagemath
Date: Wed, 11 Nov 2026 18:51:37 +0000
Message-ID: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

This PR introduces nix package expressions to build [passagemath](https://github.com/passagemath), which is a modularized fork of [SageMath](https://github.com/sagemath/sage/).

SageMath being a quite complete package, this PR contains a lot of package definitions (sorry for that...).
But this mean that in the future, anyone could add their passagemath extensions, like a regular Python package.

This implementation was made to be able to use SageMath alongside other Python3 packages in the same Python environment, which is not possible with the current implementation of SageMath in `nixpkgs` (to my knowledge).

The PR includes:
- A lot of package definitions, to build up to `passagemath-standard`, which provides the same functionnalities as SageMath in theory
- A nix specific implementation of the package `passagemath-conf`, which is required for runtime dependencies
- Some downgraded dependencies
- Runtime configuration packages, which aim to provide runtime dependencies to passagemath packages.
- A fix to find cython modules inside `passagemath-environment` (it's required to run %%cython cells inside ipython for instance)

There are lot more informations in the README at `pkgs/development/python-modules/passagemath/README.md`.

## Feedback

This PR is currently a draft. I would particularly appreciate feedback on:
- Compliance with nixpkgs packaging conventions and package metadata.
- The architecture of mkSageRuntimeConfig and the runtime configuration packages.
- The handling of local dependency downgrades.
- Package organization and opportunities for simplification. 
- Any ambiguity or lack of documentation on code.

## AI Usage

- Due to the number of packages required to build `passagemath-standard`, I used AI to generate most of the package definitions.
- The code is fully understood by the creator (except for the `passagemath-setup`'s python file, only the fix is understood)
- Some small parts of the README are AI due to english skill issues
- I will add the `Assisted-by` tag in the future on each commits

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586858
base-commit: 6f2c7e2c95d58443f21a35d07ff34fbd413595fd
