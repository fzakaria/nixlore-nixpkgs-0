From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pymol
Date: Tue, 29 Jul 2025 14:24:58 +0000
Message-ID: <429364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429364
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce
```
nix-develop -p pymol
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

Hydra search *still* gives a 500 error

### Relevant log output
```console
❯ nix-shell -p pymol
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/8797hshpb8qqgfqnyqm8af2rd17lhrva-source/pkgs/stdenv/generic/make-derivation.nix:482:13

       … while evaluating attribute 'buildInputs' of derivation 'shell'
         at /nix/store/8797hshpb8qqgfqnyqm8af2rd17lhrva-source/pkgs/stdenv/generic/make-derivation.nix:537:13:
          536|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          537|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          538|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: numpy-1.26.4 not supported for interpreter python3.13
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.7, NixOS, 25.11 (Xantusia), 25.11.20250723.fc02ee7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.29.1`
 - nixpkgs: `/nix/store/8797hshpb8qqgfqnyqm8af2rd17lhrva-source`

### Notify maintainers

@natsukium @samlich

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
GitHub: https://github.com/NixOS/nixpkgs/issues/429364
