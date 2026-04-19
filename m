From: "catuhana" <catuhana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/pam: evaluation fails when AppArmor is enabled
Date: Sun, 19 Apr 2026 15:28:38 +0000
Message-ID: <511465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511465
X-GitHub-Login: catuhana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related #420889

After the commit https://github.com/NixOS/nixpkgs/commit/4b864991aa141958fc701e4925527fbf45ff1bf0, evaluation fails when AppArmor is enabled.
```nix
security.apparmor = {
  enable = true;
  packages = [ pkgs.apparmor-profiles ];
};
```
```shell
[tuhana@MateBookD14:~/Documents/Pwogwamming/Pwojects/caden]$ nixos-rebuild build --flake .# --sudo --print-build-logs --override-input nixpkgs "github:NixOS/nixpkgs/4b864991aa141958fc701e4925527fbf45ff1bf0"
building the system configuration...
warning: Git tree '/home/tuhana/Documents/Pwogwamming/Pwojects/caden' is dirty
warning: not writing modified lock file of flake 'git+file:///home/tuhana/Documents/Pwogwamming/Pwojects/caden':
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/601cd885579b8ad17b624d241851674d21ddbe5f' (2026-04-19)
  → 'github:NixOS/nixpkgs/4b864991aa141958fc701e4925527fbf45ff1bf0' (2026-04-11)
error:
       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       … while evaluating strict
         at «internal»:1:552:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: non-absolute PAM modulePath "login" is unsupported by apparmor

       note: trace involved the following derivations:
       derivation 'nixos-system-MateBookD14-26.05.20260411.4b86499'
       derivation 'etc'
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."MateBookD14".config.system.build.toplevel' --print-build-logs --override-input nixpkgs github:NixOS/nixpkgs/4b864991aa141958fc701e4925527fbf45ff1bf0' returned non-zero exit status 1.
```
  Full Trace
```shell
[tuhana@MateBookD14:~/Documents/Pwogwamming/Pwojects/caden]$ nixos-rebuild build --flake .# --sudo --print-build-logs --override-input nixpkgs "github:NixOS/nixpkgs/4b864991aa141958fc701e4925527fbf45ff1bf0" --show-trace 
building the system configuration...
warning: Git tree '/home/tuhana/Documents/Pwogwamming/Pwojects/caden' is dirty
warning: not writing modified lock file of flake 'git+file:///home/tuhana/Documents/Pwogwamming/Pwojects/caden':
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/601cd885579b8ad17b624d241851674d21ddbe5f' (2026-04-19)
  → 'github:NixOS/nixpkgs/4b864991aa141958fc701e4925527fbf45ff1bf0' (2026-04-11)
error:
       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       … while evaluating strict
         at «internal»:1:552:
       … while calling the 'derivationStrict' builtin
         at «internal»:1:208:
       … while evaluating derivation 'nixos-system-MateBookD14-26.05.20260411.4b86499'
         whose name attribute is located at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/stdenv/generic/make-derivation.nix:541:11
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/stdenv/generic/make-derivation.nix:541:11:
          540|         derivationArg = removeAttrs attrs removedOrReplacedAttrNames // {
          541|           ${if (attrs ? name || (attrs ? pname && attrs ? version)) then "name" else null} =
             |           ^
          542|             let

       … while evaluating attribute 'buildCommand' of derivation 'nixos-system-MateBookD14-26.05.20260411.4b86499'
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/nixos/modules/system/activation/top-level.nix:64:7:
           63|       passAsFile = [ "extraDependencies" ];
           64|       buildCommand = systemBuilder;
             |       ^
           65|

       … while calling the 'getAttr' builtin
         at «internal»:1:500:
       … while evaluating the second argument passed to builtins.getAttr

       … while calling the 'derivationStrict' builtin
         at «internal»:1:208:
       … while evaluating derivation 'etc'
         whose name attribute is located at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/stdenv/generic/make-derivation.nix:541:11
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/stdenv/generic/make-derivation.nix:541:11:
          540|         derivationArg = removeAttrs attrs removedOrReplacedAttrNames // {
          541|           ${if (attrs ? name || (attrs ? pname && attrs ? version)) then "name" else null} =
             |           ^
          542|             let

       … while evaluating attribute 'buildCommand' of derivation 'etc'
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … from call site
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/nixos/modules/system/etc/etc.nix:56:11:
           55|         mkdir -p "$out/etc"
           56|         ${lib.concatMapStringsSep "\n" (
             |           ^
           57|           etcEntry:

       … while calling 'concatMapStringsSep'
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/strings.nix:262:13:
          261|   concatMapStringsSep =
          262|     sep: f: list:
             |             ^
          263|     concatStringsSep sep (map f list);

       … while calling the 'concatStringsSep' builtin
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/strings.nix:263:5:
          262|     sep: f: list:
          263|     concatStringsSep sep (map f list);
             |     ^
          264|

       … while calling anonymous lambda
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/nixos/modules/system/etc/etc.nix:57:11:
           56|         ${lib.concatMapStringsSep "\n" (
           57|           etcEntry:
             |           ^
           58|           lib.escapeShellArgs [

       … from call site
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/nixos/modules/system/etc/etc.nix:58:11:
           57|           etcEntry:
           58|           lib.escapeShellArgs [
             |           ^
           59|             "makeEtcEntry"

       … while calling 'concatMapStringsSep'
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/strings.nix:262:13:
          261|   concatMapStringsSep =
          262|     sep: f: list:
             |             ^
          263|     concatStringsSep sep (map f list);

       … while calling the 'concatStringsSep' builtin
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/strings.nix:263:5:
          262|     sep: f: list:
          263|     concatStringsSep sep (map f list);
             |     ^
          264|

       … while calling 'escapeShellArg'
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/strings.nix:1202:5:
         1201|   escapeShellArg =
         1202|     arg:
             |     ^
         1203|     let

       … while calling the 'match' builtin
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/strings.nix:1206:8:
         1205|     in
         1206|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |        ^
         1207|       "'${replaceString "'" "'\\''" string}'"

       … while evaluating the second argument passed to builtins.match

       … while calling the 'toString' builtin
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/strings.nix:1204:16:
         1203|     let
         1204|       string = toString arg;
             |                ^
         1205|     in

       … from call site
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/nixos/modules/system/etc/etc.nix:61:25:
           60|             # Force local source paths to be added to the store
           61|             "${etcEntry.source}"
             |                         ^
           62|             etcEntry.target

       … while calling anonymous lambda
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/attrsets.nix:1187:17:
         1186|         mapAttrs (
         1187|           name: value:
             |                 ^
         1188|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/attrsets.nix:1188:85:
         1187|           name: value:
         1188|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1189|         );

       … while calling anonymous lambda
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:283:71:
          282|           # For definitions that have an associated option
          283|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          284|

       … while evaluating the attribute 'value'
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:1159:7:
         1158|     // {
         1159|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1160|       inherit (res.defsFinal') highestPrio;

       … while calling the 'addErrorContext' builtin
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:1159:15:
         1158|     // {
         1159|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |               ^
         1160|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `environment.etc."apparmor.d".source':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:1233:5:
         1232|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1233|     mergedValue =
             |     ^
         1234|       if isDefined then

       … while evaluating isDefined
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:1234:10:
         1233|     mergedValue =
         1234|       if isDefined then
             |          ^
         1235|         if type.merge ? v2 then

       … while evaluating defsFinal
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:1297:17:
         1296|
         1297|     isDefined = defsFinal != [ ];
             |                 ^
         1298|

       … while evaluating the attribute 'values'
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:1227:9:
         1226|       {
         1227|         values = defsSorted;
             |         ^
         1228|         inherit (defsFiltered) highestPrio;

       … while calling the 'any' builtin
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:1221:14:
         1220|           # Avoid sorting if we don't have to.
         1221|           if any (def: def.value._type or "" == "order") defsFiltered.values then
             |              ^
         1222|             sortProperties defsFiltered.values

       … while evaluating the second argument passed to builtins.any

       … while evaluating the attribute 'values'
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:1414:7:
         1413|     {
         1414|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |       ^
         1415|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:1414:16:
         1413|     {
         1414|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |                ^
         1415|       inherit highestPrio;

       … while evaluating the second argument passed to builtins.concatMap

       … while calling the 'concatMap' builtin
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:1201:26:
         1200|         # Process mkMerge and mkIf properties.
         1201|         defsNormalized = concatMap (
             |                          ^
         1202|           m:

       … while calling anonymous lambda
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:1202:11:
         1201|         defsNormalized = concatMap (
         1202|           m:
             |           ^
         1203|           map (

       … while calling the 'map' builtin
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:1203:11:
         1202|           m:
         1203|           map (
             |           ^
         1204|             value:

       … while evaluating the second argument passed to builtins.map

       … while calling the 'addErrorContext' builtin
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:1212:14:
         1211|               }
         1212|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |              ^
         1213|         ) defs;

       … while evaluating definitions from `/nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/nixos/modules/security/apparmor.nix':

       … from call site
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:1212:80:
         1211|               }
         1212|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1213|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:1365:5:
         1364|   dischargeProperties =
         1365|     def:
             |     ^
         1366|     if def._type or "" == "merge" then

       … while evaluating an expression to select '_type' on it
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:1366:8:
         1365|     def:
         1366|     if def._type or "" == "merge" then
             |        ^
         1367|       concatMap dischargeProperties def.contents

       … while evaluating def
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:1366:8:
         1365|     def:
         1366|     if def._type or "" == "merge" then
             |        ^
         1367|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:846:21:
          845|             inherit (module) file;
          846|             inherit value;
             |                     ^
          847|           }) module.config

       … from call site
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/nixos/modules/security/apparmor.nix:141:43:
          140|     ];
          141|     environment.etc."apparmor.d".source = pkgs.linkFarm "apparmor.d" (
             |                                           ^
          142|       # It's important to put only enabledPolicies here and not all cfg.policies

       … while calling 'linkFarm'
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/build-support/trivial-builders/default.nix:606:11:
          605|   linkFarm =
          606|     name: entries:
             |           ^
          607|     let

       … from call site
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/build-support/trivial-builders/default.nix:622:5:
          621|     in
          622|     runCommand name
             |     ^
          623|       {

       … while calling anonymous lambda
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/build-support/trivial-builders/default.nix:76:5:
           75|     }:
           76|     buildCommand:
             |     ^
           77|     stdenv.mkDerivation (

       … from call site
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/build-support/trivial-builders/default.nix:77:5:
           76|     buildCommand:
           77|     stdenv.mkDerivation (
             |     ^
           78|       {

       … while calling 'mkDerivation'
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/stdenv/generic/make-derivation.nix:71:18:
           70|   */
           71|   mkDerivation = fnOrAttrs: makeDerivationExtensible (toFunction fnOrAttrs);
             |                  ^
           72|

       … from call site
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/stdenv/generic/make-derivation.nix:71:29:
           70|   */
           71|   mkDerivation = fnOrAttrs: makeDerivationExtensible (toFunction fnOrAttrs);
             |                             ^
           72|

       … while calling 'makeDerivationExtensible'
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/stdenv/generic/make-derivation.nix:82:5:
           81|   makeDerivationExtensible =
           82|     rattrs:
             |     ^
           83|     let

       … while evaluating finalPackage
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/stdenv/generic/make-derivation.nix:147:5:
          146|     in
          147|     finalPackage;
             |     ^
          148|

       … from call site
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/stdenv/generic/make-derivation.nix:144:22:
          143|
          144|       finalPackage = mkDerivationSimple overrideAttrs args;
             |                      ^
          145|

       … while calling 'mkDerivationSimple'
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/stdenv/generic/make-derivation.nix:785:5:
          784|     # * [package attributes]: https://nixos.org/manual/nix/stable/glossary#package-attribute-set
          785|     {
             |     ^
          786|

       … from call site
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/stdenv/generic/make-derivation.nix:897:5:
          896|
          897|     extendDerivation validity.handled (
             |     ^
          898|       {

       … while calling 'extendDerivation'
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/customisation.nix:410:26:
          409|   extendDerivation =
          410|     condition: passthru: drv:
             |                          ^
          411|     let

       … while evaluating commonAttrs
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/customisation.nix:443:5:
          442|     in
          443|     commonAttrs
             |     ^
          444|     // {

       … while evaluating drv
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/customisation.nix:415:9:
          414|       commonAttrs =
          415|         drv // (listToAttrs outputsList) // { all = map (x: x.value) outputsList; } // passthru;
             |         ^
          416|

       … from call site
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/stdenv/generic/make-derivation.nix:953:8:
          952|         passthru
          953|     ) (derivation (derivationArg // checkedEnv));
             |        ^
          954|

       … while evaluating the value passed for the lambda argument
         at «internal»:1:148:
       … while evaluating checkedEnv
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/stdenv/generic/make-derivation.nix:953:37:
          952|         passthru
          953|     ) (derivation (derivationArg // checkedEnv));
             |                                     ^
          954|

       … from call site
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/stdenv/generic/make-derivation.nix:865:16:
          864|           "`env` must be an attribute set of environment variables. Set `env.env` or pick a more specific name.";
          865|         assert assertMsg (overlappingNames == [ ])
             |                ^
          866|           "The `env` attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping:\n${errors}";

       … while calling 'assertMsg'
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/asserts.nix:50:21:
           49|   # TODO(Profpatsch): add tests that check stderr
           50|   assertMsg = pred: msg: pred || throw msg;
             |                     ^
           51|

       … while evaluating pred
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/asserts.nix:50:26:
           49|   # TODO(Profpatsch): add tests that check stderr
           50|   assertMsg = pred: msg: pred || throw msg;
             |                          ^
           51|

       … while evaluating overlappingNames
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/stdenv/generic/make-derivation.nix:865:27:
          864|           "`env` must be an attribute set of environment variables. Set `env.env` or pick a more specific name.";
          865|         assert assertMsg (overlappingNames == [ ])
             |                           ^
          866|           "The `env` attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping:\n${errors}";

       … while calling the 'attrNames' builtin
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/stdenv/generic/make-derivation.nix:854:30:
          853|         let
          854|           overlappingNames = attrNames (builtins.intersectAttrs env' derivationArg);
             |                              ^
          855|           prettyPrint = lib.generators.toPretty { };

       … while evaluating the argument passed to builtins.attrNames

       … while calling the 'intersectAttrs' builtin
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/stdenv/generic/make-derivation.nix:854:41:
          853|         let
          854|           overlappingNames = attrNames (builtins.intersectAttrs env' derivationArg);
             |                                         ^
          855|           prettyPrint = lib.generators.toPretty { };

       … while evaluating the first argument passed to builtins.intersectAttrs

       … while evaluating mainProgram
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/stdenv/generic/make-derivation.nix:825:14:
          824|       env' = env // {
          825|         ${if mainProgram != null then "NIX_MAIN_PROGRAM" else null} = mainProgram;
             |              ^
          826|       };

       … while evaluating an expression to select 'mainProgram' on it
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/stdenv/generic/make-derivation.nix:823:21:
          822|     let
          823|       mainProgram = meta.mainProgram or null;
             |                     ^
          824|       env' = env // {

       … while evaluating meta
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/stdenv/generic/make-derivation.nix:823:21:
          822|     let
          823|       mainProgram = meta.mainProgram or null;
             |                     ^
          824|       env' = env // {

       … from call site
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/stdenv/generic/make-derivation.nix:842:14:
          841|
          842|       meta = checkMeta.commonMeta {
             |              ^
          843|         inherit validity attrs pos;

       … while calling 'commonMeta'
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/stdenv/generic/check-meta.nix:505:5:
          504|   commonMeta =
          505|     {
             |     ^
          506|       validity,

       … while evaluating pos
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/stdenv/generic/check-meta.nix:553:12:
          552|       # Fill `meta.position` to identify the source location of the package.
          553|       ${if pos == null then null else "position"} = pos.file + ":" + toString pos.line;
             |            ^
          554|

       … while calling the 'isAttrs' builtin
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/pkgs/build-support/trivial-builders/default.nix:628:15:
          627|         pos =
          628|           if (lib.isAttrs entries) && (entries != { }) then
             |               ^
          629|             builtins.unsafeGetAttrPos (builtins.head (builtins.attrNames entries)) entries

       … from call site
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/nixos/modules/security/apparmor.nix:148:10:
          147|       }) enabledPolicies
          148|       ++ lib.mapAttrsToList (name: path: { inherit name path; }) cfg.includes
             |          ^
          149|     );

       … while calling 'mapAttrsToList'
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/attrsets.nix:1084:23:
         1083|   */
         1084|   mapAttrsToList = f: attrs: attrValues (mapAttrs f attrs);
             |                       ^
         1085|

       … while calling the 'attrValues' builtin
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/attrsets.nix:1084:30:
         1083|   */
         1084|   mapAttrsToList = f: attrs: attrValues (mapAttrs f attrs);
             |                              ^
         1085|

       … while evaluating the argument passed to builtins.attrValues

       … while calling the 'mapAttrs' builtin
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/attrsets.nix:1084:42:
         1083|   */
         1084|   mapAttrsToList = f: attrs: attrValues (mapAttrs f attrs);
             |                                          ^
         1085|

       … while evaluating the second argument passed to builtins.mapAttrs

       … from call site
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/nixos/modules/security/apparmor.nix:148:70:
          147|       }) enabledPolicies
          148|       ++ lib.mapAttrsToList (name: path: { inherit name path; }) cfg.includes
             |                                                                      ^
          149|     );

       … while calling anonymous lambda
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/attrsets.nix:1187:17:
         1186|         mapAttrs (
         1187|           name: value:
             |                 ^
         1188|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/attrsets.nix:1188:85:
         1187|           name: value:
         1188|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1189|         );

       … while calling anonymous lambda
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:283:71:
          282|           # For definitions that have an associated option
          283|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          284|

       … while evaluating the attribute 'value'
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:1159:7:
         1158|     // {
         1159|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1160|       inherit (res.defsFinal') highestPrio;

       … while calling the 'addErrorContext' builtin
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:1159:15:
         1158|     // {
         1159|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |               ^
         1160|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `security.apparmor.includes':

       … while calling the 'mapAttrs' builtin
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:1150:35:
         1149|       # yield a value computed from the definitions
         1150|       value = if opt ? apply then opt.apply res.mergedValue else res.mergedValue;
             |                                   ^
         1151|

       … while evaluating the second argument passed to builtins.mapAttrs

       … while evaluating the attribute 'mergedValue'
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:1233:5:
         1232|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1233|     mergedValue =
             |     ^
         1234|       if isDefined then

       … while evaluating the attribute 'value'
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/types.nix:879:13:
          878|             headError = checkDefsForError check loc defs;
          879|             value = mapAttrs (
             |             ^
          880|               n: v:

       … while calling the 'mapAttrs' builtin
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/types.nix:879:21:
          878|             headError = checkDefsForError check loc defs;
          879|             value = mapAttrs (
             |                     ^
          880|               n: v:

       … while evaluating the second argument passed to builtins.mapAttrs

       … from call site
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/types.nix:873:17:
          872|                 # Meaning it is less lazy
          873|                 filterAttrs (n: v: v.optionalValue ? value) (
             |                 ^
          874|                   zipAttrsWith (name: defs: mergeDefinitions (loc ++ [ name ]) elemType defs) (pushPositions defs)

       … while calling 'filterAttrs'
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/attrsets.nix:662:23:
          661|   */
          662|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                       ^
          663|

       … while calling the 'removeAttrs' builtin
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/attrsets.nix:662:28:
          661|   */
          662|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                            ^
          663|

       … while evaluating the second argument passed to builtins.removeAttrs

       … while calling the 'filter' builtin
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/attrsets.nix:662:45:
          661|   */
          662|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                             ^
          663|

       … while calling anonymous lambda
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/attrsets.nix:662:53:
          661|   */
          662|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                     ^
          663|

       … from call site
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/attrsets.nix:662:60:
          661|   */
          662|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                            ^
          663|

       … while calling anonymous lambda
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/types.nix:873:33:
          872|                 # Meaning it is less lazy
          873|                 filterAttrs (n: v: v.optionalValue ? value) (
             |                                 ^
          874|                   zipAttrsWith (name: defs: mergeDefinitions (loc ++ [ name ]) elemType defs) (pushPositions defs)

       … while evaluating the attribute 'optionalValue'
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:1299:5:
         1298|
         1299|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |     ^
         1300|   };

       … while evaluating isDefined
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:1299:24:
         1298|
         1299|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |                        ^
         1300|   };

       (12 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/nixos/modules/security/pam.nix':

       … from call site
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:1212:80:
         1211|               }
         1212|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1213|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:1365:5:
         1364|   dischargeProperties =
         1365|     def:
             |     ^
         1366|     if def._type or "" == "merge" then

       … while evaluating an expression to select '_type' on it
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:1366:8:
         1365|     def:
         1366|     if def._type or "" == "merge" then
             |        ^
         1367|       concatMap dischargeProperties def.contents

       … while evaluating def
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/modules.nix:1366:8:
         1365|     def:
         1366|     if def._type or "" == "merge" then
             |        ^
         1367|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/types.nix:820:11:
          819|           inherit (def) file;
          820|           value = v;
             |           ^
          821|         }) def.value

       … while calling the 'foldl'' builtin
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/nixos/modules/security/pam.nix:2610:9:
         2609|         with lib;
         2610|         pipe enabledServices [
             |         ^
         2611|           lib.attrValues

       … while calling anonymous lambda
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/trivial.nix:150:30:
          149|   */
          150|   pipe = builtins.foldl' (x: f: f x);
             |                              ^
          151|

       … while calling the 'foldl'' builtin
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/trivial.nix:150:33:
          149|   */
          150|   pipe = builtins.foldl' (x: f: f x);
             |                                 ^
          151|

       … while calling anonymous lambda
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/lists.nix:1901:25:
         1900|   */
         1901|   unique = foldl' (acc: e: if elem e acc then acc else acc ++ [ e ]) [ ];
             |                         ^
         1902|

       … while calling the 'elem' builtin
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/lists.nix:1901:31:
         1900|   */
         1901|   unique = foldl' (acc: e: if elem e acc then acc else acc ++ [ e ]) [ ];
             |                               ^
         1902|

       … while calling anonymous lambda
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/nixos/modules/security/pam.nix:2618:13:
         2617|           (map (
         2618|             modulePath:
             |             ^
         2619|             lib.throwIfNot (lib.hasPrefix "/" modulePath)

       … from call site
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/nixos/modules/security/pam.nix:2619:13:
         2618|             modulePath:
         2619|             lib.throwIfNot (lib.hasPrefix "/" modulePath)
             |             ^
         2620|               ''non-absolute PAM modulePath "${modulePath}" is unsupported by apparmor''

       … while calling 'throwIfNot'
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/trivial.nix:980:22:
          979|   */
          980|   throwIfNot = cond: msg: if cond then x: x else throw msg;
             |                      ^
          981|

       … caused by explicit throw
         at /nix/store/3xxn6ih6f97ms7gq3iw0yy1fclibv4cd-source/lib/trivial.nix:980:50:
          979|   */
          980|   throwIfNot = cond: msg: if cond then x: x else throw msg;
             |                                                  ^
          981|

       error: non-absolute PAM modulePath "login" is unsupported by apparmor

       note: trace involved the following derivations:
       derivation 'nixos-system-MateBookD14-26.05.20260411.4b86499'
       derivation 'etc'
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."MateBookD14".config.system.build.toplevel' --print-build-logs --show-trace --override-input nixpkgs github:NixOS/nixpkgs/4b864991aa141958fc701e4925527fbf45ff1bf0' returned non-zero exit status 1.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511465
