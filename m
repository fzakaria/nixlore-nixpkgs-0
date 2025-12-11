From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: deb-compile (`(import pkgs/build-support/vm/test.nix).buildInDebian`)
Date: Thu, 11 Dec 2025 22:20:08 +0000
Message-ID: <469998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469998
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. Create a file named `vmTools-buildInDebian-test.nix` that contains the following Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      nixpkgsCommit = "cd3325f49144f731e5ae3c13ac7f2cfb62dcd1f4";
      nixpkgsDirectory = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
        sha256 = "1zxkfljfwla2p5hx7n3c2w6267lfc07s5pszj7k6rwqxzh1y2w7f";
      };
      vmToolsTests = import "${nixpkgsDirectory}/pkgs/build-support/vm/test.nix";
    in
    vmToolsTests.buildInDebian
    ```
1. Try to build that Nix expression by running this command:

    ```bash
    nix-build --show-trace <path to vmTools-buildInDebian-test.nix>
    ```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error:
       … in the condition of the assert statement
         at /nix/store/sy27jpcjg7l088wcb91fla3wfxyc4z6f-source/lib/customisation.nix:430:9:
          429|       drvPath =
          430|         assert condition;
             |         ^
          431|         drv.drvPath;

       … while calling the 'seq' builtin
         at /nix/store/sy27jpcjg7l088wcb91fla3wfxyc4z6f-source/lib/customisation.nix:105:29:
          104|     in
          105|     flip (extendDerivation (seq drv.drvPath true)) newDrv (
             |                             ^
          106|       {

       … while evaluating the attribute 'drvPath'
         at /nix/store/sy27jpcjg7l088wcb91fla3wfxyc4z6f-source/lib/customisation.nix:429:7:
          428|     // {
          429|       drvPath =
             |       ^
          430|         assert condition;

       … in the condition of the assert statement
         at /nix/store/sy27jpcjg7l088wcb91fla3wfxyc4z6f-source/lib/customisation.nix:430:9:
          429|       drvPath =
          430|         assert condition;
             |         ^
          431|         drv.drvPath;

       … while calling the 'seq' builtin
         at /nix/store/sy27jpcjg7l088wcb91fla3wfxyc4z6f-source/lib/customisation.nix:105:29:
          104|     in
          105|     flip (extendDerivation (seq drv.drvPath true)) newDrv (
             |                             ^
          106|       {

       … while evaluating the attribute 'drvPath'
         at /nix/store/sy27jpcjg7l088wcb91fla3wfxyc4z6f-source/lib/customisation.nix:429:7:
          428|     // {
          429|       drvPath =
             |       ^
          430|         assert condition;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'deb-compile'
         whose name attribute is located at /nix/store/sy27jpcjg7l088wcb91fla3wfxyc4z6f-source/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'diskImage' of derivation 'deb-compile'
         at /nix/store/sy27jpcjg7l088wcb91fla3wfxyc4z6f-source/pkgs/build-support/vm/test.nix:50:7:
           49|       src = patchelf.src;
           50|       diskImage = diskImages.ubuntu1804i386;
             |       ^
           51|       diskImageFormat = "qcow2";

       error: attribute 'ubuntu1804i386' missing
       at /nix/store/sy27jpcjg7l088wcb91fla3wfxyc4z6f-source/pkgs/build-support/vm/test.nix:50:19:
           49|       src = patchelf.src;
           50|       diskImage = diskImages.ubuntu1804i386;
             |                   ^
           51|       diskImageFormat = "qcow2";
       Did you mean ubuntu2204i386?
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.05 (Warbler), 25.05.812554.6faeb062ee4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/d6891wvkwmzjg2paph543qnz7ly6bi98-nixos-25.05/nixos`

### Notify maintainers

Unfortunately, it looks like this package doesn’t have any maintainers. That being said, it looks like @ck3d and @Stunkymonkey are the two people who have modified this package most recently.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/469998
