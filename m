From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yacreader: 9.16.3 -> 10.0.0
Date: Wed, 17 Jun 2026 00:43:03 +0000
Message-ID: <527314.c4724878472@nixpkgs.nixlore.dev>
In-Reply-To: <527314@nixpkgs.nixlore.dev>
References: <527314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527314#issuecomment-4724878472
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pipewire is not available on darwin, and I believe this change caused yacreader to become unavailable.  I believe the fix would probably be similar to #407759.

Here is the full evaluation error I got trying to build my home-manager config:

```
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:38:12:
           37|
           38|   strict = drvFunc drvAttrs;
             |            ^
           39|

       … while evaluating derivation 'home-manager-generation'
         whose name attribute is located at «github:nixos/nixpkgs/567a49d»/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-generation'
         at «github:nixos/nixpkgs/567a49d»/pkgs/build-support/trivial-builders/default.nix:81:17:
           80|         enableParallelBuilding = true;
           81|         inherit buildCommand name;
             |                 ^
           82|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … while calling the 'getAttr' builtin
         at «nix-internal»/derivation-internal.nix:51:17:
           50|     value = commonAttrs // {
           51|       outPath = builtins.getAttr outputName strict;
             |                 ^
           52|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:38:12:
           37|
           38|   strict = drvFunc drvAttrs;
             |            ^
           39|

       … while evaluating derivation 'activation-script'
         whose name attribute is located at «github:nixos/nixpkgs/567a49d»/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'text' of derivation 'activation-script'
         at «github:nixos/nixpkgs/567a49d»/pkgs/build-support/trivial-builders/default.nix:127:11:
          126|           name
          127|           text
             |           ^
          128|           executable

       … while calling the 'concatStringsSep' builtin
         at «github:nix-community/home-manager/df4e046»/modules/home-environment.nix:780:13:
          779|           if sortedCommands ? result then
          780|             lib.concatStringsSep "\n" (map mkCmd sortedCommands.result)
             |             ^
          781|           else

       … while calling 'mkCmd'
         at «github:nix-community/home-manager/df4e046»/modules/home-environment.nix:773:17:
          772|       let
          773|         mkCmd = res: ''
             |                 ^
          774|           _iNote "Activating %s" "${res.name}"

       … while evaluating the attribute 'data'
         at «github:nix-community/home-manager/df4e046»/modules/lib/dag.nix:100:45:
           99|       {
          100|         result = map (v: { inherit (v) name data; }) sorted.result;
             |                                             ^
          101|       }

       … while evaluating the attribute 'data'
         at «github:nix-community/home-manager/df4e046»/modules/lib/dag.nix:92:21:
           91|         name = n;
           92|         inherit (v) data;
             |                     ^
           93|         after = v.after ++ dagBefore dag n;

       … from call site
         at «github:nix-community/home-manager/df4e046»/modules/lib/dag.nix:92:21:
           91|         name = n;
           92|         inherit (v) data;
             |                     ^
           93|         after = v.after ++ dagBefore dag n;

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/567a49d»/lib/attrsets.nix:1187:17:
         1186|         mapAttrs (
         1187|           name: value:
             |                 ^
         1188|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at «github:nixos/nixpkgs/567a49d»/lib/attrsets.nix:1188:85:
         1187|           name: value:
         1188|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1189|         );

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/567a49d»/lib/modules.nix:283:71:
          282|           # For definitions that have an associated option
          283|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          284|

       … while evaluating the attribute 'value'
         at «github:nixos/nixpkgs/567a49d»/lib/modules.nix:1147:7:
         1146|     // {
         1147|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1148|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `home.activation.checkFilesChanged.data':

       … while evaluating the attribute 'mergedValue'
         at «github:nixos/nixpkgs/567a49d»/lib/modules.nix:1244:5:
         1243|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1244|     mergedValue =
             |     ^
         1245|       if isDefined then

       … while evaluating a branch condition
         at «github:nixos/nixpkgs/567a49d»/lib/modules.nix:1245:7:
         1244|     mergedValue =
         1245|       if isDefined then
             |       ^
         1246|         if type.merge ? v2 then

       … while evaluating the attribute 'values'
         at «github:nixos/nixpkgs/567a49d»/lib/modules.nix:1238:11:
         1237|         {
         1238|           values = defsSorted;
             |           ^
         1239|           inherit (defsFiltered) highestPrio;

       … while evaluating a branch condition
         at «github:nixos/nixpkgs/567a49d»/lib/modules.nix:1209:11:
         1208|           # Avoid sorting if we don't have to.
         1209|           if any (def: def.value._type or "" == "order") defsFiltered.values then
             |           ^
         1210|             sortProperties defsFiltered.values

       … while calling the 'any' builtin
         at «github:nixos/nixpkgs/567a49d»/lib/modules.nix:1209:14:
         1208|           # Avoid sorting if we don't have to.
         1209|           if any (def: def.value._type or "" == "order") defsFiltered.values then
             |              ^
         1210|             sortProperties defsFiltered.values

       … from call site
         at «github:nixos/nixpkgs/567a49d»/lib/modules.nix:1204:24:
         1203|         # Process mkOverride properties.
         1204|         defsFiltered = filterOverrides' defsNormalized;
             |                        ^
         1205|

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/567a49d»/lib/modules.nix:1422:5:
         1421|     in
         1422|     defs:
             |     ^
         1423|     # Optimize for the singleton case, equivalent to the `else` clause.

       … while evaluating a branch condition
         at «github:nixos/nixpkgs/567a49d»/lib/modules.nix:1424:5:
         1423|     # Optimize for the singleton case, equivalent to the `else` clause.
         1424|     if length defs == 1 then
             |     ^
         1425|       {

       … while calling the 'length' builtin
         at «github:nixos/nixpkgs/567a49d»/lib/modules.nix:1424:8:
         1423|     # Optimize for the singleton case, equivalent to the `else` clause.
         1424|     if length defs == 1 then
             |        ^
         1425|       {

       … while calling the 'concatMap' builtin
         at «github:nixos/nixpkgs/567a49d»/lib/modules.nix:1189:26:
         1188|         # Process mkMerge and mkIf properties.
         1189|         defsNormalized = concatMap (
             |                          ^
         1190|           m:

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/567a49d»/lib/modules.nix:1190:11:
         1189|         defsNormalized = concatMap (
         1190|           m:
             |           ^
         1191|           map (

       … while calling the 'map' builtin
         at «github:nixos/nixpkgs/567a49d»/lib/modules.nix:1191:11:
         1190|           m:
         1191|           map (
             |           ^
         1192|             value:

       … while evaluating definitions from `/nix/store/6j3bafjlrdimrq7hgdgsnh2drp0dkd84-source/modules/files.nix':

       … from call site
         at «github:nixos/nixpkgs/567a49d»/lib/modules.nix:1200:80:
         1199|               }
         1200|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1201|         ) defs;

       … while calling 'dischargeProperties'
         at «github:nixos/nixpkgs/567a49d»/lib/modules.nix:1376:5:
         1375|   dischargeProperties =
         1376|     def:
             |     ^
         1377|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at «github:nixos/nixpkgs/567a49d»/lib/modules.nix:1377:5:
         1376|     def:
         1377|     if def._type or "" == "merge" then
             |     ^
         1378|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at «github:nixos/nixpkgs/567a49d»/lib/modules.nix:849:21:
          848|             inherit (module) file;
          849|             inherit value;
             |                     ^
          850|           }) module.config

       … from call site
         at «github:nix-community/home-manager/df4e046»/modules/files.nix:307:9:
          306|       ''
          307|       + lib.concatMapStrings (
             |         ^
          308|         v:

       … while calling 'concatMapStrings'
         at «github:nixos/nixpkgs/567a49d»/lib/strings.nix:125:25:
          124|   */
          125|   concatMapStrings = f: list: concatStrings (map f list);
             |                         ^
          126|

       … while calling the 'concatStringsSep' builtin
         at «github:nixos/nixpkgs/567a49d»/lib/strings.nix:125:31:
          124|   */
          125|   concatMapStrings = f: list: concatStrings (map f list);
             |                               ^
          126|

       … while calling the 'map' builtin
         at «github:nixos/nixpkgs/567a49d»/lib/strings.nix:125:46:
          124|   */
          125|   concatMapStrings = f: list: concatStrings (map f list);
             |                                              ^
          126|

       … while calling the 'filter' builtin
         at «github:nix-community/home-manager/df4e046»/modules/files.nix:318:10:
          317|         ''
          318|       ) (lib.filter (v: v.onChange != "") cfg)
             |          ^
          319|       + ''

       … while calling anonymous lambda
         at «github:nix-community/home-manager/df4e046»/modules/files.nix:318:22:
          317|         ''
          318|       ) (lib.filter (v: v.onChange != "") cfg)
             |                      ^
          319|       + ''

       … from call site
         at «github:nix-community/home-manager/df4e046»/modules/files.nix:318:25:
          317|         ''
          318|       ) (lib.filter (v: v.onChange != "") cfg)
             |                         ^
          319|       + ''

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/567a49d»/lib/attrsets.nix:1187:17:
         1186|         mapAttrs (
         1187|           name: value:
             |                 ^
         1188|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at «github:nixos/nixpkgs/567a49d»/lib/attrsets.nix:1188:85:
         1187|           name: value:
         1188|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1189|         );

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/567a49d»/lib/modules.nix:283:71:
          282|           # For definitions that have an associated option
          283|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          284|

       … while evaluating the attribute 'value'
         at «github:nixos/nixpkgs/567a49d»/lib/modules.nix:1147:7:
         1146|     // {
         1147|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1148|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `home.file."Library/Fonts/.home-manager-fonts-version".onChange':

       (12 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/6j3bafjlrdimrq7hgdgsnh2drp0dkd84-source/modules/targets/darwin/fonts.nix':

       … from call site
         at «github:nixos/nixpkgs/567a49d»/lib/modules.nix:1200:80:
         1199|               }
         1200|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1201|         ) defs;

       … while calling 'dischargeProperties'
         at «github:nixos/nixpkgs/567a49d»/lib/modules.nix:1376:5:
         1375|   dischargeProperties =
         1376|     def:
             |     ^
         1377|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at «github:nixos/nixpkgs/567a49d»/lib/modules.nix:1377:5:
         1376|     def:
         1377|     if def._type or "" == "merge" then
             |     ^
         1378|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at «github:nixos/nixpkgs/567a49d»/lib/modules.nix:849:21:
          848|             inherit (module) file;
          849|             inherit value;
             |                     ^
          850|           }) module.config

       … from call site
         at «github:nix-community/home-manager/df4e046»/modules/targets/darwin/fonts.nix:26:13:
           25|         run ${pkgs.rsync}/bin/rsync $VERBOSE_ARG -acL --chmod=u+w --delete \
           26|           ${lib.escapeShellArgs [
             |             ^
           27|             "${fonts}/"

       … while calling 'concatMapStringsSep'
         at «github:nixos/nixpkgs/567a49d»/lib/strings.nix:262:13:
          261|   concatMapStringsSep =
          262|     sep: f: list:
             |             ^
          263|     concatStringsSep sep (map f list);

       … while calling the 'concatStringsSep' builtin
         at «github:nixos/nixpkgs/567a49d»/lib/strings.nix:263:5:
          262|     sep: f: list:
          263|     concatStringsSep sep (map f list);
             |     ^
          264|

       … while calling 'escapeShellArg'
         at «github:nixos/nixpkgs/567a49d»/lib/strings.nix:1201:5:
         1200|   escapeShellArg =
         1201|     arg:
             |     ^
         1202|     let

       … while evaluating a branch condition
         at «github:nixos/nixpkgs/567a49d»/lib/strings.nix:1205:5:
         1204|     in
         1205|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |     ^
         1206|       "'${replaceString "'" "'\\''" string}'"

       … while calling the 'match' builtin
         at «github:nixos/nixpkgs/567a49d»/lib/strings.nix:1205:8:
         1204|     in
         1205|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |        ^
         1206|       "'${replaceString "'" "'\\''" string}'"

       … while evaluating the second argument passed to builtins.match

       … while calling the 'toString' builtin
         at «github:nixos/nixpkgs/567a49d»/lib/strings.nix:1203:16:
         1202|     let
         1203|       string = toString arg;
             |                ^
         1204|     in

       … while calling the 'getAttr' builtin
         at «nix-internal»/derivation-internal.nix:51:17:
           50|     value = commonAttrs // {
           51|       outPath = builtins.getAttr outputName strict;
             |                 ^
           52|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:38:12:
           37|
           38|   strict = drvFunc drvAttrs;
             |            ^
           39|

       … while evaluating derivation 'home-manager-fonts'
         whose name attribute is located at «github:nixos/nixpkgs/567a49d»/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'chosenOutputs' of derivation 'home-manager-fonts'
         at «github:nixos/nixpkgs/567a49d»/pkgs/build-support/buildenv/default.nix:113:9:
          112|
          113|         chosenOutputs = map (drv: {
             |         ^
          114|           paths =

       … while evaluating list element at index 61

       … while evaluating attribute 'paths'
         at «github:nixos/nixpkgs/567a49d»/pkgs/build-support/buildenv/default.nix:114:11:
          113|         chosenOutputs = map (drv: {
          114|           paths =
             |           ^
          115|             # First add the usual output(s): respect if user has chosen explicitly,

       … while evaluating list element at index 0
         at «github:nixos/nixpkgs/567a49d»/pkgs/build-support/buildenv/default.nix:114:11:
          113|         chosenOutputs = map (drv: {
          114|           paths =
             |           ^
          115|             # First add the usual output(s): respect if user has chosen explicitly,

       … while calling the 'getAttr' builtin
         at «nix-internal»/derivation-internal.nix:51:17:
           50|     value = commonAttrs // {
           51|       outPath = builtins.getAttr outputName strict;
             |                 ^
           52|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:38:12:
           37|
           38|   strict = drvFunc drvAttrs;
             |            ^
           39|

       … while evaluating derivation 'yacreader-10.0.0'
         whose name attribute is located at «github:nixos/nixpkgs/567a49d»/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'preConfigure' of derivation 'yacreader-10.0.0'
         at «github:nixos/nixpkgs/567a49d»/pkgs/by-name/ya/yacreader/package.nix:45:3:
           44|   # Pipewire is dlopen'd, so we must tell it where to look
           45|   preConfigure = ''
             |   ^
           46|     qtWrapperArgs+=("--prefix" "LD_LIBRARY_PATH" ":" "${lib.makeLibraryPath [ pipewire ]}")

       … from call site
         at «github:nixos/nixpkgs/567a49d»/pkgs/by-name/ya/yacreader/package.nix:46:57:
           45|   preConfigure = ''
           46|     qtWrapperArgs+=("--prefix" "LD_LIBRARY_PATH" ":" "${lib.makeLibraryPath [ pipewire ]}")
             |                                                         ^
           47|   '';

       … while calling 'makeSearchPathOutput'
         at «github:nixos/nixpkgs/567a49d»/lib/strings.nix:605:21:
          604|   makeSearchPathOutput =
          605|     output: subDir: pkgs:
             |                     ^
          606|     makeSearchPath subDir (map (lib.getOutput output) pkgs);

       … from call site
         at «github:nixos/nixpkgs/567a49d»/lib/strings.nix:606:5:
          605|     output: subDir: pkgs:
          606|     makeSearchPath subDir (map (lib.getOutput output) pkgs);
             |     ^
          607|

       … while calling 'makeSearchPath'
         at «github:nixos/nixpkgs/567a49d»/lib/strings.nix:567:13:
          566|   makeSearchPath =
          567|     subDir: paths: concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));
             |             ^
          568|

       … while calling the 'concatStringsSep' builtin
         at «github:nixos/nixpkgs/567a49d»/lib/strings.nix:567:20:
          566|   makeSearchPath =
          567|     subDir: paths: concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));
             |                    ^
          568|

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/567a49d»/lib/strings.nix:567:47:
          566|   makeSearchPath =
          567|     subDir: paths: concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));
             |                                               ^
          568|

       … in the condition of the assert statement
         at «github:nixos/nixpkgs/567a49d»/lib/customisation.nix:432:13:
          431|           outPath =
          432|             assert condition;
             |             ^
          433|             drv.${outputName}.outPath;

       … while evaluating the attribute 'handled'
         at «github:nixos/nixpkgs/567a49d»/pkgs/stdenv/generic/check-meta.nix:742:9:
          741|         valid = "no";
          742|         handled = handle {
             |         ^
          743|           inherit attrs meta;

       … from call site
         at «github:nixos/nixpkgs/567a49d»/pkgs/stdenv/generic/check-meta.nix:742:19:
          741|         valid = "no";
          742|         handled = handle {
             |                   ^
          743|           inherit attrs meta;

       … while calling 'handle'
         at «github:nixos/nixpkgs/567a49d»/pkgs/stdenv/generic/check-meta.nix:679:5:
          678|   handle =
          679|     {
             |     ^
          680|       attrs,

       … while calling the 'seq' builtin
         at «github:nixos/nixpkgs/567a49d»/pkgs/stdenv/generic/check-meta.nix:713:5:
          712|     # Give all warnings first, then error if any
          713|     builtins.seq (foldl' giveWarning null warnings) withError;
             |     ^
          714|

       … while calling the 'throw' builtin
         at «github:nixos/nixpkgs/567a49d»/pkgs/stdenv/generic/check-meta.nix:701:13:
          700|           else
          701|             throw msg;
             |             ^
          702|

       error: Refusing to evaluate package 'pipewire-1.6.5' in /nix/store/lbi962pdq1l03sb813j3dq4af06zwk36-source/pkgs/by-name/pi/pipewire/package.nix:293 because it is not available on the requested hostPlatform:
         hostPlatform.system = "aarch64-darwin"
         package.meta.platforms = [
           "aarch64-linux"
           "arc-linux"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "i686-linux"
           "loongarch64-linux"
           "m68k-linux"
           "sh4-linux"
           "microblaze-linux"
           "microblazeel-linux"
           "mips-linux"
           "mips64-linux"
           "mips64el-linux"
           "mipsel-linux"
           "powerpc-linux"
           "powerpc64-linux"
           "powerpc64le-linux"
           "riscv32-linux"
           "riscv64-linux"
           "s390-linux"
           "s390x-linux"
           "x86_64-linux"
           "i686-freebsd"
           "x86_64-freebsd"
           "aarch64-freebsd"
         ]
         package.meta.badPlatforms = [ ]

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
```
