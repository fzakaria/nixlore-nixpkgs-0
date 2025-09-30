From: "MartenBE" <MartenBE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_vagrant_2.4.8_=E2=86=92_2.4.9?=
Date: Tue, 30 Sep 2025 05:32:59 +0000
Message-ID: <443778.c3350041640@nixpkgs.nixlore.dev>
In-Reply-To: <443778@nixpkgs.nixlore.dev>
References: <443778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443778#issuecomment-3350041640
X-GitHub-Login: MartenBE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vagrant gives some errors:
```
sudo nixos-rebuild switch --flake "${HOME}/.nixos#$(hostname)" --show-trace
building the system configuration...
error:
       … while calling anonymous lambda
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/attrsets.nix:1696:14:
         1695|         zipAttrsWith (
         1696|           n: values:
             |              ^
         1697|           let

       … while calling the 'head' builtin
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/attrsets.nix:1701:13:
         1700|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1701|             head values
             |             ^
         1702|           else

       … while calling anonymous lambda
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/attrsets.nix:1193:17:
         1192|         mapAttrs (
         1193|           name: value:
             |                 ^
         1194|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/attrsets.nix:1194:85:
         1193|           name: value:
         1194|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1195|         );

       … while calling anonymous lambda
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1166:5:
         1165|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1166|     mergedValue =
             |     ^
         1167|       if isDefined then

       … while evaluating a branch condition
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1167:7:
         1166|     mergedValue =
         1167|       if isDefined then
             |       ^
         1168|         if type.merge ? v2 then

       … while evaluating the attribute 'values'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1160:9:
         1159|       {
         1160|         values = defsSorted;
             |         ^
         1161|         inherit (defsFiltered) highestPrio;

       … while evaluating a branch condition
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1154:11:
         1153|           # Avoid sorting if we don't have to.
         1154|           if any (def: def.value._type or "" == "order") defsFiltered.values then
             |           ^
         1155|             sortProperties defsFiltered.values

       … while calling the 'any' builtin
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1154:14:
         1153|           # Avoid sorting if we don't have to.
         1154|           if any (def: def.value._type or "" == "order") defsFiltered.values then
             |              ^
         1155|             sortProperties defsFiltered.values

       … while evaluating the attribute 'values'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1331:7:
         1330|     {
         1331|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |       ^
         1332|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1331:16:
         1330|     {
         1331|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |                ^
         1332|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1134:26:
         1133|         # Process mkMerge and mkIf properties.
         1134|         defsNormalized = concatMap (
             |                          ^
         1135|           m:

       … while calling anonymous lambda
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1135:11:
         1134|         defsNormalized = concatMap (
         1135|           m:
             |           ^
         1136|           map (

       … while calling the 'map' builtin
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1136:11:
         1135|           m:
         1136|           map (
             |           ^
         1137|             value:

       … while evaluating definitions from `/nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/nixos/modules/system/activation/top-level.nix':

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1145:80:
         1144|               }
         1145|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1146|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1282:5:
         1281|   dischargeProperties =
         1282|     def:
             |     ^
         1283|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1283:5:
         1282|     def:
         1283|     if def._type or "" == "merge" then
             |     ^
         1284|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:805:21:
          804|             inherit (module) file;
          805|             inherit value;
             |                     ^
          806|           }) module.config

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/nixos/modules/system/activation/top-level.nix:83:26:
           82|   # Handle assertions and warnings
           83|   baseSystemAssertWarn = lib.asserts.checkAssertWarn config.assertions config.warnings baseSystem;
             |                          ^
           84|

       … while calling 'checkAssertWarn'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/asserts.nix:193:27:
          192|   checkAssertWarn =
          193|     assertions: warnings: val:
             |                           ^
          194|     let

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/asserts.nix:200:7:
          199|     else
          200|       showWarnings warnings val;
             |       ^
          201|

       … while calling 'showWarnings'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/trivial.nix:982:28:
          981|
          982|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                            ^
          983|

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/trivial.nix:982:33:
          981|
          982|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                                 ^
          983|

       … while calling 'foldr'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/lists.nix:139:14:
          138|   foldr =
          139|     op: nul: list:
             |              ^
          140|     let

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/lists.nix:144:5:
          143|     in
          144|     fold' 0;
             |     ^
          145|

       … while calling 'fold''
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/lists.nix:142:15:
          141|       len = length list;
          142|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));
             |               ^
          143|     in

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/nixos/modules/system/activation/top-level.nix:65:16:
           64|   # makes it bootable. See `activatable-system.nix`.
           65|   baseSystem = pkgs.stdenvNoCC.mkDerivation (
             |                ^
           66|     {

       … while calling 'mkDerivation'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/stdenv/generic/make-derivation.nix:66:18:
           65|   */
           66|   mkDerivation = fnOrAttrs: makeDerivationExtensible (toFunction fnOrAttrs);
             |                  ^
           67|

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/stdenv/generic/make-derivation.nix:66:29:
           65|   */
           66|   mkDerivation = fnOrAttrs: makeDerivationExtensible (toFunction fnOrAttrs);
             |                             ^
           67|

       … while calling 'makeDerivationExtensible'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/stdenv/generic/make-derivation.nix:77:5:
           76|   makeDerivationExtensible =
           77|     rattrs:
             |     ^
           78|     let

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/stdenv/generic/make-derivation.nix:138:22:
          137|
          138|       finalPackage = mkDerivationSimple overrideAttrs args;
             |                      ^
          139|

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/stdenv/generic/make-derivation.nix:66:55:
           65|   */
           66|   mkDerivation = fnOrAttrs: makeDerivationExtensible (toFunction fnOrAttrs);
             |                                                       ^
           67|

       … while calling 'toFunction'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/trivial.nix:1120:16:
         1119|   */
         1120|   toFunction = v: if isFunction v then v else k: v;
             |                ^
         1121|

       … while evaluating a branch condition
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/trivial.nix:1120:19:
         1119|   */
         1120|   toFunction = v: if isFunction v then v else k: v;
             |                   ^
         1121|

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/trivial.nix:1120:22:
         1119|   */
         1120|   toFunction = v: if isFunction v then v else k: v;
             |                      ^
         1121|

       … while calling 'isFunction'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/trivial.nix:1043:16:
         1042|   */
         1043|   isFunction = f: builtins.isFunction f || (f ? __functor && isFunction (f.__functor f));
             |                ^
         1044|

       … in the left operand of the OR (||) operator
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/trivial.nix:1043:41:
         1042|   */
         1043|   isFunction = f: builtins.isFunction f || (f ? __functor && isFunction (f.__functor f));
             |                                         ^
         1044|

       … while calling the 'isFunction' builtin
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/trivial.nix:1043:19:
         1042|   */
         1043|   isFunction = f: builtins.isFunction f || (f ? __functor && isFunction (f.__functor f));
             |                   ^
         1044|

       … in the right operand of the update (//) operator
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/nixos/modules/system/activation/top-level.nix:79:5:
           78|     }
           79|     // config.system.systemBuilderArgs
             |     ^
           80|   );

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/nixos/modules/system/activation/top-level.nix:79:8:
           78|     }
           79|     // config.system.systemBuilderArgs
             |        ^
           80|   );

       … while calling anonymous lambda
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/attrsets.nix:1193:17:
         1192|         mapAttrs (
         1193|           name: value:
             |                 ^
         1194|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/attrsets.nix:1194:85:
         1193|           name: value:
         1194|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1195|         );

       … while calling anonymous lambda
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1166:5:
         1165|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1166|     mergedValue =
             |     ^
         1167|       if isDefined then

       … while evaluating the attribute 'value'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/types.nix:847:17:
          846|                 headError = checkDefsForError check loc defs;
          847|                 value = mapAttrs (
             |                 ^
          848|                   n: v:

       … while calling the 'mapAttrs' builtin
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/types.nix:847:25:
          846|                 headError = checkDefsForError check loc defs;
          847|                 value = mapAttrs (
             |                         ^
          848|                   n: v:

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/types.nix:841:21:
          840|                     # Meaning it is less lazy
          841|                     filterAttrs (n: v: v.optionalValue ? value) (
             |                     ^
          842|                       zipAttrsWith (name: defs: mergeDefinitions (loc ++ [ name ]) elemType defs) (pushPositions defs)

       … while calling 'filterAttrs'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/attrsets.nix:668:23:
          667|   */
          668|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                       ^
          669|

       … while calling the 'removeAttrs' builtin
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/attrsets.nix:668:28:
          667|   */
          668|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                            ^
          669|

       … while calling the 'filter' builtin
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/attrsets.nix:668:45:
          667|   */
          668|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                             ^
          669|

       … while calling anonymous lambda
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/attrsets.nix:668:53:
          667|   */
          668|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                     ^
          669|

       … in the argument of the not operator
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/attrsets.nix:668:60:
          667|   */
          668|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                            ^
          669|

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/attrsets.nix:668:60:
          667|   */
          668|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                            ^
          669|

       … while calling anonymous lambda
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/types.nix:841:37:
          840|                     # Meaning it is less lazy
          841|                     filterAttrs (n: v: v.optionalValue ? value) (
             |                                     ^
          842|                       zipAttrsWith (name: defs: mergeDefinitions (loc ++ [ name ]) elemType defs) (pushPositions defs)

       … while evaluating the attribute 'optionalValue'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1227:5:
         1226|
         1227|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |     ^
         1228|   };

       … while evaluating a branch condition
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1227:21:
         1226|
         1227|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |                     ^
         1228|   };

       (8 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/nixos/modules/system/activation/activatable-system.nix':

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1145:80:
         1144|               }
         1145|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1146|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1282:5:
         1281|   dischargeProperties =
         1282|     def:
             |     ^
         1283|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1283:5:
         1282|     def:
         1283|     if def._type or "" == "merge" then
             |     ^
         1284|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/types.nix:791:15:
          790|               inherit (def) file;
          791|               value = v;
             |               ^
          792|             }) def.value

       … while evaluating the attribute 'system.activationScripts.script'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/nixos/modules/system/activation/activation-script.nix:172:11:
          171|         // {
          172|           script = systemActivationScript set false;
             |           ^
          173|         };

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/nixos/modules/system/activation/activation-script.nix:172:20:
          171|         // {
          172|           script = systemActivationScript set false;
             |                    ^
          173|         };

       … while calling 'systemActivationScript'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/nixos/modules/system/activation/activation-script.nix:30:10:
           29|   systemActivationScript =
           30|     set: onlyDry:
             |          ^
           31|     let

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/nixos/modules/system/activation/activation-script.nix:71:9:
           70|
           71|       ${textClosureMap id (withDrySnippets) (attrNames withDrySnippets)}
             |         ^
           72|

       … while calling 'textClosureMap'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/strings-with-deps.nix:168:20:
          167|   textClosureMap =
          168|     f: predefined: names:
             |                    ^
          169|     concatStringsSep "\n" (map f (textClosureList predefined names));

       … while calling the 'concatStringsSep' builtin
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/strings-with-deps.nix:169:5:
          168|     f: predefined: names:
          169|     concatStringsSep "\n" (map f (textClosureList predefined names));
             |     ^
          170|

       … while calling 'id'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/trivial.nix:40:8:
           39|   */
           40|   id = x: x;
             |        ^
           41|

       … while evaluating the attribute 'text'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/nixos/modules/system/activation/activation-script.nix:17:7:
           16|     // {
           17|       text = ''
             |       ^
           18|         #### Activation script snippet ${a}:

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/nixos/modules/system/activation/activation-script.nix:20:11:
           19|         _localstatus=0
           20|         ${v.text}
             |           ^
           21|

       … while calling anonymous lambda
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/attrsets.nix:1193:17:
         1192|         mapAttrs (
         1193|           name: value:
             |                 ^
         1194|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/attrsets.nix:1194:85:
         1193|           name: value:
         1194|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1195|         );

       … while calling anonymous lambda
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.activationScripts.etc.text':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/nixos/modules/system/etc/etc-activation.nix':

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1145:80:
         1144|               }
         1145|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1146|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1282:5:
         1281|   dischargeProperties =
         1282|     def:
             |     ^
         1283|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1283:5:
         1282|     def:
         1283|     if def._type or "" == "merge" then
             |     ^
         1284|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:805:21:
          804|             inherit (module) file;
          805|             inherit value;
             |                     ^
          806|           }) module.config

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/nixos/modules/system/etc/etc-activation.nix:19:9:
           18|         "specialfs"
           19|       ] config.system.build.etcActivationCommands;
             |         ^
           20|     }

       … while calling anonymous lambda
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/attrsets.nix:1696:14:
         1695|         zipAttrsWith (
         1696|           n: values:
             |              ^
         1697|           let

       … while calling the 'head' builtin
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/attrsets.nix:1701:13:
         1700|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1701|             head values
             |             ^
         1702|           else

       … while calling anonymous lambda
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/types.nix:848:22:
          847|                 value = mapAttrs (
          848|                   n: v:
             |                      ^
          849|                   if lazy then

       … while evaluating the attribute 'optionalValue.value'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1227:5:
         1226|
         1227|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |     ^
         1228|   };

       (9 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/nixos/modules/system/etc/etc.nix':

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1145:80:
         1144|               }
         1145|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1146|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1282:5:
         1281|   dischargeProperties =
         1282|     def:
             |     ^
         1283|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1283:5:
         1282|     def:
         1283|     if def._type or "" == "merge" then
             |     ^
         1284|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/types.nix:791:15:
          790|               inherit (def) file;
          791|               value = v;
             |               ^
          792|             }) def.value

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/attrsets.nix:294:73:
          293|       len = length attrPath;
          294|       atDepth = n: if n == len then value else { ${elemAt attrPath n} = atDepth (n + 1); };
             |                                                                         ^
          295|     in

       … while calling 'atDepth'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/attrsets.nix:294:17:
          293|       len = length attrPath;
          294|       atDepth = n: if n == len then value else { ${elemAt attrPath n} = atDepth (n + 1); };
             |                 ^
          295|     in

       … while evaluating the attribute 'value'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:805:21:
          804|             inherit (module) file;
          805|             inherit value;
             |                     ^
          806|           }) module.config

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

       … while evaluating derivation 'etc'
         whose name attribute is located at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/stdenv/generic/make-derivation.nix:539:13

       … while evaluating attribute 'buildCommand' of derivation 'etc'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/nixos/modules/system/etc/etc.nix:56:11:
           55|         mkdir -p "$out/etc"
           56|         ${lib.concatMapStringsSep "\n" (
             |           ^
           57|           etcEntry:

       … while calling 'concatMapStringsSep'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/strings.nix:231:13:
          230|   concatMapStringsSep =
          231|     sep: f: list:
             |             ^
          232|     concatStringsSep sep (map f list);

       … while calling the 'concatStringsSep' builtin
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/strings.nix:232:5:
          231|     sep: f: list:
          232|     concatStringsSep sep (map f list);
             |     ^
          233|

       … while calling anonymous lambda
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/nixos/modules/system/etc/etc.nix:57:11:
           56|         ${lib.concatMapStringsSep "\n" (
           57|           etcEntry:
             |           ^
           58|           lib.escapeShellArgs [

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/nixos/modules/system/etc/etc.nix:58:11:
           57|           etcEntry:
           58|           lib.escapeShellArgs [
             |           ^
           59|             "makeEtcEntry"

       … while calling 'concatMapStringsSep'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/strings.nix:231:13:
          230|   concatMapStringsSep =
          231|     sep: f: list:
             |             ^
          232|     concatStringsSep sep (map f list);

       … while calling the 'concatStringsSep' builtin
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/strings.nix:232:5:
          231|     sep: f: list:
          232|     concatStringsSep sep (map f list);
             |     ^
          233|

       … while calling 'escapeShellArg'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/strings.nix:1171:5:
         1170|   escapeShellArg =
         1171|     arg:
             |     ^
         1172|     let

       … while evaluating a branch condition
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/strings.nix:1175:5:
         1174|     in
         1175|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |     ^
         1176|       "'${replaceString "'" "'\\''" string}'"

       … while calling the 'match' builtin
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/strings.nix:1175:8:
         1174|     in
         1175|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |        ^
         1176|       "'${replaceString "'" "'\\''" string}'"

       … while evaluating the second argument passed to builtins.match

       … while calling the 'toString' builtin
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/strings.nix:1173:16:
         1172|     let
         1173|       string = toString arg;
             |                ^
         1174|     in

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/nixos/modules/system/etc/etc.nix:61:16:
           60|             # Force local source paths to be added to the store
           61|             "${etcEntry.source}"
             |                ^
           62|             etcEntry.target

       … while calling anonymous lambda
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/attrsets.nix:1193:17:
         1192|         mapAttrs (
         1193|           name: value:
             |                 ^
         1194|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/attrsets.nix:1194:85:
         1193|           name: value:
         1194|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1195|         );

       … while calling anonymous lambda
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `environment.etc."profiles/per-user/martijn".source':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1166:5:
         1165|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1166|     mergedValue =
             |     ^
         1167|       if isDefined then

       … while evaluating a branch condition
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1175:14:
         1174|             checkedAndMerged.value
         1175|         else if all (def: type.check def.value) defsFinal then
             |              ^
         1176|           type.merge loc defsFinal

       … while calling the 'all' builtin
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1175:17:
         1174|             checkedAndMerged.value
         1175|         else if all (def: type.check def.value) defsFinal then
             |                 ^
         1176|           type.merge loc defsFinal

       … while calling anonymous lambda
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1175:22:
         1174|             checkedAndMerged.value
         1175|         else if all (def: type.check def.value) defsFinal then
             |                      ^
         1176|           type.merge loc defsFinal

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/modules.nix:1175:27:
         1174|             checkedAndMerged.value
         1175|         else if all (def: type.check def.value) defsFinal then
             |                           ^
         1176|           type.merge loc defsFinal

       … while calling 'check'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/types.nix:686:15:
          685|             check =
          686|               x:
             |               ^
          687|               let

       … in the right operand of the AND (&&) operator
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/types.nix:703:15:
          702|               && (inStore == null || inStore == isInStore)
          703|               && (absolute == null || absolute == isAbsolute);
             |               ^
          704|           };

       … in the right operand of the OR (||) operator
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/types.nix:703:36:
          702|               && (inStore == null || inStore == isInStore)
          703|               && (absolute == null || absolute == isAbsolute);
             |                                    ^
          704|           };

       … while calling the 'substring' builtin
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/types.nix:696:30:
          695|                 );
          696|                 isAbsolute = builtins.substring 0 1 (toString x) == "/";
             |                              ^
          697|                 isExpectedType = (

       … while calling the 'toString' builtin
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/types.nix:696:54:
          695|                 );
          696|                 isAbsolute = builtins.substring 0 1 (toString x) == "/";
             |                                                      ^
          697|                 isExpectedType = (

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

       … while evaluating derivation 'user-environment'
         whose name attribute is located at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/stdenv/generic/make-derivation.nix:539:13

       … while evaluating attribute 'passAsFile' of derivation 'user-environment'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/build-support/trivial-builders/default.nix:81:9:
           80|         inherit buildCommand name;
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);
             |         ^
           82|       }

       … while evaluating the attribute 'passAsFile'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/build-support/buildenv/default.nix:113:9:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |         ^
          114|       }

       … while evaluating a branch condition
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/build-support/buildenv/default.nix:113:22:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                      ^
          114|       }

       … in the argument of the not operator
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/build-support/buildenv/default.nix:113:52:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                                                    ^
          114|       }

       … while calling the 'lessThan' builtin
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/build-support/buildenv/default.nix:113:52:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                                                    ^
          114|       }

       … while calling the 'stringLength' builtin
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/build-support/buildenv/default.nix:113:25:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                         ^
          114|       }

       … while calling the 'toJSON' builtin
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/build-support/buildenv/default.nix:108:16:
          107|           ;
          108|         pkgs = builtins.toJSON chosenOutputs;
             |                ^
          109|         extraPathsFrom = lib.optional includeClosures (writeClosure pathsForClosure);

       … while evaluating list element at index 31

       … while evaluating attribute 'paths'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/build-support/buildenv/default.nix:68:7:
           67|     chosenOutputs = map (drv: {
           68|       paths =
             |       ^
           69|         # First add the usual output(s): respect if user has chosen explicitly,

       … while evaluating list element at index 0
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/build-support/buildenv/default.nix:68:7:
           67|     chosenOutputs = map (drv: {
           68|       paths =
             |       ^
           69|         # First add the usual output(s): respect if user has chosen explicitly,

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

       … while evaluating derivation 'vagrant-2.4.9'
         whose name attribute is located at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/stdenv/generic/make-derivation.nix:539:13

       … while evaluating attribute 'postInstall' of derivation 'vagrant-2.4.9'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/by-name/va/vagrant/package.nix:94:3:
           93|   #   - qemu: Make 'qemu-img' available for 'vagrant package'
           94|   postInstall =
             |   ^
           95|     let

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

       … while evaluating derivation 'vagrant-2.4.9'
         whose name attribute is located at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/stdenv/generic/make-derivation.nix:539:13

       … while evaluating attribute 'postBuild' of derivation 'vagrant-2.4.9'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/build-support/buildenv/default.nix:104:11:
          103|           extraPrefix
          104|           postBuild
             |           ^
          105|           nativeBuildInputs

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/development/ruby-modules/bundler-env/default.nix:78:9:
           77|       postBuild =
           78|         genStubsScript {
             |         ^
           79|           inherit

       … while calling 'genStubsScript'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/development/ruby-modules/bundled-common/functions.nix:87:5:
           86|   genStubsScript =
           87|     {
             |     ^
           88|       lib,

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

       … while evaluating derivation 'gemfile-and-lockfile'
         whose name attribute is located at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/stdenv/generic/make-derivation.nix:539:13

       … while evaluating attribute 'buildCommand' of derivation 'gemfile-and-lockfile'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/development/ruby-modules/bundled-common/default.nix:119:7:
          118|     mkdir -p $out
          119|     ${maybeCopyAll mainGemName}
             |       ^
          120|     cp ${gemFiles.gemfile} $out/Gemfile || ls -l $out/Gemfile

       … while calling 'maybeCopyAll'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/development/ruby-modules/bundled-common/default.nix:106:5:
          105|   maybeCopyAll =
          106|     pkgname:
             |     ^
          107|     lib.optionalString (pkgname != null) (

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/development/ruby-modules/bundled-common/default.nix:107:5:
          106|     pkgname:
          107|     lib.optionalString (pkgname != null) (
             |     ^
          108|       let

       … while calling 'optionalString'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/strings.nix:736:26:
          735|   */
          736|   optionalString = cond: string: if cond then string else "";
             |                          ^
          737|

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/development/ruby-modules/bundled-common/default.nix:111:7:
          110|       in
          111|       copyIfBundledByPath mainGem
             |       ^
          112|     );

       … while calling 'copyIfBundledByPath'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/development/ruby-modules/bundled-common/default.nix:95:5:
           94|   copyIfBundledByPath =
           95|     {
             |     ^
           96|       bundledByPath ? false,

       … from call site
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/development/ruby-modules/bundled-common/default.nix:99:6:
           98|     }:
           99|     (lib.optionalString bundledByPath (
             |      ^
          100|       assert gemFiles.gemdir != null;

       … while calling 'optionalString'
         at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/lib/strings.nix:736:26:
          735|   */
          736|   optionalString = cond: string: if cond then string else "";
             |                          ^
          737|

       error: assertion '((gemFiles).gemdir != null)' failed
       at /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source/pkgs/development/ruby-modules/bundled-common/default.nix:100:7:
           99|     (lib.optionalString bundledByPath (
          100|       assert gemFiles.gemdir != null;
             |       ^
          101|       "cp -a ${gemFiles.gemdir}/* $out/"
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/martijn/.nixos#nixosConfigurations."bieste".config.system.build.toplevel' --show-trace --no-link' returned non-zero exit status 1.
```
@iljod @SuperSandro2000 can you reproduce this or is it my setup? The error dissapears when I comment out vagrant in my nix packages.
