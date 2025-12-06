From: "mbabtist" <mbabtist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: androidenv: composeAndroidPackages fails to build when platformVersions set to latest
Date: Sat, 06 Dec 2025 20:42:35 +0000
Message-ID: <468525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468525
X-GitHub-Login: mbabtist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When calling composeAndroidPackages with the platformVersion set to "latest", it seems to resolve to "36.1", which then fails to build.

### Steps to reproduce
```nix
  androidComposition = pkgs.androidenv.composeAndroidPackages {
    platformVersions = [
      "latest"
    ];
  };
```
### Expected behaviour

A successful build with the latest version of the android platform

### Screenshots

_No response_

### Relevant log output
```console
… while evaluating derivation 'androidsdk'
         whose name attribute is located at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'installPhase' of derivation 'androidsdk'
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/deploy-androidpackages.nix:119:5:
          118|
          119|     installPhase = ''
             |     ^
          120|       runHook preInstall

       … while calling the 'concatStringsSep' builtin
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/deploy-androidpackages.nix:122:7:
          121|     ''
          122|     + lib.concatStrings (
             |       ^
          123|       lib.imap0 (i: package: ''

       … while calling anonymous lambda
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/lists.nix:315:29:
          314|   */
          315|   imap0 = f: list: genList (n: f n (elemAt list n)) (length list);
             |                             ^
          316|

       … from call site
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/lists.nix:315:32:
          314|   */
          315|   imap0 = f: list: genList (n: f n (elemAt list n)) (length list);
             |                                ^
          316|

       … while calling anonymous lambda
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/deploy-androidpackages.nix:123:21:
          122|     + lib.concatStrings (
          123|       lib.imap0 (i: package: ''
             |                     ^
          124|         cd $buildDir/extractedzip-${toString i}

       … while evaluating the attribute 'cmdline-tools'
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/compose-android-packages.nix:428:11:
          427|         patchesInstructions = {
          428|           "${package.name}" = patchInstructions;
             |           ^
          429|         };

       … from call site
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/compose-android-packages.nix:668:13:
          667|           }}
          668|           ${linkPlugin {
             |             ^
          669|             name = "tools";

       … while calling 'linkPlugin'
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/compose-android-packages.nix:358:5:
          357|   linkPlugin =
          358|     {
             |     ^
          359|       name,

       … from call site
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/compose-android-packages.nix:363:5:
          362|     }:
          363|     lib.optionalString (shouldLink check [ plugin ]) ''
             |     ^
          364|       ln -s ${plugin}/libexec/android-sdk/${name} ${name}

       … while calling 'optionalString'
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/strings.nix:766:26:
          765|   */
          766|   optionalString = cond: string: if cond then string else "";
             |                          ^
          767|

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

       … while evaluating derivation 'androidsdk-tools'
         whose name attribute is located at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'installPhase' of derivation 'androidsdk-tools'
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/deploy-androidpackages.nix:119:5:
          118|
          119|     installPhase = ''
             |     ^
          120|       runHook preInstall

       … while calling the 'concatStringsSep' builtin
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/deploy-androidpackages.nix:122:7:
          121|     ''
          122|     + lib.concatStrings (
             |       ^
          123|       lib.imap0 (i: package: ''

       … while calling anonymous lambda
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/lists.nix:315:29:
          314|   */
          315|   imap0 = f: list: genList (n: f n (elemAt list n)) (length list);
             |                             ^
          316|

       … from call site
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/lists.nix:315:32:
          314|   */
          315|   imap0 = f: list: genList (n: f n (elemAt list n)) (length list);
             |                                ^
          316|

       … while calling anonymous lambda
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/deploy-androidpackages.nix:123:21:
          122|     + lib.concatStrings (
          123|       lib.imap0 (i: package: ''
             |                     ^
          124|         cd $buildDir/extractedzip-${toString i}

       … while evaluating the attribute 'tools'
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/compose-android-packages.nix:428:11:
          427|         patchesInstructions = {
          428|           "${package.name}" = patchInstructions;
             |           ^
          429|         };

       … from call site
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/compose-android-packages.nix:463:9:
          462|       }}
          463|       ${linkPlugin {
             |         ^
          464|         name = "emulator";

       … while calling 'linkPlugin'
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/compose-android-packages.nix:358:5:
          357|   linkPlugin =
          358|     {
             |     ^
          359|       name,

       … from call site
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/compose-android-packages.nix:363:5:
          362|     }:
          363|     lib.optionalString (shouldLink check [ plugin ]) ''
             |     ^
          364|       ln -s ${plugin}/libexec/android-sdk/${name} ${name}

       … while calling 'optionalString'
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/strings.nix:766:26:
          765|   */
          766|   optionalString = cond: string: if cond then string else "";
             |                          ^
          767|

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

       … while evaluating derivation 'android-sdk-emulator-36.3.9'
         whose name attribute is located at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'installPhase' of derivation 'android-sdk-emulator-36.3.9'
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/deploy-androidpackages.nix:119:5:
          118|
          119|     installPhase = ''
             |     ^
          120|       runHook preInstall

       … while calling the 'concatStringsSep' builtin
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/deploy-androidpackages.nix:122:7:
          121|     ''
          122|     + lib.concatStrings (
             |       ^
          123|       lib.imap0 (i: package: ''

       … while calling anonymous lambda
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/lists.nix:315:29:
          314|   */
          315|   imap0 = f: list: genList (n: f n (elemAt list n)) (length list);
             |                             ^
          316|

       … from call site
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/lists.nix:315:32:
          314|   */
          315|   imap0 = f: list: genList (n: f n (elemAt list n)) (length list);
             |                                ^
          316|

       … while calling anonymous lambda
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/deploy-androidpackages.nix:123:21:
          122|     + lib.concatStrings (
          123|       lib.imap0 (i: package: ''
             |                     ^
          124|         cd $buildDir/extractedzip-${toString i}

       … while evaluating the attribute 'emulator'
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/compose-android-packages.nix:428:11:
          427|         patchesInstructions = {
          428|           "${package.name}" = patchInstructions;
             |           ^
          429|         };

       … from call site
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/compose-android-packages.nix:504:9:
          503|     postInstall = ''
          504|       ${linkSystemImages {
             |         ^
          505|         images = system-images;

       … while calling 'linkSystemImages'
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/compose-android-packages.nix:368:5:
          367|   linkSystemImages =
          368|     { images, check }:
             |     ^
          369|     lib.optionalString (shouldLink check images) ''

       … from call site
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/compose-android-packages.nix:369:5:
          368|     { images, check }:
          369|     lib.optionalString (shouldLink check images) ''
             |     ^
          370|       mkdir -p system-images

       … while calling 'optionalString'
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/strings.nix:766:26:
          765|   */
          766|   optionalString = cond: string: if cond then string else "";
             |                          ^
          767|

       … while evaluating a branch condition
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/strings.nix:766:34:
          765|   */
          766|   optionalString = cond: string: if cond then string else "";
             |                                  ^
          767|

       … from call site
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/compose-android-packages.nix:369:25:
          368|     { images, check }:
          369|     lib.optionalString (shouldLink check images) ''
             |                         ^
          370|       mkdir -p system-images

       … while calling 'shouldLink'
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/compose-android-packages.nix:301:12:
          300|   shouldLink =
          301|     check: packages:
             |            ^
          302|     assert builtins.isList packages;

       … in the condition of the assert statement
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/compose-android-packages.nix:302:5:
          301|     check: packages:
          302|     assert builtins.isList packages;
             |     ^
          303|     if check == true then

       … while calling the 'isList' builtin
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/compose-android-packages.nix:302:12:
          301|     check: packages:
          302|     assert builtins.isList packages;
             |            ^
          303|     if check == true then

       … from call site
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/compose-android-packages.nix:527:19:
          526|
          527|   system-images = lib.flatten (
             |                   ^
          528|     map (

       … while calling 'flatten'
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/lists.nix:439:13:
          438|   */
          439|   flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
             |             ^
          440|

       … while calling the 'concatMap' builtin
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/lists.nix:439:33:
          438|   */
          439|   flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
             |                                 ^
          440|

       … while calling anonymous lambda
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/lists.nix:439:44:
          438|   */
          439|   flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
             |                                            ^
          440|

       … from call site
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/lists.nix:439:47:
          438|   */
          439|   flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
             |                                               ^
          440|

       … while calling 'flatten'
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/lists.nix:439:13:
          438|   */
          439|   flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
             |             ^
          440|

       … while calling the 'concatMap' builtin
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/lists.nix:439:33:
          438|   */
          439|   flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
             |                                 ^
          440|

       … while calling anonymous lambda
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/lists.nix:439:44:
          438|   */
          439|   flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
             |                                            ^
          440|

       … from call site
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/lists.nix:439:47:
          438|   */
          439|   flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
             |                                               ^
          440|

       … while calling 'flatten'
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/lists.nix:439:13:
          438|   */
          439|   flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
             |             ^
          440|

       … while evaluating a branch condition
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/lists.nix:439:16:
          438|   */
          439|   flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
             |                ^
          440|

       … while calling the 'isList' builtin
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/lists.nix:439:19:
          438|   */
          439|   flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
             |                   ^
          440|

       … while calling anonymous lambda
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/compose-android-packages.nix:531:9:
          530|       map (
          531|         type:
             |         ^
          532|         # Deploy all system images with the same  systemImageType in one derivation to avoid the `null` problem below

       … from call site
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/compose-android-packages.nix:561:9:
          560|         in
          561|         lib.optionals (availablePackages != [ ]) (deployAndroidPackages {
             |         ^
          562|           packages = availablePackages;

       … while calling 'optionals'
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/lists.nix:813:21:
          812|   */
          813|   optionals = cond: elems: if cond then elems else [ ];
             |                     ^
          814|

       … while evaluating a branch condition
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/lists.nix:813:28:
          812|   */
          813|   optionals = cond: elems: if cond then elems else [ ];
             |                            ^
          814|

       … while calling the 'map' builtin
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/compose-android-packages.nix:542:13:
          541|           availablePackages =
          542|             map (abiVersion: allArchives.system-images.${toString apiVersion}.${type}.${abiVersion})
             |             ^
          543|               (

       … while calling the 'filter' builtin
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/compose-android-packages.nix:544:17:
          543|               (
          544|                 builtins.filter (
             |                 ^
          545|                   abiVersion: lib.hasAttrByPath [ (toString apiVersion) type abiVersion ] allArchives.system-images

       … while calling anonymous lambda
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/compose-android-packages.nix:545:19:
          544|                 builtins.filter (
          545|                   abiVersion: lib.hasAttrByPath [ (toString apiVersion) type abiVersion ] allArchives.system-images
             |                   ^
          546|                 ) abiVersions

       … from call site
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/compose-android-packages.nix:545:31:
          544|                 builtins.filter (
          545|                   abiVersion: lib.hasAttrByPath [ (toString apiVersion) type abiVersion ] allArchives.system-images
             |                               ^
          546|                 ) abiVersions

       … while calling 'hasAttrByPath'
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/attrsets.nix:157:15:
          156|   hasAttrByPath =
          157|     attrPath: e:
             |               ^
          158|     let

       … from call site
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/attrsets.nix:172:5:
          171|     in
          172|     hasAttrByPath' 0 e;
             |     ^
          173|

       … while calling 'hasAttrByPath''
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/attrsets.nix:161:12:
          160|       hasAttrByPath' =
          161|         n: s:
             |            ^
          162|         (

       … in the right operand of the OR (||) operator
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/attrsets.nix:164:11:
          163|           n == lenAttrPath
          164|           || (
             |           ^
          165|             let

       … while evaluating a branch condition
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/attrsets.nix:168:13:
          167|             in
          168|             if s ? ${attr} then hasAttrByPath' (n + 1) s.${attr} else false
             |             ^
          169|           )

       … while calling the 'elemAt' builtin
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/attrsets.nix:166:22:
          165|             let
          166|               attr = elemAt attrPath n;
             |                      ^
          167|             in

       … while calling the 'toString' builtin
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/compose-android-packages.nix:545:52:
          544|                 builtins.filter (
          545|                   abiVersion: lib.hasAttrByPath [ (toString apiVersion) type abiVersion ] allArchives.system-images
             |                                                    ^
          546|                 ) abiVersions

       … while calling 'coerceInt'
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/compose-android-packages.nix:15:15:
           14|   # Coerces a string to an int.
           15|   coerceInt = val: if lib.isInt val then val else lib.toIntBase10 val;
             |               ^
           16|

       … from call site
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/pkgs/development/mobile/androidenv/compose-android-packages.nix:15:51:
           14|   # Coerces a string to an int.
           15|   coerceInt = val: if lib.isInt val then val else lib.toIntBase10 val;
             |                                                   ^
           16|

       … while calling anonymous lambda
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/strings.nix:2789:5:
         2788|     in
         2789|     str:
             |     ^
         2790|     let

       … while calling the 'throw' builtin
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/strings.nix:2807:7:
         2806|     if strippedInput == null then
         2807|       throw generalError
             |       ^
         2808|     # In the special case zero-padded zero (00000), return early.

       error: toIntBase10: Could not convert "36.1" to int.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.49, NixOS, 26.05 (Yarara), 26.05.20251205.f61125a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source`

### Notify maintainers

@RossComputerGuy @numinit @johnrtitor @adrian-gierakowski @hadilq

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
GitHub: https://github.com/NixOS/nixpkgs/issues/468525
