From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Eval failure: pkgsCross.aarch64-multiplatform
Date: Sat, 02 May 2026 16:37:57 +0000
Message-ID: <515906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515906
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since PR : #508944 (based on git bisect) we can't eval the whole nixpkgs `pkgsCross.aarch64-multiplatform` subset.
This is very useful to run nixpkgs-review against a pull request with `--pkgs pkgsCross.aarch64-multiplatform` (not released in a stable nixpkgs-review release but available in master branch)

logs
```
 $ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f "<nixpkgs>" --nix-path nixpkgs=/path/to/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation -A pkgsCross.aarch64-multiplatform > /dev/null

error:
       … while querying the derivation named 'aider-chat-playwright-0.86.1-aarch64-unknown-linux-gnu'

       … while evaluating the attribute 'out.outPath'
         at /home/eymeric/code_bidouille/projet/nixpkgs/lib/customisation.nix:427:13:
          426|               drv.${outputName}.drvPath;
          427|             outPath =
             |             ^
          428|               assert condition;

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

       … while evaluating derivation 'aider-chat-playwright-0.86.1-aarch64-unknown-linux-gnu'
         whose name attribute is located at /home/eymeric/code_bidouille/projet/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:541:11

       … while evaluating attribute 'makeWrapperArgs' of derivation 'aider-chat-playwright-0.86.1-aarch64-unknown-linux-gnu'
         at /home/eymeric/code_bidouille/projet/nixpkgs/pkgs/by-name/ai/aider-chat/package.nix:291:13:
          290|
          291|             makeWrapperArgs =
             |             ^
          292|               makeWrapperArgs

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

       … while evaluating derivation 'playwright-browsers'
         whose name attribute is located at /home/eymeric/code_bidouille/projet/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:541:11

       … while evaluating attribute 'buildCommand' of derivation 'playwright-browsers'
         at /home/eymeric/code_bidouille/projet/nixpkgs/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … while calling the 'concatStringsSep' builtin
         at /home/eymeric/code_bidouille/projet/nixpkgs/pkgs/build-support/trivial-builders/default.nix:639:11:
          638|         cd $out
          639|         ${lib.concatStrings linkCommands}
             |           ^
          640|       '';

       … while calling anonymous lambda
         at /home/eymeric/code_bidouille/projet/nixpkgs/pkgs/build-support/trivial-builders/default.nix:617:48:
          616|
          617|       linkCommands = lib.mapAttrsToList (name: path: ''
             |                                                ^
          618|         mkdir -p -- "$(dirname -- ${lib.escapeShellArg "${name}"})"

       … from call site
         at /home/eymeric/code_bidouille/projet/nixpkgs/pkgs/build-support/trivial-builders/default.nix:619:20:
          618|         mkdir -p -- "$(dirname -- ${lib.escapeShellArg "${name}"})"
          619|         ln -s -- ${lib.escapeShellArg "${path}"} ${lib.escapeShellArg "${name}"}
             |                    ^
          620|       '') entries';

       … while calling 'escapeShellArg'
         at /home/eymeric/code_bidouille/projet/nixpkgs/lib/strings.nix:1202:5:
         1201|   escapeShellArg =
         1202|     arg:
             |     ^
         1203|     let

       … while evaluating a branch condition
         at /home/eymeric/code_bidouille/projet/nixpkgs/lib/strings.nix:1206:5:
         1205|     in
         1206|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |     ^
         1207|       "'${replaceString "'" "'\\''" string}'"

       … while calling the 'match' builtin
         at /home/eymeric/code_bidouille/projet/nixpkgs/lib/strings.nix:1206:8:
         1205|     in
         1206|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |        ^
         1207|       "'${replaceString "'" "'\\''" string}'"

       … while evaluating the second argument passed to builtins.match

       … while calling the 'toString' builtin
         at /home/eymeric/code_bidouille/projet/nixpkgs/lib/strings.nix:1204:16:
         1203|     let
         1204|       string = toString arg;
             |                ^
         1205|     in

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

       … while evaluating derivation 'playwright-chromium-headless-shell-aarch64-unknown-linux-gnu'
         whose name attribute is located at /home/eymeric/code_bidouille/projet/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:541:11

       … while evaluating attribute 'buildInputs' of derivation 'playwright-chromium-headless-shell-aarch64-unknown-linux-gnu'
         at /home/eymeric/code_bidouille/projet/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:593:11:
          592|           depsHostHost = elemAt (elemAt dependencies 1) 0;
          593|           buildInputs = elemAt (elemAt dependencies 1) 1;
             |           ^
          594|           depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       … while calling anonymous lambda
         at /home/eymeric/code_bidouille/projet/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:505:19:
          504|             (map (drv: getDev drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHost" depsHostHost))
          505|             (map (drv: getDev drv.__spliced.hostTarget or drv) (checkDependencyList "buildInputs" buildInputs'))
             |                   ^
          506|           ]

       … from call site
         at /home/eymeric/code_bidouille/projet/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:505:24:
          504|             (map (drv: getDev drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHost" depsHostHost))
          505|             (map (drv: getDev drv.__spliced.hostTarget or drv) (checkDependencyList "buildInputs" buildInputs'))
             |                        ^
          506|           ]

       … while calling 'getOutput'
         at /home/eymeric/code_bidouille/projet/nixpkgs/lib/attrsets.nix:1923:13:
         1922|   getOutput =
         1923|     output: pkg:
             |             ^
         1924|     if !pkg ? outputSpecified || !pkg.outputSpecified then pkg.${output} or pkg.out or pkg else pkg;

       … while evaluating a branch condition
         at /home/eymeric/code_bidouille/projet/nixpkgs/lib/attrsets.nix:1924:5:
         1923|     output: pkg:
         1924|     if !pkg ? outputSpecified || !pkg.outputSpecified then pkg.${output} or pkg.out or pkg else pkg;
             |     ^
         1925|

       … in the left operand of the OR (||) operator
         at /home/eymeric/code_bidouille/projet/nixpkgs/lib/attrsets.nix:1924:31:
         1923|     output: pkg:
         1924|     if !pkg ? outputSpecified || !pkg.outputSpecified then pkg.${output} or pkg.out or pkg else pkg;
             |                               ^
         1925|

       … in the argument of the not operator
         at /home/eymeric/code_bidouille/projet/nixpkgs/lib/attrsets.nix:1924:9:
         1923|     output: pkg:
         1924|     if !pkg ? outputSpecified || !pkg.outputSpecified then pkg.${output} or pkg.out or pkg else pkg;
             |         ^
         1925|

       … from call site
         at /home/eymeric/code_bidouille/projet/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:505:31:
          504|             (map (drv: getDev drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHost" depsHostHost))
          505|             (map (drv: getDev drv.__spliced.hostTarget or drv) (checkDependencyList "buildInputs" buildInputs'))
             |                               ^
          506|           ]

       … while calling anonymous lambda
         at /home/eymeric/code_bidouille/projet/nixpkgs/lib/lists.nix:347:29:
          346|   */
          347|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                             ^
          348|

       … from call site
         at /home/eymeric/code_bidouille/projet/nixpkgs/lib/lists.nix:347:32:
          346|   */
          347|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                ^
          348|

       … while calling anonymous lambda
         at /home/eymeric/code_bidouille/projet/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:453:18:
          452|         imap1 (
          453|           index: dep:
             |                  ^
          454|           if dep == null || isDerivation dep || builtins.isString dep || builtins.isPath dep then

       … while evaluating a branch condition
         at /home/eymeric/code_bidouille/projet/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:454:11:
          453|           index: dep:
          454|           if dep == null || isDerivation dep || builtins.isString dep || builtins.isPath dep then
             |           ^
          455|             dep

       … in the left operand of the OR (||) operator
         at /home/eymeric/code_bidouille/projet/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:454:71:
          453|           index: dep:
          454|           if dep == null || isDerivation dep || builtins.isString dep || builtins.isPath dep then
             |                                                                       ^
          455|             dep

       … in the left operand of the OR (||) operator
         at /home/eymeric/code_bidouille/projet/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:454:46:
          453|           index: dep:
          454|           if dep == null || isDerivation dep || builtins.isString dep || builtins.isPath dep then
             |                                              ^
          455|             dep

       … in the left operand of the OR (||) operator
         at /home/eymeric/code_bidouille/projet/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:454:26:
          453|           index: dep:
          454|           if dep == null || isDerivation dep || builtins.isString dep || builtins.isPath dep then
             |                          ^
          455|             dep

       … while calling the 'elemAt' builtin
         at /home/eymeric/code_bidouille/projet/nixpkgs/lib/lists.nix:347:43:
          346|   */
          347|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                           ^
          348|

       error: attribute 'lib' missing
       at /home/eymeric/code_bidouille/projet/nixpkgs/pkgs/development/web/playwright/chromium-headless-shell.nix:60:7:
           59|       libgbm
           60|       libgcc.lib
             |       ^
           61|       libxkbcommon


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/515906
