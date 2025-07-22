From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.nampa
Date: Tue, 22 Jul 2025 05:42:17 +0000
Message-ID: <427333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427333
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- `nix build github:NixOS/nixpkgs/nixos-unstable#python3Packages.nampa`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error:
       … while evaluating the attribute 'drvPath'
         at /nix/store/447w8i6j7bki5bzxbhqb7jiwx8h0b544-source/lib/customisation.nix:418:7:
          417|     // {
          418|       drvPath =
             |       ^
          419|         assert condition;

       … while evaluating the attribute 'drvPath'
         at /nix/store/447w8i6j7bki5bzxbhqb7jiwx8h0b544-source/lib/customisation.nix:418:7:
          417|     // {
          418|       drvPath =
             |       ^
          419|         assert condition;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'python3.13-angr-9.2.154'
         whose name attribute is located at /nix/store/447w8i6j7bki5bzxbhqb7jiwx8h0b544-source/pkgs/stdenv/generic/make-derivation.nix:482:13

       … while evaluating attribute 'propagatedBuildInputs' of derivation 'python3.13-angr-9.2.154'
         at /nix/store/447w8i6j7bki5bzxbhqb7jiwx8h0b544-source/pkgs/stdenv/generic/make-derivation.nix:544:13:
          543|             depsHostHostPropagated = elemAt (elemAt propagatedDependencies 1) 0;
          544|             propagatedBuildInputs = elemAt (elemAt propagatedDependencies 1) 1;
             |             ^
          545|             depsTargetTargetPropagated = elemAt (elemAt propagatedDependencies 2) 0;

       … while evaluating the attribute 'out.outPath'
         at /nix/store/447w8i6j7bki5bzxbhqb7jiwx8h0b544-source/lib/customisation.nix:400:13:
          399|               drv.${outputName}.drvPath;
          400|             outPath =
             |             ^
          401|               assert condition;

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'python3.13-nampa-1.0'
         whose name attribute is located at /nix/store/447w8i6j7bki5bzxbhqb7jiwx8h0b544-source/pkgs/stdenv/generic/make-derivation.nix:482:13

       … while evaluating attribute 'propagatedBuildInputs' of derivation 'python3.13-nampa-1.0'
         at /nix/store/447w8i6j7bki5bzxbhqb7jiwx8h0b544-source/pkgs/stdenv/generic/make-derivation.nix:544:13:
          543|             depsHostHostPropagated = elemAt (elemAt propagatedDependencies 1) 0;
          544|             propagatedBuildInputs = elemAt (elemAt propagatedDependencies 1) 1;
             |             ^
          545|             depsTargetTargetPropagated = elemAt (elemAt propagatedDependencies 2) 0;

       … in the condition of the assert statement
         at /nix/store/447w8i6j7bki5bzxbhqb7jiwx8h0b544-source/lib/customisation.nix:401:15:
          400|             outPath =
          401|               assert condition;
             |               ^
          402|               drv.${outputName}.outPath;

       … in the right operand of the IMPL (->) operator
         at /nix/store/447w8i6j7bki5bzxbhqb7jiwx8h0b544-source/pkgs/development/interpreters/python/mk-python-derivation.nix:463:11:
          462|           drv.disabled
          463|           -> throw "${removePrefix namePrefix drv.name} not supported for interpreter ${python.executable}"
             |           ^
          464|         ) { } drv

       … while calling the 'throw' builtin
         at /nix/store/447w8i6j7bki5bzxbhqb7jiwx8h0b544-source/pkgs/development/interpreters/python/mk-python-derivation.nix:463:14:
          462|           drv.disabled
          463|           -> throw "${removePrefix namePrefix drv.name} not supported for interpreter ${python.executable}"
             |              ^
          464|         ) { } drv

       error: future-1.0.0 not supported for interpreter python3.13
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.36, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source`

### Notify maintainers

@fabaff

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
GitHub: https://github.com/NixOS/nixpkgs/issues/427333
