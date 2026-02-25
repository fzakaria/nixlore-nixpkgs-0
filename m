From: "BedHedd" <BedHedd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: guake build error: sphinx-9.1.0 not supported for interpreter python3.11
Date: Wed, 25 Feb 2026 05:03:52 +0000
Message-ID: <493913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493913
X-GitHub-Login: BedHedd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

I am trying to update my flake with a rebuild. After some further debugging with chatgpt, I think it is guake.

There's another issue that has this same sphinx error, but for a different package
https://github.com/NixOS/nixpkgs/issues/493884#issue-3986775320

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
nix build -L --show-trace .#nixosConfigurations.master-of-cooling.pkgs.guake
error:
       … while evaluating the attribute 'drvPath'
         at /nix/store/zkrz054gvl1dcxkw25d8lgx8l10px665-source/lib/customisation.nix:446:7:
          445|     // {
          446|       drvPath =
             |       ^
          447|         assert condition;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'guake-3.10.1'
         whose name attribute is located at /nix/store/zkrz054gvl1dcxkw25d8lgx8l10px665-source/pkgs/stdenv/generic/make-derivation.nix:536:13

       … while evaluating attribute 'nativeBuildInputs' of derivation 'guake-3.10.1'
         at /nix/store/zkrz054gvl1dcxkw25d8lgx8l10px665-source/pkgs/stdenv/generic/make-derivation.nix:585:13:
          584|             depsBuildBuild = elemAt (elemAt dependencies 0) 0;
          585|             nativeBuildInputs = elemAt (elemAt dependencies 0) 1;
             |             ^
          586|             depsBuildTarget = elemAt (elemAt dependencies 0) 2;

       … while evaluating the attribute 'out.outPath'
         at /nix/store/zkrz054gvl1dcxkw25d8lgx8l10px665-source/lib/customisation.nix:428:13:
          427|               drv.${outputName}.drvPath;
          428|             outPath =
             |             ^
          429|               assert condition;

       … while evaluating the attribute 'out.outPath'
         at /nix/store/zkrz054gvl1dcxkw25d8lgx8l10px665-source/lib/customisation.nix:428:13:
          427|               drv.${outputName}.drvPath;
          428|             outPath =
             |             ^
          429|               assert condition;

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

       … while evaluating derivation 'python3.11-pip-25.3'
         whose name attribute is located at /nix/store/zkrz054gvl1dcxkw25d8lgx8l10px665-source/pkgs/stdenv/generic/make-derivation.nix:536:13

       … while evaluating attribute 'nativeBuildInputs' of derivation 'python3.11-pip-25.3'
         at /nix/store/zkrz054gvl1dcxkw25d8lgx8l10px665-source/pkgs/stdenv/generic/make-derivation.nix:585:13:
          584|             depsBuildBuild = elemAt (elemAt dependencies 0) 0;
          585|             nativeBuildInputs = elemAt (elemAt dependencies 0) 1;
             |             ^
          586|             depsBuildTarget = elemAt (elemAt dependencies 0) 2;

       … in the condition of the assert statement
         at /nix/store/zkrz054gvl1dcxkw25d8lgx8l10px665-source/lib/customisation.nix:429:15:
          428|             outPath =
          429|               assert condition;
             |               ^
          430|               drv.${outputName}.outPath;

       … in the right operand of the IMPL (->) operator
         at /nix/store/zkrz054gvl1dcxkw25d8lgx8l10px665-source/pkgs/development/interpreters/python/mk-python-derivation.nix:461:11:
          460|           drv.disabled
          461|           -> throw "${removePrefix namePrefix drv.name} not supported for interpreter ${python.executable}"
             |           ^
          462|         ) { } drv

       … while calling the 'throw' builtin
         at /nix/store/zkrz054gvl1dcxkw25d8lgx8l10px665-source/pkgs/development/interpreters/python/mk-python-derivation.nix:461:14:
          460|           drv.disabled
          461|           -> throw "${removePrefix namePrefix drv.name} not supported for interpreter ${python.executable}"
             |              ^
          462|         ) { } drv

       error: sphinx-9.1.0 not supported for interpreter python3.11
```
### Additional context

If I override it to python 312 the error doesn't show up
```
sudo nix build -L --show-trace --impure --expr "
                                                                   let
                                                                     flake = builtins.getFlake (toString ./.);
                                                                     pkgs = flake.outputs.nixosConfigurations.\"master-of-cooling\".pkgs;
                                                                   in
                                                                     (
                                                                       (pkgs.guake.override {
                                                                         python311 = pkgs.python312;
                                                                         python311Packages = pkgs.python312Packages;
                                                                       }).overridePythonAttrs (old: {
                                                                         propagatedBuildInputs = (old.propagatedBuildInputs or []) ++ [ pkgs.python312Packages.distutils ];
                                                                         nativeBuildInputs = (old.nativeBuildInputs or []) ++ [ pkgs.desktop-file-utils ];
                                                                       })
                                                                     )
                                                                   "
```
### System metadata
```
nix-shell -p nix-info --run "nix-info -m"
warning: ignoring the client-specified setting 'auto-optimise-store', because it is a restricted setting and you are not a trusted user
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.0, NixOS, 26.05 (Yarara), 26.05.20260213.a82ccc3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/4ggd0kb8as38xa0kr730qpnsa89df0x7-source`
```
### Notify maintainers

@msteen  @heywoodlh

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/493913
