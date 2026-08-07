From: "ejstrunz" <ejstrunz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] generic-stack-builder: fix error when using default extraArgs with buildStackProject
Date: Fri, 07 Aug 2026 21:55:34 +0000
Message-ID: <550320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550320
X-GitHub-Login: ejstrunz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, simple use of `buildStackProject` throws an error. Take for example this `shell.nix` with a stack project located at `./test`:
```nix
{ ... }: let
  pkgs = import <nixpkgs> {};
in
pkgs.haskell.lib.buildStackProject {
  name = "test";
  src = ./test;
}

```
When invoking `nix-shell`:
```
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'test'
         whose name attribute is located at /nix/store/3534kmswzarh1x778kw7n57vacwqa751-nixos-26.05/nixos/pkgs/stdenv/generic/make-derivation.nix:647:11

       … while evaluating attribute 'STACK_IN_NIX_EXTRA_ARGS' of derivation 'test'

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `STACK_IN_NIX_EXTRA_ARGS` attribute is of type list.
```
This is because the default value for `extraArgs` is `[]`, which is not permitted in `env`. Without this PR, the problem can be worked around by setting `extraArgs = "";` in the derivation.

The reason why this has gone unnoticed is because there are no actual [packages depending on `buildStackProject`](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+buildStackProject&type=code). Therefore I have written a test `tests.haskell.stack` which tries to build a simple empty project. I made it a global test in case anyone wishes to add more stack-related tests in the future, but I can move it to `passthru.tests` on `generic-stack-builder` if preferred.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
    * Ran `nix-build -A tests.haskell`.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  * Ran test stack project.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
   * No AI usage.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/550320
base-commit: 0e03945b0f76195fa2b3f58f964742aabddc64fc
