From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sqlite: Infinite recursion when cross compiling to aarch64-android
Date: Sun, 05 Oct 2025 14:38:42 +0000
Message-ID: <448874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448874
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

`nix build --show-trace -L github:NixOS/nixpkgs#pkgsCross.aarch64-android.sqlite` fails with `error: infinite recursion encountered`

### Steps to reproduce
```
nix build --show-trace -L github:NixOS/nixpkgs#pkgsCross.aarch64-android.sqlite
```
### Expected behaviour

Package should build

### Screenshots

_No response_

### Relevant log output
```console
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'sqlite-aarch64-unknown-linux-android-3.50.4'
         whose name attribute is located at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'buildInputs' of derivation 'sqlite-aarch64-unknown-linux-android-3.50.4'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:596:13:
          595|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          596|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          597|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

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

       … while evaluating derivation 'zlib-aarch64-unknown-linux-android-1.3.1'
         whose name attribute is located at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'makeFlags' of derivation 'zlib-aarch64-unknown-linux-android-1.3.1'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/development/libraries/zlib/default.nix:138:3:
          137|
          138|   makeFlags = [
             |   ^
          139|     "PREFIX=${stdenv.cc.targetPrefix}"

       … while evaluating the attribute 'cc.targetPrefix'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/default.nix:209:15:
          208|
          209|       inherit cc hasCC;
             |               ^
          210|

       … while evaluating the attribute 'llvmPackages.clang'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/development/compilers/llvm/common/default.nix:199:7:
          198|       # pick clang appropriate for package set we are targeting
          199|       clang =
             |       ^
          200|         if stdenv.targetPlatform.libc == null then

       … while evaluating the attribute 'clangUseLLVM'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/development/compilers/llvm/common/default.nix:271:7:
          270|
          271|       clangUseLLVM = wrapCCWith rec {
             |       ^
          272|         cc = tools.clang-unwrapped;

       … from call site
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/development/compilers/llvm/common/default.nix:271:22:
          270|
          271|       clangUseLLVM = wrapCCWith rec {
             |                      ^
          272|         cc = tools.clang-unwrapped;

       … while calling 'wrapCCWith'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/top-level/all-packages.nix:5578:5:
         5577|   wrapCCWith =
         5578|     {
             |     ^
         5579|       cc,

       … from call site
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/top-level/all-packages.nix:5600:5:
         5599|     }@extraArgs:
         5600|     callPackage ../build-support/cc-wrapper (
             |     ^
         5601|       let

       … while calling 'callPackageWith'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/customisation.nix:260:19:
          259|   callPackageWith =
          260|     autoArgs: fn: args:
             |                   ^
          261|     let

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/customisation.nix:317:7:
          316|     if missingArgs == { } then
          317|       makeOverridable f allArgs
             |       ^
          318|     # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … from call site
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/trivial.nix:1009:5:
         1008|     # TODO: Should we add call-time "type" checking like built in?
         1009|     __functor = self: f;
             |     ^
         1010|     __functionArgs = args;

       … while calling anonymous lambda
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/customisation.nix:162:7:
          161|     mirrorArgs (
          162|       origArgs:
             |       ^
          163|       let

       … while evaluating a branch condition
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/customisation.nix:183:7:
          182|       in
          183|       if isAttrs result then
             |       ^
          184|         result

       … while calling the 'isAttrs' builtin
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/customisation.nix:183:10:
          182|       in
          183|       if isAttrs result then
             |          ^
          184|         result

       … from call site
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/customisation.nix:164:18:
          163|       let
          164|         result = f origArgs;
             |                  ^
          165|

       … while calling anonymous lambda
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/build-support/cc-wrapper/default.nix:8:1:
            7|
            8| {
             | ^
            9|   name ? "",

       … in the condition of the assert statement
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/build-support/cc-wrapper/default.nix:389:1:
          388| # Ensure bintools matches
          389| assert libc_bin == bintools.libc_bin;
             | ^
          390| assert libc_dev == bintools.libc_dev;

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

       … while evaluating derivation 'aarch64-bionic-prebuilt-ndk-release-r23'
         whose name attribute is located at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'installPhase' of derivation 'aarch64-bionic-prebuilt-ndk-release-r23'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/os-specific/linux/bionic-prebuilt/default.nix:100:3:
           99|
          100|   installPhase = ''
             |   ^
          101|     # copy the bionic headers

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

       … while evaluating derivation 'linux-headers-android-common-11-5.4'
         whose name attribute is located at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'nativeBuildInputs' of derivation 'linux-headers-android-common-11-5.4'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:593:13:
          592|             depsBuildBuild = elemAt (elemAt dependencies 0) 0;
          593|             nativeBuildInputs = elemAt (elemAt dependencies 0) 1;
             |             ^
          594|             depsBuildTarget = elemAt (elemAt dependencies 0) 2;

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

       … while evaluating derivation 'rsync-3.4.1'
         whose name attribute is located at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'buildInputs' of derivation 'rsync-3.4.1'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:596:13:
          595|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          596|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          597|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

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

       … while evaluating derivation 'fakeroot-1.37.1.2'
         whose name attribute is located at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'buildInputs' of derivation 'fakeroot-1.37.1.2'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:596:13:
          595|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          596|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          597|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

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

       … while evaluating derivation 'libcap-2.76'
         whose name attribute is located at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'buildInputs' of derivation 'libcap-2.76'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:596:13:
          595|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          596|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          597|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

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

       … while evaluating derivation 'linux-pam-1.7.1'
         whose name attribute is located at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'buildInputs' of derivation 'linux-pam-1.7.1'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:596:13:
          595|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          596|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          597|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       … while calling the 'elemAt' builtin
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:596:27:
          595|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          596|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |                           ^
          597|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       … while calling the 'map' builtin
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:506:14:
          505|             (map (drv: getDev drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHost" depsHostHost))
          506|             (map (drv: getDev drv.__spliced.hostTarget or drv) (checkDependencyList "buildInputs" buildInputs'))
             |              ^
          507|           ]

       … from call site
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:506:65:
          505|             (map (drv: getDev drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHost" depsHostHost))
          506|             (map (drv: getDev drv.__spliced.hostTarget or drv) (checkDependencyList "buildInputs" buildInputs'))
             |                                                                 ^
          507|           ]

       … while calling 'checkDependencyList''
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:451:26:
          450|       checkDependencyList' =
          451|         positions: name: deps:
             |                          ^
          452|         imap1 (

       … from call site
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:452:9:
          451|         positions: name: deps:
          452|         imap1 (
             |         ^
          453|           index: dep:

       … while calling 'imap1'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/lists.nix:345:14:
          344|   */
          345|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |              ^
          346|

       … while calling the 'genList' builtin
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/lists.nix:345:20:
          344|   */
          345|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                    ^
          346|

       … while evaluating the second argument passed to builtins.genList

       … while calling the 'length' builtin
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/lists.nix:345:60:
          344|   */
          345|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                                            ^
          346|

       … from call site
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/by-name/li/linux-pam/package.nix:87:6:
           86|   ]
           87|   ++ lib.optionals withLogind [
             |      ^
           88|     systemdLibs

       … while calling 'optionals'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/lists.nix:811:21:
          810|   */
          811|   optionals = cond: elems: if cond then elems else [ ];
             |                     ^
          812|

       … while evaluating a branch condition
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/lists.nix:811:28:
          810|   */
          811|   optionals = cond: elems: if cond then elems else [ ];
             |                            ^
          812|

       … from call site
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/by-name/li/linux-pam/package.nix:26:16:
           25|   nix-update-script,
           26|   withLogind ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
             |                ^
           27|   withAudit ?

       … while calling 'availableOn'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/meta.nix:303:15:
          302|   availableOn =
          303|     platform: pkg:
             |               ^
          304|     ((!pkg ? meta.platforms) || any (platformMatch platform) pkg.meta.platforms)

       … in the left operand of the AND (&&) operator
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/meta.nix:305:5:
          304|     ((!pkg ? meta.platforms) || any (platformMatch platform) pkg.meta.platforms)
          305|     && all (elem: !platformMatch platform elem) (pkg.meta.badPlatforms or [ ]);
             |     ^
          306|

       … in the left operand of the OR (||) operator
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/meta.nix:304:30:
          303|     platform: pkg:
          304|     ((!pkg ? meta.platforms) || any (platformMatch platform) pkg.meta.platforms)
             |                              ^
          305|     && all (elem: !platformMatch platform elem) (pkg.meta.badPlatforms or [ ]);

       … in the argument of the not operator
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/meta.nix:304:8:
          303|     platform: pkg:
          304|     ((!pkg ? meta.platforms) || any (platformMatch platform) pkg.meta.platforms)
             |        ^
          305|     && all (elem: !platformMatch platform elem) (pkg.meta.badPlatforms or [ ]);

       … in the right operand of the update (//) operator
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/top-level/splice.nix:79:13:
           78|             augmentedValue
           79|             // spliceReal {
             |             ^
           80|               pkgsBuildBuild = tryGetOutputs valueBuildBuild;

       … from call site
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/top-level/splice.nix:79:16:
           78|             augmentedValue
           79|             // spliceReal {
             |                ^
           80|               pkgsBuildBuild = tryGetOutputs valueBuildBuild;

       … while calling 'spliceReal'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/top-level/splice.nix:22:5:
           21|   spliceReal =
           22|     {
             |     ^
           23|       pkgsBuildBuild,

       … while calling the 'listToAttrs' builtin
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/top-level/splice.nix:103:5:
          102|     in
          103|     lib.listToAttrs (map merge (lib.attrNames mash));
             |     ^
          104|

       … while calling the 'map' builtin
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/top-level/splice.nix:103:22:
          102|     in
          103|     lib.listToAttrs (map merge (lib.attrNames mash));
             |                      ^
          104|

       … while calling the 'attrNames' builtin
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/top-level/splice.nix:103:33:
          102|     in
          103|     lib.listToAttrs (map merge (lib.attrNames mash));
             |                                 ^
          104|

       … in the right operand of the update (//) operator
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/top-level/splice.nix:34:9:
           33|         pkgsBuildBuild
           34|         // pkgsBuildTarget
             |         ^
           35|         // pkgsHostHost

       … in the right operand of the update (//) operator
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/top-level/splice.nix:35:9:
           34|         // pkgsBuildTarget
           35|         // pkgsHostHost
             |         ^
           36|         // pkgsTargetTarget

       … in the right operand of the update (//) operator
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/top-level/splice.nix:36:9:
           35|         // pkgsHostHost
           36|         // pkgsTargetTarget
             |         ^
           37|         # The same pkgs sets one probably intends

       … in the left operand of the update (//) operator
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/top-level/splice.nix:38:9:
           37|         # The same pkgs sets one probably intends
           38|         // pkgsBuildHost
             |         ^
           39|         // pkgsHostTarget;

       … from call site
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/top-level/splice.nix:85:34:
           84|               pkgsHostTarget = getOutputs valueHostTarget;
           85|               pkgsTargetTarget = tryGetOutputs valueTargetTarget;
             |                                  ^
           86|               # Just recur on plain attrsets

       … while calling 'tryGetOutputs'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/top-level/splice.nix:67:15:
           66|             tryGetOutputs =
           67|               value0:
             |               ^
           68|               let

       … from call site
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/top-level/splice.nix:71:15:
           70|               in
           71|               getOutputs (lib.optionalAttrs success value);
             |               ^
           72|             getOutputs =

       … while calling 'getOutputs'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/top-level/splice.nix:73:15:
           72|             getOutputs =
           73|               value: lib.genAttrs (value.outputs or (lib.optional (value ? out) "out")) (output: value.${output});
             |               ^
           74|           in

       … from call site
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/top-level/splice.nix:73:22:
           72|             getOutputs =
           73|               value: lib.genAttrs (value.outputs or (lib.optional (value ? out) "out")) (output: value.${output});
             |                      ^
           74|           in

       … while calling 'genAttrs'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/attrsets.nix:1349:21:
         1348|   */
         1349|   genAttrs = names: f: genAttrs' names (n: nameValuePair n (f n));
             |                     ^
         1350|

       … from call site
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/attrsets.nix:1349:24:
         1348|   */
         1349|   genAttrs = names: f: genAttrs' names (n: nameValuePair n (f n));
             |                        ^
         1350|

       … while calling 'genAttrs''
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/attrsets.nix:1386:19:
         1385|   */
         1386|   genAttrs' = xs: f: listToAttrs (map f xs);
             |                   ^
         1387|

       … while calling the 'listToAttrs' builtin
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/attrsets.nix:1386:22:
         1385|   */
         1386|   genAttrs' = xs: f: listToAttrs (map f xs);
             |                      ^
         1387|

       … while calling the 'map' builtin
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/attrsets.nix:1386:35:
         1385|   */
         1386|   genAttrs' = xs: f: listToAttrs (map f xs);
             |                                   ^
         1387|

       … from call site
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/top-level/splice.nix:71:27:
           70|               in
           71|               getOutputs (lib.optionalAttrs success value);
             |                           ^
           72|             getOutputs =

       … while calling 'optionalAttrs'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/attrsets.nix:1483:25:
         1482|   */
         1483|   optionalAttrs = cond: as: if cond then as else { };
             |                         ^
         1484|

       … while evaluating a branch condition
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/attrsets.nix:1483:29:
         1482|   */
         1483|   optionalAttrs = cond: as: if cond then as else { };
             |                             ^
         1484|

       … while calling the 'tryEval' builtin
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/top-level/splice.nix:69:26:
           68|               let
           69|                 inherit (builtins.tryEval value0) success value;
             |                          ^
           70|               in

       … while evaluating the attribute 'systemdLibs'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/top-level/all-packages.nix:10478:3:
        10477|   };
        10478|   systemdLibs = systemdMinimal.override {
             |   ^
        10479|     pname = "systemd-minimal-libs";

       … from call site
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/top-level/all-packages.nix:10422:13:
        10421|
        10422|   systemd = callPackage ../os-specific/linux/systemd {
             |             ^
        10423|     # break some cyclic dependencies

       (7 duplicate frames omitted)

       … while calling anonymous lambda
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/os-specific/linux/systemd/default.nix:1:1:
            1| {
             | ^
            2|   stdenv,

       … from call site
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/os-specific/linux/systemd/default.nix:206:1:
          205| in
          206| stdenv.mkDerivation (finalAttrs: {
             | ^
          207|   inherit pname;

       … while calling 'mkDerivation'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:66:18:
           65|   */
           66|   mkDerivation = fnOrAttrs: makeDerivationExtensible (toFunction fnOrAttrs);
             |                  ^
           67|

       … from call site
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:66:29:
           65|   */
           66|   mkDerivation = fnOrAttrs: makeDerivationExtensible (toFunction fnOrAttrs);
             |                             ^
           67|

       … while calling 'makeDerivationExtensible'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:77:5:
           76|   makeDerivationExtensible =
           77|     rattrs:
             |     ^
           78|     let

       … from call site
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:138:22:
          137|
          138|       finalPackage = mkDerivationSimple overrideAttrs args;
             |                      ^
          139|

       … while calling 'mkDerivationSimple'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:778:5:
          777|     # * [package attributes]: https://nixos.org/manual/nix/stable/glossary#package-attribute-set
          778|     {
             |     ^
          779|

       … from call site
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:877:5:
          876|
          877|     extendDerivation validity.handled (
             |     ^
          878|       {

       … while calling 'extendDerivation'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/customisation.nix:394:26:
          393|   extendDerivation =
          394|     condition: passthru: drv:
             |                          ^
          395|     let

       … in the left operand of the update (//) operator
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/customisation.nix:428:5:
          427|     commonAttrs
          428|     // {
             |     ^
          429|       drvPath =

       … in the left operand of the update (//) operator
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/customisation.nix:399:13:
          398|       commonAttrs =
          399|         drv // (listToAttrs outputsList) // { all = map (x: x.value) outputsList; } // passthru;
             |             ^
          400|

       … from call site
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:949:8:
          948|         passthru
          949|     ) (derivation (derivationArg // checkedEnv));
             |        ^
          950|

       … in the left operand of the update (//) operator
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:949:34:
          948|         passthru
          949|     ) (derivation (derivationArg // checkedEnv));
             |                                  ^
          950|

       … from call site
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:819:23:
          818|
          819|       derivationArg = makeDerivationArgument (
             |                       ^
          820|         removeAttrs attrs [

       … while calling 'makeDerivationArgument'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:309:5:
          308|     #   Explanation about derivations in general
          309|     {
             |     ^
          310|

       … while evaluating a branch condition
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:464:5:
          463|     in
          464|     if builtins.length erroneousHardeningFlags != 0 then
             |     ^
          465|       abort (

       … while calling the 'length' builtin
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:464:8:
          463|     in
          464|     if builtins.length erroneousHardeningFlags != 0 then
             |        ^
          465|       abort (

       … while calling the 'filter' builtin
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:445:33:
          444|       # hardeningDisable additionally supports "all".
          445|       erroneousHardeningFlags = subtractLists knownHardeningFlags (
             |                                 ^
          446|         hardeningEnable ++ remove "all" hardeningDisable

       … while calling the 'filter' builtin
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/stdenv/generic/make-derivation.nix:446:28:
          445|       erroneousHardeningFlags = subtractLists knownHardeningFlags (
          446|         hardeningEnable ++ remove "all" hardeningDisable
             |                            ^
          447|       );

       … from call site
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/os-specific/linux/systemd/default.nix:342:7:
          341|   ]
          342|   ++ (lib.optionals withLibBPF [
             |       ^
          343|     # breaks clang -target bpf; should be fixed to not use

       … while calling 'optionals'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/lists.nix:811:21:
          810|   */
          811|   optionals = cond: elems: if cond then elems else [ ];
             |                     ^
          812|

       … while evaluating a branch condition
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/lists.nix:811:28:
          810|   */
          811|   optionals = cond: elems: if cond then elems else [ ];
             |                            ^
          812|

       … in the left operand of the AND (&&) operator
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/os-specific/linux/systemd/default.nix:133:5:
          132|     # risking making it too easy to ignore the above comment about llvmPackages.
          133|     && lib.meta.availableOn stdenv.hostPlatform buildPackages.targetPackages.llvmPackages.compiler-rt,
             |     ^
          134|   withLibidn2 ? true,

       … in the left operand of the AND (&&) operator
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/os-specific/linux/systemd/default.nix:129:5:
          128|     # https://reviews.llvm.org/D43106#1019077
          129|     && (stdenv.hostPlatform.isRiscV32 -> stdenv.cc.isClang)
             |     ^
          130|     # buildPackages.targetPackages.llvmPackages is the same as llvmPackages,

       … in the left operand of the AND (&&) operator
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/os-specific/linux/systemd/default.nix:127:5:
          126|     # see https://github.com/NixOS/nixpkgs/pull/194149#issuecomment-1266642211
          127|     && !stdenv.hostPlatform.isMips64
             |     ^
          128|     # https://reviews.llvm.org/D43106#1019077

       … in the left operand of the AND (&&) operator
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/os-specific/linux/systemd/default.nix:120:5:
          119|     # assumes hard floats
          120|     && (
             |     ^
          121|       stdenv.hostPlatform.isAarch

       … from call site
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/os-specific/linux/systemd/default.nix:118:5:
          117|   withLibBPF ?
          118|     lib.versionAtLeast buildPackages.llvmPackages.clang.version "10.0"
             |     ^
          119|     # assumes hard floats

       … while calling 'versionAtLeast'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/strings.nix:1974:24:
         1973|   */
         1974|   versionAtLeast = v1: v2: !versionOlder v1 v2;
             |                        ^
         1975|

       … in the argument of the not operator
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/strings.nix:1974:29:
         1973|   */
         1974|   versionAtLeast = v1: v2: !versionOlder v1 v2;
             |                             ^
         1975|

       … from call site
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/strings.nix:1974:29:
         1973|   */
         1974|   versionAtLeast = v1: v2: !versionOlder v1 v2;
             |                             ^
         1975|

       … while calling 'versionOlder'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/strings.nix:1940:22:
         1939|   */
         1940|   versionOlder = v1: v2: compareVersions v2 v1 == 1;
             |                      ^
         1941|

       … while calling the 'compareVersions' builtin
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/lib/strings.nix:1940:26:
         1939|   */
         1940|   versionOlder = v1: v2: compareVersions v2 v1 == 1;
             |                          ^
         1941|

       … while evaluating the second argument passed to builtins.compareVersions

       … while evaluating the attribute 'llvmPackages.clang.version'
         at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/development/compilers/llvm/common/default.nix:199:7:
          198|       # pick clang appropriate for package set we are targeting
          199|       clang =
             |       ^
          200|         if stdenv.targetPlatform.libc == null then

       error: infinite recursion encountered
       at /nix/store/8fcriq9gyg98jbl70jjz549vjqhryvsy-source/pkgs/os-specific/linux/systemd/default.nix:118:24:
          117|   withLibBPF ?
          118|     lib.versionAtLeast buildPackages.llvmPackages.clang.version "10.0"
             |                        ^
          119|     # assumes hard floats
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.9, NixOS, 25.05 (Warbler), 25.05.810541.5ed4e25ab58f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/fkbbv22k6h5wsgdv4wq8afggb05rafsy-nixos-25.05/nixos`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/448874
