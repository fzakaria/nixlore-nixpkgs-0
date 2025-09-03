From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pgcli
Date: Wed, 03 Sep 2025 11:09:50 +0000
Message-ID: <439812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439812
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build `pgcli` on `aarch64-darwin`. Will fail due to `postgresql-test-hook` being marked broken.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error:
       … while evaluating the attribute 'drvPath'
         at /nix/store/4ib3d3fpcjrvd3fzb8xjja2nzp655sbz-source/lib/customisation.nix:428:7:
          427|     // {
          428|       drvPath =
             |       ^
          429|         assert condition;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'python3.13-pgcli-4.3.0'
         whose name attribute is located at /nix/store/4ib3d3fpcjrvd3fzb8xjja2nzp655sbz-source/pkgs/stdenv/generic/make-derivation.nix:538:13

       … while evaluating attribute 'propagatedBuildInputs' of derivation 'python3.13-pgcli-4.3.0'
         at /nix/store/4ib3d3fpcjrvd3fzb8xjja2nzp655sbz-source/pkgs/stdenv/generic/make-derivation.nix:597:13:
          596|             depsHostHostPropagated = elemAt (elemAt propagatedDependencies 1) 0;
          597|             propagatedBuildInputs = elemAt (elemAt propagatedDependencies 1) 1;
             |             ^
          598|             depsTargetTargetPropagated = elemAt (elemAt propagatedDependencies 2) 0;

       … while evaluating the attribute 'out.outPath'
         at /nix/store/4ib3d3fpcjrvd3fzb8xjja2nzp655sbz-source/lib/customisation.nix:410:13:
          409|               drv.${outputName}.drvPath;
          410|             outPath =
             |             ^
          411|               assert condition;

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

       … while evaluating derivation 'python3.13-pgspecial-2.2.1'
         whose name attribute is located at /nix/store/4ib3d3fpcjrvd3fzb8xjja2nzp655sbz-source/pkgs/stdenv/generic/make-derivation.nix:538:13

       … while evaluating attribute 'nativeBuildInputs' of derivation 'python3.13-pgspecial-2.2.1'
         at /nix/store/4ib3d3fpcjrvd3fzb8xjja2nzp655sbz-source/pkgs/stdenv/generic/make-derivation.nix:587:13:
          586|             depsBuildBuild = elemAt (elemAt dependencies 0) 0;
          587|             nativeBuildInputs = elemAt (elemAt dependencies 0) 1;
             |             ^
          588|             depsBuildTarget = elemAt (elemAt dependencies 0) 2;

       … in the condition of the assert statement
         at /nix/store/4ib3d3fpcjrvd3fzb8xjja2nzp655sbz-source/lib/customisation.nix:411:15:
          410|             outPath =
          411|               assert condition;
             |               ^
          412|               drv.${outputName}.outPath;

       … while evaluating the attribute 'handled'
         at /nix/store/4ib3d3fpcjrvd3fzb8xjja2nzp655sbz-source/pkgs/stdenv/generic/check-meta.nix:663:9:
          662|         # or, alternatively, just output a warning message.
          663|         handled = (
             |         ^
          664|           if valid == "yes" then

       … from call site
         at /nix/store/4ib3d3fpcjrvd3fzb8xjja2nzp655sbz-source/pkgs/stdenv/generic/check-meta.nix:667:14:
          666|           else if valid == "no" then
          667|             (handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; })
             |              ^
          668|           else if valid == "warn" then

       … while calling 'handleEvalIssue'
         at /nix/store/4ib3d3fpcjrvd3fzb8xjja2nzp655sbz-source/pkgs/stdenv/generic/check-meta.nix:312:5:
          311|     { meta, attrs }:
          312|     {
             |     ^
          313|       reason,

       … while calling the 'throw' builtin
         at /nix/store/4ib3d3fpcjrvd3fzb8xjja2nzp655sbz-source/pkgs/stdenv/generic/check-meta.nix:329:5:
          328|     in
          329|     handler msg;
             |     ^
          330|

       error: Package ‘postgresql-test-hook’ in /nix/store/4ib3d3fpcjrvd3fzb8xjja2nzp655sbz-source/pkgs/build-support/trivial-builders/default.nix:80 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
nix build ".#pgcli" --show-trace  3.35s user 2.06s system 49% cp
```
### Additional context

The hydra build is a few days old. That commit build for me, but the latest `master` does not.

The build is successful if `NIXPKGS_ALLOW_BROKEN=1` is set.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/ii5jnrp0j1whxs12z46ya4yzcp7f6y8g-nixpkgs/nixpkgs`

### Notify maintainers

@dywedir
@SuperSandro2000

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
GitHub: https://github.com/NixOS/nixpkgs/issues/439812
