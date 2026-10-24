From: "chrisrnj" <chrisrnj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: heroic
Date: Sat, 24 Oct 2026 08:50:44 +0000
Message-ID: <578211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578211
X-GitHub-Login: chrisrnj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Although support for aarch64-linux platform is listed, heroic fails to build due to its dependency on steam.
1. Use `nix-shell -p heroic` on an aarch64-linux NixOS installation.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/fkrgkr1glraxczxx0i9gm9zqjd118i2p-source/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'buildInputs' of derivation 'shell'
         at /nix/store/fkrgkr1glraxczxx0i9gm9zqjd118i2p-source/pkgs/stdenv/generic/make-derivation.nix:722:11:
          721|           depsHostHost = hostHostOutputs;
          722|           buildInputs = hostTargetOutputs;
             |           ^
          723|           depsTargetTarget = targetTargetOutputs;

       … while calling the 'getAttr' builtin
         at «nix-internal»/derivation-internal.nix:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'heroic-2.22.4'
         whose name attribute is located at /nix/store/fkrgkr1glraxczxx0i9gm9zqjd118i2p-source/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'buildCommand' of derivation 'heroic-2.22.4'
         at /nix/store/fkrgkr1glraxczxx0i9gm9zqjd118i2p-source/pkgs/build-support/build-fhsenv-bubblewrap/default.nix:341:9:
          340|       {
          341|         buildCommand = ''
             |         ^
          342|           mkdir -p $out/bin

       … while calling the 'getAttr' builtin
         at «nix-internal»/derivation-internal.nix:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'heroic-2.22.4-bwrap'
         whose name attribute is located at /nix/store/fkrgkr1glraxczxx0i9gm9zqjd118i2p-source/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'text' of derivation 'heroic-2.22.4-bwrap'
         at /nix/store/fkrgkr1glraxczxx0i9gm9zqjd118i2p-source/pkgs/build-support/trivial-builders/default.nix:137:11:
          136|           name
          137|           text
             |           ^
          138|           executable

       … from call site
         at /nix/store/fkrgkr1glraxczxx0i9gm9zqjd118i2p-source/pkgs/build-support/build-fhsenv-bubblewrap/default.nix:336:49:
          335|
          336|         bin = writeShellScript "${name}-bwrap" (bwrapCmd {
             |                                                 ^
          337|           initArgs = ''"$@"'';

       … while calling 'bwrapCmd'
         at /nix/store/fkrgkr1glraxczxx0i9gm9zqjd118i2p-source/pkgs/build-support/build-fhsenv-bubblewrap/default.nix:170:11:
          169|         bwrapCmd =
          170|           {
             |           ^
          171|             initArgs ? "",

       … while calling the 'getAttr' builtin
         at «nix-internal»/derivation-internal.nix:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'heroic-2.22.4-fhsenv-rootfs'
         whose name attribute is located at /nix/store/fkrgkr1glraxczxx0i9gm9zqjd118i2p-source/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'exportReferencesGraph' of derivation 'heroic-2.22.4-fhsenv-rootfs'
         at /nix/store/fkrgkr1glraxczxx0i9gm9zqjd118i2p-source/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix:223:9:
          222|         __structuredAttrs = true;
          223|         exportReferencesGraph.graph = lib.concatMap (p: p.paths) allPaths;
             |         ^
          224|         inherit

       … while evaluating attribute 'graph'
         at /nix/store/fkrgkr1glraxczxx0i9gm9zqjd118i2p-source/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix:223:9:
          222|         __structuredAttrs = true;
          223|         exportReferencesGraph.graph = lib.concatMap (p: p.paths) allPaths;
             |         ^
          224|         inherit

       … while evaluating list element at index 61
         at /nix/store/fkrgkr1glraxczxx0i9gm9zqjd118i2p-source/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix:223:9:
          222|         __structuredAttrs = true;
          223|         exportReferencesGraph.graph = lib.concatMap (p: p.paths) allPaths;
             |         ^
          224|         inherit

       … while calling the 'getAttr' builtin
         at «nix-internal»/derivation-internal.nix:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'glibc-multi-2.44-57'
         whose name attribute is located at /nix/store/fkrgkr1glraxczxx0i9gm9zqjd118i2p-source/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'buildCommand' of derivation 'glibc-multi-2.44-57'
         at /nix/store/fkrgkr1glraxczxx0i9gm9zqjd118i2p-source/pkgs/build-support/trivial-builders/default.nix:88:9:
           87|         inherit name;
           88|         buildCommand = lib.toFunction buildCommand finalAttrs;
             |         ^
           89|         passAsFile = defaultPassAsFile ++ (userAttrs.passAsFile or [ ]);

       … from call site
         at /nix/store/fkrgkr1glraxczxx0i9gm9zqjd118i2p-source/pkgs/build-support/trivial-builders/default.nix:88:24:
           87|         inherit name;
           88|         buildCommand = lib.toFunction buildCommand finalAttrs;
             |                        ^
           89|         passAsFile = defaultPassAsFile ++ (userAttrs.passAsFile or [ ]);

       … while calling 'toFunction'
         at /nix/store/fkrgkr1glraxczxx0i9gm9zqjd118i2p-source/lib/trivial.nix:1211:16:
         1210|   */
         1211|   toFunction = v: if isFunction v then v else k: v;
             |                ^
         1212|

       … while evaluating a branch condition
         at /nix/store/fkrgkr1glraxczxx0i9gm9zqjd118i2p-source/lib/trivial.nix:1211:19:
         1210|   */
         1211|   toFunction = v: if isFunction v then v else k: v;
             |                   ^
         1212|

       … from call site
         at /nix/store/fkrgkr1glraxczxx0i9gm9zqjd118i2p-source/lib/trivial.nix:1211:22:
         1210|   */
         1211|   toFunction = v: if isFunction v then v else k: v;
             |                      ^
         1212|

       … while calling anonymous lambda
         at /nix/store/fkrgkr1glraxczxx0i9gm9zqjd118i2p-source/lib/trivial.nix:1131:5:
         1130|     in
         1131|     f: isFunction f || (f ? __functor && isFunction f.__functor && isFunction (f.__functor f));
             |     ^
         1132|

       … in the left operand of the OR (||) operator
         at /nix/store/fkrgkr1glraxczxx0i9gm9zqjd118i2p-source/lib/trivial.nix:1131:21:
         1130|     in
         1131|     f: isFunction f || (f ? __functor && isFunction f.__functor && isFunction (f.__functor f));
             |                     ^
         1132|

       … while calling the 'isFunction' builtin
         at /nix/store/fkrgkr1glraxczxx0i9gm9zqjd118i2p-source/lib/trivial.nix:1131:8:
         1130|     in
         1131|     f: isFunction f || (f ? __functor && isFunction f.__functor && isFunction (f.__functor f));
             |        ^
         1132|

       … while calling the 'throw' builtin
         at /nix/store/fkrgkr1glraxczxx0i9gm9zqjd118i2p-source/pkgs/top-level/stage.nix:251:9:
          250|       else
          251|         throw "i686 Linux package set can only be used with the x86 family.";
             |         ^
          252|

       error: i686 Linux package set can only be used with the x86 family.
```

### Additional context

heroic-unwrapped works fine

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 7.1.13, NixOS, 26.11 (Zokor), 26.11.20261020.02c087f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/fkrgkr1glraxczxx0i9gm9zqjd118i2p-source`


### Notify maintainers

@TomaSajt @iedame @keenanweaver @DieracDelta @Golbinex

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/578211
