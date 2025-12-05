From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.strings: init escapePythonBytes
Date: Fri, 05 Dec 2025 14:45:16 +0000
Message-ID: <458502.rc2592939773@nixpkgs.nixlore.dev>
In-Reply-To: <458502.rc2516114072@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev> <458502.rc2516114072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2592939773
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/byte-to-hex-table/default.nix b/lib/byte-to-hex-table/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  byteList = builtins.genList (i: builtins.substring i 1 allBytes) (builtins.stringLength allBytes);
> +
> +  # Create attribute set mapping each byte to its hex representation.
> +  # We know the file contains bytes 0x01 through 0xFF in order.
> +  byteAttrs = builtins.genList (i: {
> +    name = builtins.elemAt byteList i;
> +    value = toHex (i + 1);
> +  }) 255;

OK, so I tried applying this suggestion, but it seemed to cause errors. You can test out a version of this pull request where I applied this suggestion by building this Nix expression:
```nix
# This file is dedicated to the public domain using 🅭🄍1.0:
# <https://creativecommons.org/publicdomain/zero/1.0>.
let
  nixpkgsDirectory = builtins.fetchTarball {
    url = "https://codeberg.org/JasonYundt/nixpkgs-backup/archive/add-lib.strings.escapePythonBytes-switch-to-genAttrs.tar.gz";
    sha256 = "1a3lnzg217kxmwc1cdmz7q7qn5x2qvzmhbvlb7h2my7b6pncxrhy";
  };
  test = import "${nixpkgsDirectory}/lib/tests/python";
in
test
```
Here’s what happens when I try to build that Nix expression:
```console
$ nix-build --show-trace test-add-lib.strings.escapePythonBytes-switch-to-genAttrs.nix
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'test-escapePythonBytes'
         whose name attribute is located at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'nativeBuildInputs' of derivation 'test-escapePythonBytes'
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/pkgs/stdenv/generic/make-derivation.nix:593:13:
          592|             depsBuildBuild = elemAt (elemAt dependencies 0) 0;
          593|             nativeBuildInputs = elemAt (elemAt dependencies 0) 1;
             |             ^
          594|             depsBuildTarget = elemAt (elemAt dependencies 0) 2;

       … while calling anonymous lambda
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/pkgs/stdenv/generic/make-derivation.nix:497:19:
          496|             ))
          497|             (map (drv: getDev drv.__spliced.buildHost or drv) (
             |                   ^
          498|               checkDependencyList "nativeBuildInputs" nativeBuildInputs'

       … from call site
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/pkgs/stdenv/generic/make-derivation.nix:497:24:
          496|             ))
          497|             (map (drv: getDev drv.__spliced.buildHost or drv) (
             |                        ^
          498|               checkDependencyList "nativeBuildInputs" nativeBuildInputs'

       … while calling 'getOutput'
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/attrsets.nix:1907:13:
         1906|   getOutput =
         1907|     output: pkg:
             |             ^
         1908|     if !pkg ? outputSpecified || !pkg.outputSpecified then pkg.${output} or pkg.out or pkg else pkg;

       … while evaluating a branch condition
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/attrsets.nix:1908:5:
         1907|     output: pkg:
         1908|     if !pkg ? outputSpecified || !pkg.outputSpecified then pkg.${output} or pkg.out or pkg else pkg;
             |     ^
         1909|

       … in the left operand of the OR (||) operator
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/attrsets.nix:1908:31:
         1907|     output: pkg:
         1908|     if !pkg ? outputSpecified || !pkg.outputSpecified then pkg.${output} or pkg.out or pkg else pkg;
             |                               ^
         1909|

       … in the argument of the not operator
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/attrsets.nix:1908:9:
         1907|     output: pkg:
         1908|     if !pkg ? outputSpecified || !pkg.outputSpecified then pkg.${output} or pkg.out or pkg else pkg;
             |         ^
         1909|

       … from call site
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/pkgs/stdenv/generic/make-derivation.nix:497:31:
          496|             ))
          497|             (map (drv: getDev drv.__spliced.buildHost or drv) (
             |                               ^
          498|               checkDependencyList "nativeBuildInputs" nativeBuildInputs'

       … while calling anonymous lambda
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/lists.nix:345:29:
          344|   */
          345|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                             ^
          346|

       … from call site
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/lists.nix:345:32:
          344|   */
          345|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                ^
          346|

       … while calling anonymous lambda
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/pkgs/stdenv/generic/make-derivation.nix:453:18:
          452|         imap1 (
          453|           index: dep:
             |                  ^
          454|           if dep == null || isDerivation dep || builtins.isString dep || builtins.isPath dep then

       … while evaluating a branch condition
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/pkgs/stdenv/generic/make-derivation.nix:454:11:
          453|           index: dep:
          454|           if dep == null || isDerivation dep || builtins.isString dep || builtins.isPath dep then
             |           ^
          455|             dep

       … in the left operand of the OR (||) operator
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/pkgs/stdenv/generic/make-derivation.nix:454:71:
          453|           index: dep:
          454|           if dep == null || isDerivation dep || builtins.isString dep || builtins.isPath dep then
             |                                                                       ^
          455|             dep

       … in the left operand of the OR (||) operator
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/pkgs/stdenv/generic/make-derivation.nix:454:46:
          453|           index: dep:
          454|           if dep == null || isDerivation dep || builtins.isString dep || builtins.isPath dep then
             |                                              ^
          455|             dep

       … in the left operand of the OR (||) operator
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/pkgs/stdenv/generic/make-derivation.nix:454:26:
          453|           index: dep:
          454|           if dep == null || isDerivation dep || builtins.isString dep || builtins.isPath dep then
             |                          ^
          455|             dep

       … while calling the 'elemAt' builtin
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/lists.nix:345:43:
          344|   */
          345|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                           ^
          346|

       … from call site
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/tests/python/default.nix:25:22:
           24|
           25|   pythonTestScript = pkgs.writers.writePython3Bin "reproduce-test-data-using-escapePythonBytes" { } ''
             |                      ^
           26|     import pathlib

       … while calling 'makeScriptWriter'
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/pkgs/build-support/writers/scripts.nix:97:17:
           96|     }:
           97|     nameOrPath: content:
             |                 ^
           98|     assert

       … in the condition of the assert statement
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/pkgs/build-support/writers/scripts.nix:101:5:
          100|       || (builtins.match "([0-9A-Za-z._])[0-9A-Za-z._-]*" nameOrPath != null);
          101|     assert (types.path.check content) || (types.str.check content);
             |     ^
          102|     let

       … in the left operand of the OR (||) operator
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/pkgs/build-support/writers/scripts.nix:101:39:
          100|       || (builtins.match "([0-9A-Za-z._])[0-9A-Za-z._-]*" nameOrPath != null);
          101|     assert (types.path.check content) || (types.str.check content);
             |                                       ^
          102|     let

       … from call site
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/pkgs/build-support/writers/scripts.nix:101:13:
          100|       || (builtins.match "([0-9A-Za-z._])[0-9A-Za-z._-]*" nameOrPath != null);
          101|     assert (types.path.check content) || (types.str.check content);
             |             ^
          102|     let

       … while calling 'check'
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/types.nix:692:15:
          691|             check =
          692|               x:
             |               ^
          693|               let

       … in the left operand of the AND (&&) operator
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/types.nix:709:15:
          708|               && (inStore == null || inStore == isInStore)
          709|               && (absolute == null || absolute == isAbsolute);
             |               ^
          710|           };

       … in the left operand of the AND (&&) operator
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/types.nix:708:15:
          707|               isExpectedType
          708|               && (inStore == null || inStore == isInStore)
             |               ^
          709|               && (absolute == null || absolute == isAbsolute);

       … from call site
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/types.nix:704:54:
          703|                 isExpectedType = (
          704|                   if inStore == null || inStore then isStringLike x else isString x # Do not allow a true path, which could be copied to the store later on.
             |                                                      ^
          705|                 );

       … while calling 'isStringLike'
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/strings.nix:2691:18:
         2690|   */
         2691|   isStringLike = x: isString x || isPath x || x ? outPath || x ? __toString;
             |                  ^
         2692|

       … in the left operand of the OR (||) operator
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/strings.nix:2691:59:
         2690|   */
         2691|   isStringLike = x: isString x || isPath x || x ? outPath || x ? __toString;
             |                                                           ^
         2692|

       … in the left operand of the OR (||) operator
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/strings.nix:2691:44:
         2690|   */
         2691|   isStringLike = x: isString x || isPath x || x ? outPath || x ? __toString;
             |                                            ^
         2692|

       … in the left operand of the OR (||) operator
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/strings.nix:2691:32:
         2690|   */
         2691|   isStringLike = x: isString x || isPath x || x ? outPath || x ? __toString;
             |                                ^
         2692|

       … while calling the 'isString' builtin
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/strings.nix:2691:21:
         2690|   */
         2691|   isStringLike = x: isString x || isPath x || x ? outPath || x ? __toString;
             |                     ^
         2692|

       … from call site
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/tests/python/default.nix:29:11:
           28|     pathlib.Path("all-bytes-except-null-reproduction.bin").write_bytes(
           29|         ${lib.strings.escapePythonBytes allBytesExceptNullData}  # noqa: E501
             |           ^
           30|     )

       … while calling 'escapePythonBytes'
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/strings.nix:1527:5:
         1526|   escapePythonBytes =
         1527|     s:
             |     ^
         1528|     let

       … from call site
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/strings.nix:1535:5:
         1534|     in
         1535|     lib.strings.addContextFrom s returnValueWithoutContext;
             |     ^
         1536|

       … while calling 'addContextFrom'
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/strings.nix:1739:25:
         1738|   */
         1739|   addContextFrom = src: target: substring 0 0 src + target;
             |                         ^
         1740|

       … from call site
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/strings.nix:1533:40:
         1532|       argumentWithoutContext = builtins.unsafeDiscardStringContext s;
         1533|       returnValueWithoutContext = "b'${stringAsChars byteToEscapedHex argumentWithoutContext}'";
             |                                        ^
         1534|     in

       … while calling 'stringAsChars'
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/strings.nix:973:5:
          972|     # Input string
          973|     s:
             |     ^
          974|     concatStrings (map f (stringToCharacters s));

       … while calling the 'concatStringsSep' builtin
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/strings.nix:974:5:
          973|     s:
          974|     concatStrings (map f (stringToCharacters s));
             |     ^
          975|

       … while calling 'byteToEscapedHex'
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/strings.nix:1530:26:
         1529|       byteToHexTable = import ./byte-to-hex-table lib;
         1530|       byteToEscapedHex = byte: "\\x${builtins.getAttr byte byteToHexTable}";
             |                          ^
         1531|

       … while calling the 'getAttr' builtin
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/strings.nix:1530:38:
         1529|       byteToHexTable = import ./byte-to-hex-table lib;
         1530|       byteToEscapedHex = byte: "\\x${builtins.getAttr byte byteToHexTable}";
             |                                      ^
         1531|

       … from call site
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/attrsets.nix:1344:61:
         1343|   */
         1344|   genAttrs = names: f: genAttrs' names (n: nameValuePair n (f n));
             |                                                             ^
         1345|

       … while calling anonymous lambda
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/trivial.nix:1180:5:
         1179|     in
         1180|     i: lib.concatMapStrings toHexDigit (toBaseDigits 16 i);
             |     ^
         1181|

       … from call site
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/trivial.nix:1180:8:
         1179|     in
         1180|     i: lib.concatMapStrings toHexDigit (toBaseDigits 16 i);
             |        ^
         1181|

       … while calling 'concatMapStrings'
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/strings.nix:124:25:
          123|   */
          124|   concatMapStrings = f: list: concatStrings (map f list);
             |                         ^
          125|

       … while calling the 'concatStringsSep' builtin
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/strings.nix:124:31:
          123|   */
          124|   concatMapStrings = f: list: concatStrings (map f list);
             |                               ^
          125|

       … while calling the 'map' builtin
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/strings.nix:124:46:
          123|   */
          124|   concatMapStrings = f: list: concatStrings (map f list);
             |                                              ^
          125|

       … from call site
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/trivial.nix:1180:41:
         1179|     in
         1180|     i: lib.concatMapStrings toHexDigit (toBaseDigits 16 i);
             |                                         ^
         1181|

       … while calling 'toBaseDigits'
         at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/trivial.nix:1203:11:
         1202|   toBaseDigits =
         1203|     base: i:
             |           ^
         1204|     let

       error: assertion '(isInt i)' failed
       at /nix/store/7rvq03y09775cz9xa7h924db5r0j32bq-source/lib/trivial.nix:1217:5:
         1216|     assert (isInt base);
         1217|     assert (isInt i);
             |     ^
         1218|     assert (base >= 2);
$
```
What should I do here?
