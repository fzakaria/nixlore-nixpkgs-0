From: "pfmephisto" <pfmephisto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.cupy
Date: Thu, 24 Jul 2025 13:47:25 +0000
Message-ID: <428055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428055
X-GitHub-Login: pfmephisto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build cupy specifically for python 3.13

`NIXPKGS_ALLOW_UNFREE=1 nix build nixpkgs#python313Packages.cupy --impure`
or `nix-shell -p python313Packages.cupy`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
➤ NIXPKGS_ALLOW_UNFREE=1 nix-shell -p python313Packages.cupy --impure
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/pkgs/stdenv/generic/make-derivation.nix:461:13

       … while evaluating attribute 'buildInputs' of derivation 'shell'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/pkgs/stdenv/generic/make-derivation.nix:516:13:
          515|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          516|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          517|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: cython-0.29.37.1 not supported for interpreter python3.13
```
### Additional context

Looks like `cupy` is using `cython_0` (Version: 0.29.37.1) which is incompatible with python 3.13.
Overriding `cython_0` with `cython_3_1` and bumping the version to 13.5.1 seems to fix the issue.

### System metadata

➤ nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.11 (Xantusia), 25.11.20250613.ee930f9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source`

### Notify maintainers

@hyphon81

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/428055
