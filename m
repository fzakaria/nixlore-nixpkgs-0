From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.strings: init escapePythonBytes
Date: Fri, 05 Dec 2025 14:46:33 +0000
Message-ID: <458502.rc2592943763@nixpkgs.nixlore.dev>
In-Reply-To: <458502.rc2516127852@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev> <458502.rc2516127852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2592943763
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/python/default.nix b/lib/tests/python/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +{
> +  pkgs ? import ../../.. { },
> +  lib ? pkgs.lib,
> +}:
> +let
> +  allBytesExceptNullPath = ../../byte-to-hex-table/all-bytes-except-null.bin;
> +  allBytesExceptNullData = lib.strings.readFile allBytesExceptNullPath;
> +  emptyFilePath = ./empty-file.bin;

Replacing `empty-file.bin` with `pkgs.emptyFile` is a good idea. I didn’t know about `pkgs.emptyFile` until you had mentioned it. If I had known about it earlier, then I probably would have tried using it to begin with.

I tried replacing `empty-file.bin` with `pkgs.emptyFile`, but I ran into a problem. You can test out a version of this pull request where I replaced `empty-file.bin` with `pkgs.emptyFile` by building this Nix expression:
```nix
# This file is dedicated to the public domain using 🅭🄍1.0:
# <https://creativecommons.org/publicdomain/zero/1.0>.
let
  nixpkgsDirectory = builtins.fetchTarball {
    url = "https://codeberg.org/JasonYundt/nixpkgs-backup/archive/add-lib.strings.escapePythonBytes-remove-empty-file.bin.tar.gz";
    sha256 = "0wvg794f8212svan40pbqd9gjqwrdnzcvczqzd8d3q6n7n0rlkjr";
  };
  test = import "${nixpkgsDirectory}/lib/tests/python";
in
test
```
Here’s what happens when I try to build that Nix expression:
```console
$ nix-build --show-trace --no-allow-import-from-derivation test-add-lib.strings.escapePythonBytes-remove-empty-file.bin.nix
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'test-escapePythonBytes'
         whose name attribute is located at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'nativeBuildInputs' of derivation 'test-escapePythonBytes'
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/pkgs/stdenv/generic/make-derivation.nix:593:13:
          592|             depsBuildBuild = elemAt (elemAt dependencies 0) 0;
          593|             nativeBuildInputs = elemAt (elemAt dependencies 0) 1;
             |             ^
          594|             depsBuildTarget = elemAt (elemAt dependencies 0) 2;

       … while calling anonymous lambda
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/pkgs/stdenv/generic/make-derivation.nix:497:19:
          496|             ))
          497|             (map (drv: getDev drv.__spliced.buildHost or drv) (
             |                   ^
          498|               checkDependencyList "nativeBuildInputs" nativeBuildInputs'

       … from call site
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/pkgs/stdenv/generic/make-derivation.nix:497:24:
          496|             ))
          497|             (map (drv: getDev drv.__spliced.buildHost or drv) (
             |                        ^
          498|               checkDependencyList "nativeBuildInputs" nativeBuildInputs'

       … while calling 'getOutput'
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/lib/attrsets.nix:1907:13:
         1906|   getOutput =
         1907|     output: pkg:
             |             ^
         1908|     if !pkg ? outputSpecified || !pkg.outputSpecified then pkg.${output} or pkg.out or pkg else pkg;

       … while evaluating a branch condition
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/lib/attrsets.nix:1908:5:
         1907|     output: pkg:
         1908|     if !pkg ? outputSpecified || !pkg.outputSpecified then pkg.${output} or pkg.out or pkg else pkg;
             |     ^
         1909|

       … in the left operand of the OR (||) operator
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/lib/attrsets.nix:1908:31:
         1907|     output: pkg:
         1908|     if !pkg ? outputSpecified || !pkg.outputSpecified then pkg.${output} or pkg.out or pkg else pkg;
             |                               ^
         1909|

       … in the argument of the not operator
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/lib/attrsets.nix:1908:9:
         1907|     output: pkg:
         1908|     if !pkg ? outputSpecified || !pkg.outputSpecified then pkg.${output} or pkg.out or pkg else pkg;
             |         ^
         1909|

       … from call site
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/pkgs/stdenv/generic/make-derivation.nix:497:31:
          496|             ))
          497|             (map (drv: getDev drv.__spliced.buildHost or drv) (
             |                               ^
          498|               checkDependencyList "nativeBuildInputs" nativeBuildInputs'

       … while calling anonymous lambda
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/lib/lists.nix:345:29:
          344|   */
          345|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                             ^
          346|

       … from call site
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/lib/lists.nix:345:32:
          344|   */
          345|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                ^
          346|

       … while calling anonymous lambda
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/pkgs/stdenv/generic/make-derivation.nix:453:18:
          452|         imap1 (
          453|           index: dep:
             |                  ^
          454|           if dep == null || isDerivation dep || builtins.isString dep || builtins.isPath dep then

       … while evaluating a branch condition
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/pkgs/stdenv/generic/make-derivation.nix:454:11:
          453|           index: dep:
          454|           if dep == null || isDerivation dep || builtins.isString dep || builtins.isPath dep then
             |           ^
          455|             dep

       … in the left operand of the OR (||) operator
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/pkgs/stdenv/generic/make-derivation.nix:454:71:
          453|           index: dep:
          454|           if dep == null || isDerivation dep || builtins.isString dep || builtins.isPath dep then
             |                                                                       ^
          455|             dep

       … in the left operand of the OR (||) operator
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/pkgs/stdenv/generic/make-derivation.nix:454:46:
          453|           index: dep:
          454|           if dep == null || isDerivation dep || builtins.isString dep || builtins.isPath dep then
             |                                              ^
          455|             dep

       … in the left operand of the OR (||) operator
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/pkgs/stdenv/generic/make-derivation.nix:454:26:
          453|           index: dep:
          454|           if dep == null || isDerivation dep || builtins.isString dep || builtins.isPath dep then
             |                          ^
          455|             dep

       … while calling the 'elemAt' builtin
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/lib/lists.nix:345:43:
          344|   */
          345|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                           ^
          346|

       … from call site
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/lib/tests/python/default.nix:25:22:
           24|
           25|   pythonTestScript = pkgs.writers.writePython3Bin "reproduce-test-data-using-escapePythonBytes" { } ''
             |                      ^
           26|     import pathlib

       … while calling 'makeScriptWriter'
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/pkgs/build-support/writers/scripts.nix:97:17:
           96|     }:
           97|     nameOrPath: content:
             |                 ^
           98|     assert

       … in the condition of the assert statement
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/pkgs/build-support/writers/scripts.nix:101:5:
          100|       || (builtins.match "([0-9A-Za-z._])[0-9A-Za-z._-]*" nameOrPath != null);
          101|     assert (types.path.check content) || (types.str.check content);
             |     ^
          102|     let

       … in the left operand of the OR (||) operator
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/pkgs/build-support/writers/scripts.nix:101:39:
          100|       || (builtins.match "([0-9A-Za-z._])[0-9A-Za-z._-]*" nameOrPath != null);
          101|     assert (types.path.check content) || (types.str.check content);
             |                                       ^
          102|     let

       … from call site
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/pkgs/build-support/writers/scripts.nix:101:13:
          100|       || (builtins.match "([0-9A-Za-z._])[0-9A-Za-z._-]*" nameOrPath != null);
          101|     assert (types.path.check content) || (types.str.check content);
             |             ^
          102|     let

       … while calling 'check'
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/lib/types.nix:692:15:
          691|             check =
          692|               x:
             |               ^
          693|               let

       … in the left operand of the AND (&&) operator
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/lib/types.nix:709:15:
          708|               && (inStore == null || inStore == isInStore)
          709|               && (absolute == null || absolute == isAbsolute);
             |               ^
          710|           };

       … in the left operand of the AND (&&) operator
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/lib/types.nix:708:15:
          707|               isExpectedType
          708|               && (inStore == null || inStore == isInStore)
             |               ^
          709|               && (absolute == null || absolute == isAbsolute);

       … from call site
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/lib/types.nix:704:54:
          703|                 isExpectedType = (
          704|                   if inStore == null || inStore then isStringLike x else isString x # Do not allow a true path, which could be copied to the store later on.
             |                                                      ^
          705|                 );

       … while calling 'isStringLike'
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/lib/strings.nix:2691:18:
         2690|   */
         2691|   isStringLike = x: isString x || isPath x || x ? outPath || x ? __toString;
             |                  ^
         2692|

       … in the left operand of the OR (||) operator
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/lib/strings.nix:2691:59:
         2690|   */
         2691|   isStringLike = x: isString x || isPath x || x ? outPath || x ? __toString;
             |                                                           ^
         2692|

       … in the left operand of the OR (||) operator
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/lib/strings.nix:2691:44:
         2690|   */
         2691|   isStringLike = x: isString x || isPath x || x ? outPath || x ? __toString;
             |                                            ^
         2692|

       … in the left operand of the OR (||) operator
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/lib/strings.nix:2691:32:
         2690|   */
         2691|   isStringLike = x: isString x || isPath x || x ? outPath || x ? __toString;
             |                                ^
         2692|

       … while calling the 'isString' builtin
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/lib/strings.nix:2691:21:
         2690|   */
         2691|   isStringLike = x: isString x || isPath x || x ? outPath || x ? __toString;
             |                     ^
         2692|

       … from call site
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/lib/tests/python/default.nix:32:11:
           31|     pathlib.Path("empty-file-reproduction.bin").write_bytes(
           32|         ${lib.strings.escapePythonBytes emptyFileData}
             |           ^
           33|     )

       … while calling 'escapePythonBytes'
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/lib/strings.nix:1527:5:
         1526|   escapePythonBytes =
         1527|     s:
             |     ^
         1528|     let

       … from call site
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/lib/strings.nix:1535:5:
         1534|     in
         1535|     lib.strings.addContextFrom s returnValueWithoutContext;
             |     ^
         1536|

       … while calling 'addContextFrom'
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/lib/strings.nix:1739:25:
         1738|   */
         1739|   addContextFrom = src: target: substring 0 0 src + target;
             |                         ^
         1740|

       … while calling the 'substring' builtin
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/lib/strings.nix:1739:33:
         1738|   */
         1739|   addContextFrom = src: target: substring 0 0 src + target;
             |                                 ^
         1740|

       … while calling the 'readFile' builtin
         at /nix/store/dm3smqhr6y4w5y6izahsdsqkwf8ljsh2-source/lib/tests/python/default.nix:21:19:
           20|   emptyFilePath = pkgs.emptyFile;
           21|   emptyFileData = lib.strings.readFile emptyFilePath;
             |                   ^
           22|   textFilePath = ./default.nix;

       … while realising the context of path '/nix/store/ij3gw72f4n5z4dz6nnzl1731p9kmjbwr-empty-file'

       error: cannot build '/nix/store/kmmnh4q6615d1b0vcrwp1zv93w1r5bjf-empty-file.drv^out' during evaluation because the option 'allow-import-from-derivation' is disabled
$
```
[Import From Derivation is disallowed in Nixpkgs](https://github.com/NixOS/nixpkgs/blob/b64010430cf3df6c287272de985b76ee1d2a79f5/pkgs/README.md#import-from-derivation) so seems that simply replacing `./empty-file.bin` with `pkgs.emptyFile` is not going to work. What do you recommend that I do here?
