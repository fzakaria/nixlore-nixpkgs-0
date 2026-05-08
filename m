From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Fri, 08 May 2026 03:37:00 +0000
Message-ID: <506700.c4403092476@nixpkgs.nixlore.dev>
In-Reply-To: <506700@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#issuecomment-4403092476
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dear @NixOS/android experts, could you kindly help identify the cause of the Android-related build evaluation failure?

I have trouble locating the issue and is not competent enough to come up with a reproduction without running `nixpkgs-review` on this PR.
```
error:
       … while evaluating attribute '"tests.cross.gcc.file.aarch64-android-prebuilt"'
         at /home/runner/.cache/nixpkgs-review/pr-506700/nixpkgs/lib/attrsets.nix:982:47:
          981|   */
          982|   nameValuePair = name: value: { inherit name value; };
             |                                               ^
          983|

       … while evaluating attribute 'broken'
         at /nix/store/7vx84f2x4ia40l51mygff002khzwlcgh-nixpkgs-review-3.7.0/lib/python3.13/site-packages/nixpkgs_review/nix/evalAttrs.nix:45:26:
           44|         lib.nameValuePair (if output == "out" then name else "${name}.${output}") {
           45|           inherit exists broken;
             |                          ^
           46|           path = if !broken then maybePath.value else null;

       … in the right operand of the OR (||) operator
         at /nix/store/7vx84f2x4ia40l51mygff002khzwlcgh-nixpkgs-review-3.7.0/lib/python3.13/site-packages/nixpkgs_review/nix/evalAttrs.nix:42:28:
           41|           maybePath = tryEval "${lib.getOutput output pkg}";
           42|           broken = !exists || !maybePath.success;
             |                            ^
           43|         in

       … in the argument of the not operator
         at /nix/store/7vx84f2x4ia40l51mygff002khzwlcgh-nixpkgs-review-3.7.0/lib/python3.13/site-packages/nixpkgs_review/nix/evalAttrs.nix:42:32:
           41|           maybePath = tryEval "${lib.getOutput output pkg}";
           42|           broken = !exists || !maybePath.success;
             |                                ^
           43|         in

       … while calling the 'tryEval' builtin
         at /nix/store/7vx84f2x4ia40l51mygff002khzwlcgh-nixpkgs-review-3.7.0/lib/python3.13/site-packages/nixpkgs_review/nix/evalAttrs.nix:41:23:
           40|           # some packages are set to null if they aren't compatible with a platform or package set
           41|           maybePath = tryEval "${lib.getOutput output pkg}";
             |                       ^
           42|           broken = !exists || !maybePath.success;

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

       … while evaluating derivation 'test-file-5.45-aarch64-unknown-linux-android'
         whose name attribute is located at /home/runner/.cache/nixpkgs-review/pr-506700/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:535:11

       … while evaluating attribute 'buildCommand' of derivation 'test-file-5.45-aarch64-unknown-linux-android'
         at /home/runner/.cache/nixpkgs-review/pr-506700/nixpkgs/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … from call site
         at /home/runner/.cache/nixpkgs-review/pr-506700/nixpkgs/pkgs/test/cross/default.nix:58:23:
           57|         # run emulator to get actual value
           58|         ${emulator} ${getExecutable crossPkgs pkgFun exec} ${args'} \
             |                       ^
           59|           | dos2unix > $out/actual

       … while calling 'getExecutable'
         at /home/runner/.cache/nixpkgs-review/pr-506700/nixpkgs/pkgs/test/cross/default.nix:18:19:
           17|   getExecutable =
           18|     pkgs: pkgFun: exec:
             |                   ^
           19|     "${pkgFun pkgs}${exec}${pkgs.stdenv.hostPlatform.extensions.executable}";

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

       … while evaluating derivation 'file-aarch64-unknown-linux-android-5.45'
         whose name attribute is located at /home/runner/.cache/nixpkgs-review/pr-506700/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:535:11

       … while evaluating attribute 'buildInputs' of derivation 'file-aarch64-unknown-linux-android-5.45'
         at /home/runner/.cache/nixpkgs-review/pr-506700/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:587:11:
          586|           depsHostHost = hostHostOutputs;
          587|           buildInputs = hostTargetOutputs;
             |           ^
          588|           depsTargetTarget = targetTargetOutputs;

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

       … while evaluating derivation 'zlib-aarch64-unknown-linux-android-1.3.2'
         whose name attribute is located at /home/runner/.cache/nixpkgs-review/pr-506700/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:535:11

       … while evaluating attribute 'makeFlags' of derivation 'zlib-aarch64-unknown-linux-android-1.3.2'
         at /home/runner/.cache/nixpkgs-review/pr-506700/nixpkgs/pkgs/development/libraries/zlib/default.nix:140:3:
          139|
          140|   makeFlags = [
             |   ^
          141|     "PREFIX=${stdenv.cc.targetPrefix}"

       … while evaluating the attribute 'cc.targetPrefix'
         at /home/runner/.cache/nixpkgs-review/pr-506700/nixpkgs/pkgs/stdenv/generic/default.nix:224:15:
          223|
          224|       inherit cc hasCC;
             |               ^
          225|

       … while evaluating the attribute 'androidndkPkgs_27.clang'
         at /home/runner/.cache/nixpkgs-review/pr-506700/nixpkgs/pkgs/top-level/all-packages.nix:1552:3:
         1551|   androidndkPkgs = androidndkPkgs_27;
         1552|   androidndkPkgs_27 = (callPackage ../development/androidndk-pkgs { })."27";
             |   ^
         1553|   androidndkPkgs_28 = (callPackage ../development/androidndk-pkgs { })."28";

       … while selecting an attribute
         at /home/runner/.cache/nixpkgs-review/pr-506700/nixpkgs/pkgs/stdenv/cross/default.nix:113:17:
          112|               else if crossSystem.useAndroidPrebuilt or false then
          113|                 buildPackages."androidndkPkgs_${crossSystem.androidNdkVersion}".clang
             |                 ^
          114|               else if

       error: expected a set but found null: null
```
