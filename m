From: "secretmango" <secretmango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apparmor: non-absolute PAM modulePath "pam_nologin.so" is unsupported
Date: Mon, 27 Apr 2026 10:10:42 +0000
Message-ID: <513970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513970
X-GitHub-Login: secretmango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Builds fail since a recent version, using flakes



### Steps to reproduce

add plasma-login-manager, enable apparmor, afaik removing the lines enabling apparmor did not change anything. Not sure if apparmor is enabled by default.

another user reported the same issue.

### Expected behaviour

not fail

### Screenshots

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

       … while evaluating derivation 'nixos-system-PC-26.05.20260422.0726a0e'
         whose name attribute is located at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/stdenv/generic/make-derivation.nix:541:11

       … while evaluating attribute 'buildCommand' of derivation 'nixos-system-PC-26.05.20260422.0726a0e'
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/nixos/modules/system/activation/top-level.nix:64:7:
           63|       passAsFile = [ "extraDependencies" ];
           64|       buildCommand = systemBuilder;
             |       ^
           65|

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

       … while evaluating derivation 'etc'
         whose name attribute is located at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/stdenv/generic/make-derivation.nix:541:11

       … while evaluating attribute 'buildCommand' of derivation 'etc'
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … from call site
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/nixos/modules/system/etc/etc.nix:56:11:
           55|         mkdir -p "$out/etc"
           56|         ${lib.concatMapStringsSep "\n" (
             |           ^
           57|           etcEntry:

       … while calling 'concatMapStringsSep'
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/strings.nix:262:13:
          261|   concatMapStringsSep =
          262|     sep: f: list:
             |             ^
          263|     concatStringsSep sep (map f list);

       … while calling the 'concatStringsSep' builtin
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/strings.nix:263:5:
          262|     sep: f: list:
          263|     concatStringsSep sep (map f list);
             |     ^
          264|

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/nixos/modules/system/etc/etc.nix:57:11:
           56|         ${lib.concatMapStringsSep "\n" (
           57|           etcEntry:
             |           ^
           58|           lib.escapeShellArgs [

       … from call site
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/nixos/modules/system/etc/etc.nix:58:11:
           57|           etcEntry:
           58|           lib.escapeShellArgs [
             |           ^
           59|             "makeEtcEntry"

       … while calling 'concatMapStringsSep'
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/strings.nix:262:13:
          261|   concatMapStringsSep =
          262|     sep: f: list:
             |             ^
          263|     concatStringsSep sep (map f list);

       … while calling the 'concatStringsSep' builtin
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/strings.nix:263:5:
          262|     sep: f: list:
          263|     concatStringsSep sep (map f list);
             |     ^
          264|

       … while calling 'escapeShellArg'
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/strings.nix:1201:5:
         1200|   escapeShellArg =
         1201|     arg:
             |     ^
         1202|     let

       … while evaluating a branch condition
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/strings.nix:1205:5:
         1204|     in
         1205|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |     ^
         1206|       "'${replaceString "'" "'\\''" string}'"

       … while calling the 'match' builtin
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/strings.nix:1205:8:
         1204|     in
         1205|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |        ^
         1206|       "'${replaceString "'" "'\\''" string}'"

       … while evaluating the second argument passed to builtins.match

       … while calling the 'toString' builtin
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/strings.nix:1203:16:
         1202|     let
         1203|       string = toString arg;
             |                ^
         1204|     in

       … from call site
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/nixos/modules/system/etc/etc.nix:61:16:
           60|             # Force local source paths to be added to the store
           61|             "${etcEntry.source}"
             |                ^
           62|             etcEntry.target

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/attrsets.nix:1187:17:
         1186|         mapAttrs (
         1187|           name: value:
             |                 ^
         1188|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/attrsets.nix:1188:85:
         1187|           name: value:
         1188|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1189|         );

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/modules.nix:283:71:
          282|           # For definitions that have an associated option
          283|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          284|

       … while evaluating the attribute 'value'
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/modules.nix:1166:7:
         1165|     // {
         1166|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1167|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `environment.etc."apparmor.d".source':

       … while evaluating the attribute 'mergedValue'
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/modules.nix:1263:5:
         1262|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1263|     mergedValue =
             |     ^
         1264|       if isDefined then

       … while evaluating a branch condition
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/modules.nix:1264:7:
         1263|     mergedValue =
         1264|       if isDefined then
             |       ^
         1265|         if type.merge ? v2 then

       … while evaluating the attribute 'values'
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/modules.nix:1257:11:
         1256|         {
         1257|           values = defsSorted;
             |           ^
         1258|           inherit (defsFiltered) highestPrio;

       … while evaluating a branch condition
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/modules.nix:1228:11:
         1227|           # Avoid sorting if we don't have to.
         1228|           if any (def: def.value._type or "" == "order") defsFiltered.values then
             |           ^
         1229|             sortProperties defsFiltered.values

       … while calling the 'any' builtin
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/modules.nix:1228:14:
         1227|           # Avoid sorting if we don't have to.
         1228|           if any (def: def.value._type or "" == "order") defsFiltered.values then
             |              ^
         1229|             sortProperties defsFiltered.values

       … while evaluating the attribute 'values'
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/modules.nix:1444:7:
         1443|     {
         1444|       values = map strip (filter (def: getPrio def == highestPrio) defs);
             |       ^
         1445|       inherit highestPrio;

       … while calling the 'map' builtin
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/modules.nix:1444:16:
         1443|     {
         1444|       values = map strip (filter (def: getPrio def == highestPrio) defs);
             |                ^
         1445|       inherit highestPrio;

       … while calling the 'filter' builtin
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/modules.nix:1444:27:
         1443|     {
         1444|       values = map strip (filter (def: getPrio def == highestPrio) defs);
             |                           ^
         1445|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/modules.nix:1208:26:
         1207|         # Process mkMerge and mkIf properties.
         1208|         defsNormalized = concatMap (
             |                          ^
         1209|           m:

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/modules.nix:1209:11:
         1208|         defsNormalized = concatMap (
         1209|           m:
             |           ^
         1210|           map (

       … while calling the 'map' builtin
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/modules.nix:1210:11:
         1209|           m:
         1210|           map (
             |           ^
         1211|             value:

       … while evaluating definitions from `/nix/store/75bkaivfbwq3x8cs7155hag7hs1chjcx-source/nixos/modules/security/apparmor.nix':

       … from call site
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/modules.nix:1219:80:
         1218|               }
         1219|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1220|         ) defs;

       … while calling 'dischargeProperties'
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/modules.nix:1395:5:
         1394|   dischargeProperties =
         1395|     def:
             |     ^
         1396|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/modules.nix:1396:5:
         1395|     def:
         1396|     if def._type or "" == "merge" then
             |     ^
         1397|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/modules.nix:848:21:
          847|             inherit (module) file;
          848|             inherit value;
             |                     ^
          849|           }) module.config

       … from call site
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/nixos/modules/security/apparmor.nix:141:43:
          140|     ];
          141|     environment.etc."apparmor.d".source = pkgs.linkFarm "apparmor.d" (
             |                                           ^
          142|       # It's important to put only enabledPolicies here and not all cfg.policies

       … while calling 'linkFarm'
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/build-support/trivial-builders/default.nix:608:11:
          607|   linkFarm =
          608|     name: entries:
             |           ^
          609|     let

       … from call site
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/build-support/trivial-builders/default.nix:624:5:
          623|     in
          624|     runCommand name
             |     ^
          625|       {

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/build-support/trivial-builders/default.nix:76:5:
           75|     }:
           76|     buildCommand:
             |     ^
           77|     stdenv.mkDerivation (

       … from call site
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/build-support/trivial-builders/default.nix:77:5:
           76|     buildCommand:
           77|     stdenv.mkDerivation (
             |     ^
           78|       {

       … while calling 'mkDerivation'
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/stdenv/generic/make-derivation.nix:71:18:
           70|   */
           71|   mkDerivation = fnOrAttrs: makeDerivationExtensible (toFunction fnOrAttrs);
             |                  ^
           72|

       … from call site
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/stdenv/generic/make-derivation.nix:71:29:
           70|   */
           71|   mkDerivation = fnOrAttrs: makeDerivationExtensible (toFunction fnOrAttrs);
             |                             ^
           72|

       … while calling 'makeDerivationExtensible'
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/stdenv/generic/make-derivation.nix:82:5:
           81|   makeDerivationExtensible =
           82|     rattrs:
             |     ^
           83|     let

       … from call site
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/stdenv/generic/make-derivation.nix:144:22:
          143|
          144|       finalPackage = mkDerivationSimple overrideAttrs args;
             |                      ^
          145|

       … while calling 'mkDerivationSimple'
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/stdenv/generic/make-derivation.nix:785:5:
          784|     # * [package attributes]: https://nixos.org/manual/nix/stable/glossary#package-attribute-set
          785|     {
             |     ^
          786|

       … from call site
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/stdenv/generic/make-derivation.nix:897:5:
          896|
          897|     extendDerivation validity.handled (
             |     ^
          898|       {

       … while calling 'extendDerivation'
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/customisation.nix:410:26:
          409|   extendDerivation =
          410|     condition: passthru: drv:
             |                          ^
          411|     let

       … in the left operand of the update (//) operator
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/customisation.nix:443:5:
          442|     in
          443|     commonAttrs
             |     ^
          444|     // {

       … in the left operand of the update (//) operator
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/customisation.nix:415:17:
          414|       commonAttrs =
          415|         drv // (listToAttrs outputsList) // { all = map (x: x.value) outputsList; } // passthru;
             |                 ^
          416|

       … while calling the 'listToAttrs' builtin
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/customisation.nix:415:17:
          414|       commonAttrs =
          415|         drv // (listToAttrs outputsList) // { all = map (x: x.value) outputsList; } // passthru;
             |                 ^
          416|

       … while calling the 'map' builtin
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/customisation.nix:441:21:
          440|
          441|       outputsList = map outputToAttrListElement outputs;
             |                     ^
          442|     in

       … from call site
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/stdenv/generic/make-derivation.nix:953:8:
          952|         passthru
          953|     ) (derivation (derivationArg // checkedEnv));
             |        ^
          954|

       … in the right operand of the update (//) operator
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/stdenv/generic/make-derivation.nix:953:37:
          952|         passthru
          953|     ) (derivation (derivationArg // checkedEnv));
             |                                     ^
          954|

       … in the condition of the assert statement
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/stdenv/generic/make-derivation.nix:865:9:
          864|           "`env` must be an attribute set of environment variables. Set `env.env` or pick a more specific name.";
          865|         assert assertMsg (overlappingNames == [ ])
             |         ^
          866|           "The `env` attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping:\n${errors}";

       … from call site
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/stdenv/generic/make-derivation.nix:865:16:
          864|           "`env` must be an attribute set of environment variables. Set `env.env` or pick a more specific name.";
          865|         assert assertMsg (overlappingNames == [ ])
             |                ^
          866|           "The `env` attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping:\n${errors}";

       … while calling 'assertMsg'
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/asserts.nix:50:21:
           49|   # TODO(Profpatsch): add tests that check stderr
           50|   assertMsg = pred: msg: pred || throw msg;
             |                     ^
           51|

       … in the left operand of the OR (||) operator
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/asserts.nix:50:31:
           49|   # TODO(Profpatsch): add tests that check stderr
           50|   assertMsg = pred: msg: pred || throw msg;
             |                               ^
           51|

       … while calling the 'attrNames' builtin
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/stdenv/generic/make-derivation.nix:854:30:
          853|         let
          854|           overlappingNames = attrNames (builtins.intersectAttrs env' derivationArg);
             |                              ^
          855|           prettyPrint = lib.generators.toPretty { };

       … while calling the 'intersectAttrs' builtin
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/stdenv/generic/make-derivation.nix:854:41:
          853|         let
          854|           overlappingNames = attrNames (builtins.intersectAttrs env' derivationArg);
             |                                         ^
          855|           prettyPrint = lib.generators.toPretty { };

       … in the right operand of the update (//) operator
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/stdenv/generic/make-derivation.nix:824:21:
          823|       mainProgram = meta.mainProgram or null;
          824|       env' = env // {
             |                     ^
          825|         ${if mainProgram != null then "NIX_MAIN_PROGRAM" else null} = mainProgram;

       … while evaluating a branch condition
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/stdenv/generic/make-derivation.nix:825:11:
          824|       env' = env // {
          825|         ${if mainProgram != null then "NIX_MAIN_PROGRAM" else null} = mainProgram;
             |           ^
          826|       };

       … from call site
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/stdenv/generic/make-derivation.nix:842:14:
          841|
          842|       meta = checkMeta.commonMeta {
             |              ^
          843|         inherit validity attrs pos;

       … while calling 'commonMeta'
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/stdenv/generic/check-meta.nix:507:5:
          506|   commonMeta =
          507|     {
             |     ^
          508|       validity,

       … in the right operand of the update (//) operator
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/stdenv/generic/check-meta.nix:553:8:
          552|     // attrs.meta or { }
          553|     // {
             |        ^
          554|       # Fill `meta.position` to identify the source location of the package.

       … while evaluating a branch condition
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/stdenv/generic/check-meta.nix:555:9:
          554|       # Fill `meta.position` to identify the source location of the package.
          555|       ${if pos == null then null else "position"} = pos.file + ":" + toString pos.line;
             |         ^
          556|

       … while evaluating a branch condition
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/build-support/trivial-builders/default.nix:630:11:
          629|         pos =
          630|           if (lib.isAttrs entries) && (entries != { }) then
             |           ^
          631|             builtins.unsafeGetAttrPos (builtins.head (builtins.attrNames entries)) entries

       … in the left operand of the AND (&&) operator
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/build-support/trivial-builders/default.nix:630:36:
          629|         pos =
          630|           if (lib.isAttrs entries) && (entries != { }) then
             |                                    ^
          631|             builtins.unsafeGetAttrPos (builtins.head (builtins.attrNames entries)) entries

       … while calling the 'isAttrs' builtin
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/pkgs/build-support/trivial-builders/default.nix:630:15:
          629|         pos =
          630|           if (lib.isAttrs entries) && (entries != { }) then
             |               ^
          631|             builtins.unsafeGetAttrPos (builtins.head (builtins.attrNames entries)) entries

       … from call site
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/nixos/modules/security/apparmor.nix:148:10:
          147|       }) enabledPolicies
          148|       ++ lib.mapAttrsToList (name: path: { inherit name path; }) cfg.includes
             |          ^
          149|     );

       … while calling 'mapAttrsToList'
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/attrsets.nix:1084:23:
         1083|   */
         1084|   mapAttrsToList = f: attrs: attrValues (mapAttrs f attrs);
             |                       ^
         1085|

       … while calling the 'attrValues' builtin
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/attrsets.nix:1084:30:
         1083|   */
         1084|   mapAttrsToList = f: attrs: attrValues (mapAttrs f attrs);
             |                              ^
         1085|

       … while calling the 'mapAttrs' builtin
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/attrsets.nix:1084:42:
         1083|   */
         1084|   mapAttrsToList = f: attrs: attrValues (mapAttrs f attrs);
             |                                          ^
         1085|

       … from call site
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/nixos/modules/security/apparmor.nix:148:66:
          147|       }) enabledPolicies
          148|       ++ lib.mapAttrsToList (name: path: { inherit name path; }) cfg.includes
             |                                                                  ^
          149|     );

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/attrsets.nix:1187:17:
         1186|         mapAttrs (
         1187|           name: value:
             |                 ^
         1188|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/attrsets.nix:1188:85:
         1187|           name: value:
         1188|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1189|         );

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/modules.nix:283:71:
          282|           # For definitions that have an associated option
          283|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          284|

       … while evaluating the attribute 'value'
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/modules.nix:1166:7:
         1165|     // {
         1166|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1167|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `security.apparmor.includes':

       … while calling the 'mapAttrs' builtin
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/modules.nix:1157:35:
         1156|       # yield a value computed from the definitions
         1157|       value = if opt ? apply then opt.apply res.mergedValue else res.mergedValue;
             |                                   ^
         1158|

       … while evaluating the attribute 'mergedValue'
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/modules.nix:1263:5:
         1262|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1263|     mergedValue =
             |     ^
         1264|       if isDefined then

       … while evaluating the attribute 'value'
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/types.nix:882:13:
          881|             headError = checkDefsForError check loc defs;
          882|             value = mapAttrs (
             |             ^
          883|               n: v:

       … while calling the 'mapAttrs' builtin
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/types.nix:882:21:
          881|             headError = checkDefsForError check loc defs;
          882|             value = mapAttrs (
             |                     ^
          883|               n: v:

       … from call site
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/types.nix:876:17:
          875|                 # Meaning it is less lazy
          876|                 filterAttrs (n: v: v.optionalValue ? value) (
             |                 ^
          877|                   zipAttrsWith (name: defs: mergeDefinitions (loc ++ [ name ]) elemType defs) (pushPositions defs)

       … while calling 'filterAttrs'
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/attrsets.nix:662:23:
          661|   */
          662|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                       ^
          663|

       … while calling the 'removeAttrs' builtin
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/attrsets.nix:662:28:
          661|   */
          662|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                            ^
          663|

       … while calling the 'filter' builtin
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/attrsets.nix:662:45:
          661|   */
          662|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                             ^
          663|

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/attrsets.nix:662:53:
          661|   */
          662|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                     ^
          663|

       … in the argument of the not operator
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/attrsets.nix:662:60:
          661|   */
          662|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                            ^
          663|

       … from call site
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/attrsets.nix:662:60:
          661|   */
          662|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                            ^
          663|

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/types.nix:876:33:
          875|                 # Meaning it is less lazy
          876|                 filterAttrs (n: v: v.optionalValue ? value) (
             |                                 ^
          877|                   zipAttrsWith (name: defs: mergeDefinitions (loc ++ [ name ]) elemType defs) (pushPositions defs)

       … while evaluating the attribute 'optionalValue'
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/modules.nix:1329:5:
         1328|
         1329|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |     ^
         1330|   };

       … while evaluating a branch condition
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/modules.nix:1329:21:
         1328|
         1329|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |                     ^
         1330|   };

       … while evaluating a branch condition
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/modules.nix:1240:7:
         1239|       # above are lazy and thus never forced on this branch.
         1240|       if
             |       ^
         1241|         length defs == 1

       … in the right operand of the AND (&&) operator
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/modules.nix:1242:9:
         1241|         length defs == 1
         1242|         && (
             |         ^
         1243|           let

       … while evaluating definitions from `/nix/store/75bkaivfbwq3x8cs7155hag7hs1chjcx-source/nixos/modules/security/pam.nix':

       … in the argument of the not operator
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/modules.nix:1247:31:
         1246|           addErrorContext "while evaluating definitions from `${d.file}':" (
         1247|             !(isAttrs d.value && d.value ? _type)
             |                               ^
         1248|           )

       … in the left operand of the AND (&&) operator
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/modules.nix:1247:31:
         1246|           addErrorContext "while evaluating definitions from `${d.file}':" (
         1247|             !(isAttrs d.value && d.value ? _type)
             |                               ^
         1248|           )

       … while calling the 'isAttrs' builtin
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/modules.nix:1247:15:
         1246|           addErrorContext "while evaluating definitions from `${d.file}':" (
         1247|             !(isAttrs d.value && d.value ? _type)
             |               ^
         1248|           )

       … while evaluating the attribute 'value'
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/types.nix:823:11:
          822|           inherit (def) file;
          823|           value = v;
             |           ^
          824|         }) def.value

       … while calling the 'foldl'' builtin
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/nixos/modules/security/pam.nix:2633:9:
         2632|         with lib;
         2633|         pipe enabledServices [
             |         ^
         2634|           lib.attrValues

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/trivial.nix:150:30:
          149|   */
          150|   pipe = builtins.foldl' (x: f: f x);
             |                              ^
          151|

       … while calling the 'foldl'' builtin
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/trivial.nix:150:33:
          149|   */
          150|   pipe = builtins.foldl' (x: f: f x);
             |                                 ^
          151|

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/lists.nix:1901:25:
         1900|   */
         1901|   unique = foldl' (acc: e: if elem e acc then acc else acc ++ [ e ]) [ ];
             |                         ^
         1902|

       … while evaluating a branch condition
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/lists.nix:1901:28:
         1900|   */
         1901|   unique = foldl' (acc: e: if elem e acc then acc else acc ++ [ e ]) [ ];
             |                            ^
         1902|

       … while calling the 'elem' builtin
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/lists.nix:1901:31:
         1900|   */
         1901|   unique = foldl' (acc: e: if elem e acc then acc else acc ++ [ e ]) [ ];
             |                               ^
         1902|

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/nixos/modules/security/pam.nix:2648:13:
         2647|           (map (
         2648|             modulePath:
             |             ^
         2649|             lib.throwIfNot (lib.hasPrefix "/" modulePath)

       … from call site
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/nixos/modules/security/pam.nix:2649:13:
         2648|             modulePath:
         2649|             lib.throwIfNot (lib.hasPrefix "/" modulePath)
             |             ^
         2650|               ''non-absolute PAM modulePath "${modulePath}" is unsupported by apparmor''

       … while calling 'throwIfNot'
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/trivial.nix:980:22:
          979|   */
          980|   throwIfNot = cond: msg: if cond then x: x else throw msg;
             |                      ^
          981|

       … while calling the 'throw' builtin
         at «github:nixos/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMRT3xnWyqtHBRUBuO1gFzjI%3D»/lib/trivial.nix:980:50:
          979|   */
          980|   throwIfNot = cond: msg: if cond then x: x else throw msg;
             |                                                  ^
          981|

       error: non-absolute PAM modulePath "pam_nologin.so" is unsupported by apparmor
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."PC".config.system.build.toplevel' --no-link --show-trace' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.22, NixOS, 26.05 (Yarara), 26.05.20260414.4bd9165`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/0d1kf07ph2ply64i1y247f9q2an9cw00-source`


### Notify maintainers

@ju1m @thoughtpolice @LordGrimmauld

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513970
