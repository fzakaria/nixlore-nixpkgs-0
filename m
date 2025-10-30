From: "alexander-drabik" <alexander-drabik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cudart-12.8.90.drv
Date: Thu, 30 Oct 2025 07:28:16 +0000
Message-ID: <456928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456928
X-GitHub-Login: alexander-drabik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

I didn't really change anything, I just have a package using cuda (davinci-resolve), which has worked previously. I also have nixpkgs.config.cudaSupport = true;
I have my configuration set up on flake

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error:
       … while calling anonymous lambda
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/attrsets.nix:1691:14:
         1690|         zipAttrsWith (
         1691|           n: values:
             |              ^
         1692|           let

       … while calling the 'head' builtin
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/attrsets.nix:1696:13:
         1695|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1696|             head values
             |             ^
         1697|           else

       … while calling anonymous lambda
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1166:5:
         1165|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1166|     mergedValue =
             |     ^
         1167|       if isDefined then

       … while evaluating a branch condition
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1167:7:
         1166|     mergedValue =
         1167|       if isDefined then
             |       ^
         1168|         if type.merge ? v2 then

       … while evaluating the attribute 'values'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1160:9:
         1159|       {
         1160|         values = defsSorted;
             |         ^
         1161|         inherit (defsFiltered) highestPrio;

       … while evaluating a branch condition
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1154:11:
         1153|           # Avoid sorting if we don't have to.
         1154|           if any (def: def.value._type or "" == "order") defsFiltered.values then
             |           ^
         1155|             sortProperties defsFiltered.values

       … while calling the 'any' builtin
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1154:14:
         1153|           # Avoid sorting if we don't have to.
         1154|           if any (def: def.value._type or "" == "order") defsFiltered.values then
             |              ^
         1155|             sortProperties defsFiltered.values

       … while evaluating the attribute 'values'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1331:7:
         1330|     {
         1331|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |       ^
         1332|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1331:16:
         1330|     {
         1331|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |                ^
         1332|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1134:26:
         1133|         # Process mkMerge and mkIf properties.
         1134|         defsNormalized = concatMap (
             |                          ^
         1135|           m:

       … while calling anonymous lambda
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1135:11:
         1134|         defsNormalized = concatMap (
         1135|           m:
             |           ^
         1136|           map (

       … while calling the 'map' builtin
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1136:11:
         1135|           m:
         1136|           map (
             |           ^
         1137|             value:

       … while evaluating definitions from `/nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/nixos/modules/system/activation/top-level.nix':

       … from call site
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1145:80:
         1144|               }
         1145|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1146|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1282:5:
         1281|   dischargeProperties =
         1282|     def:
             |     ^
         1283|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1283:5:
         1282|     def:
         1283|     if def._type or "" == "merge" then
             |     ^
         1284|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:805:21:
          804|             inherit (module) file;
          805|             inherit value;
             |                     ^
          806|           }) module.config

       … from call site
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/nixos/modules/system/activation/top-level.nix:83:26:
           82|   # Handle assertions and warnings
           83|   baseSystemAssertWarn = lib.asserts.checkAssertWarn config.assertions config.warnings baseSystem;
             |                          ^
           84|

       … while calling 'checkAssertWarn'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/asserts.nix:193:27:
          192|   checkAssertWarn =
          193|     assertions: warnings: val:
             |                           ^
          194|     let

       … from call site
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/asserts.nix:200:7:
          199|     else
          200|       showWarnings warnings val;
             |       ^
          201|

       … while calling 'showWarnings'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/trivial.nix:982:28:
          981|
          982|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                            ^
          983|

       … from call site
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/trivial.nix:982:33:
          981|
          982|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                                 ^
          983|

       … while calling 'foldr'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/lists.nix:139:14:
          138|   foldr =
          139|     op: nul: list:
             |              ^
          140|     let

       … from call site
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/lists.nix:144:5:
          143|     in
          144|     fold' 0;
             |     ^
          145|

       … while calling 'fold''
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/lists.nix:142:15:
          141|       len = length list;
          142|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));
             |               ^
          143|     in

       … while evaluating a branch condition
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/lists.nix:142:18:
          141|       len = length list;
          142|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));
             |                  ^
          143|     in

       … while calling the 'length' builtin
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/lists.nix:141:13:
          140|     let
          141|       len = length list;
             |             ^
          142|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));

       … from call site
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/nixos/modules/system/activation/top-level.nix:83:72:
           82|   # Handle assertions and warnings
           83|   baseSystemAssertWarn = lib.asserts.checkAssertWarn config.assertions config.warnings baseSystem;
             |                                                                        ^
           84|

       … while calling anonymous lambda
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `warnings':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/nixos/modules/system/boot/systemd.nix':

       … from call site
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1145:80:
         1144|               }
         1145|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1146|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1282:5:
         1281|   dischargeProperties =
         1282|     def:
             |     ^
         1283|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1283:5:
         1282|     def:
         1283|     if def._type or "" == "merge" then
             |     ^
         1284|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:805:21:
          804|             inherit (module) file;
          805|             inherit value;
             |                     ^
          806|           }) module.config

       … while calling the 'concatLists' builtin
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/nixos/modules/system/boot/systemd.nix:494:7:
          493|       in
          494|       concatLists (
             |       ^
          495|         mapAttrsToList (

       … while calling anonymous lambda
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/nixos/modules/system/boot/systemd.nix:496:17:
          495|         mapAttrsToList (
          496|           name: service:
             |                 ^
          497|           let

       … while calling the 'concatLists' builtin
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/nixos/modules/system/boot/systemd.nix:502:11:
          501|           in
          502|           concatLists [
             |           ^
          503|             (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))

       … from call site
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/nixos/modules/system/boot/systemd.nix:503:14:
          502|           concatLists [
          503|             (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))
             |              ^
          504|               "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'"

       … while calling 'optional'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/lists.nix:777:20:
          776|   */
          777|   optional = cond: elem: if cond then [ elem ] else [ ];
             |                    ^
          778|

       … while evaluating a branch condition
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/lists.nix:777:26:
          776|   */
          777|   optional = cond: elem: if cond then [ elem ] else [ ];
             |                          ^
          778|

       … in the left operand of the AND (&&) operator
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/nixos/modules/system/boot/systemd.nix:503:42:
          502|           concatLists [
          503|             (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))
             |                                          ^
          504|               "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'"

       … from call site
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/nixos/modules/system/boot/systemd.nix:498:20:
          497|           let
          498|             type = service.serviceConfig.Type or "";
             |                    ^
          499|             restart = service.serviceConfig.Restart or "no";

       … while calling anonymous lambda
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `systemd.services.home-manager-alex.serviceConfig':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1166:5:
         1165|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1166|     mergedValue =
             |     ^
         1167|       if isDefined then

       … while evaluating the attribute 'value'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/types.nix:847:17:
          846|                 headError = checkDefsForError check loc defs;
          847|                 value = mapAttrs (
             |                 ^
          848|                   n: v:

       … while calling the 'mapAttrs' builtin
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/types.nix:847:25:
          846|                 headError = checkDefsForError check loc defs;
          847|                 value = mapAttrs (
             |                         ^
          848|                   n: v:

       … from call site
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/types.nix:841:21:
          840|                     # Meaning it is less lazy
          841|                     filterAttrs (n: v: v.optionalValue ? value) (
             |                     ^
          842|                       zipAttrsWith (name: defs: mergeDefinitions (loc ++ [ name ]) elemType defs) (pushPositions defs)

       … while calling 'filterAttrs'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/attrsets.nix:663:23:
          662|   */
          663|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                       ^
          664|

       … while calling the 'removeAttrs' builtin
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/attrsets.nix:663:28:
          662|   */
          663|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                            ^
          664|

       … while calling the 'filter' builtin
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/attrsets.nix:663:45:
          662|   */
          663|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                             ^
          664|

       … while calling anonymous lambda
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/attrsets.nix:663:53:
          662|   */
          663|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                     ^
          664|

       … in the argument of the not operator
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/attrsets.nix:663:60:
          662|   */
          663|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                            ^
          664|

       … from call site
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/attrsets.nix:663:60:
          662|   */
          663|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                            ^
          664|

       … while calling anonymous lambda
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/types.nix:841:37:
          840|                     # Meaning it is less lazy
          841|                     filterAttrs (n: v: v.optionalValue ? value) (
             |                                     ^
          842|                       zipAttrsWith (name: defs: mergeDefinitions (loc ++ [ name ]) elemType defs) (pushPositions defs)

       … while evaluating the attribute 'optionalValue'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1227:5:
         1226|
         1227|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |     ^
         1228|   };

       … while evaluating a branch condition
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1227:21:
         1226|
         1227|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |                     ^
         1228|   };

       (8 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/f9244ams07w6miywgkx5j3aabib1a6yv-source/nixos':

       … from call site
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1145:80:
         1144|               }
         1145|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1146|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1282:5:
         1281|   dischargeProperties =
         1282|     def:
             |     ^
         1283|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1283:5:
         1282|     def:
         1283|     if def._type or "" == "merge" then
             |     ^
         1284|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/types.nix:791:15:
          790|               inherit (def) file;
          791|               value = v;
             |               ^
          792|             }) def.value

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

       … while evaluating derivation 'home-manager-generation'
         whose name attribute is located at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-generation'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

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

       … while evaluating derivation 'home-manager-files'
         whose name attribute is located at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-files'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … while calling the 'concatStringsSep' builtin
         at /nix/store/f9244ams07w6miywgkx5j3aabib1a6yv-source/modules/files.nix:360:13:
          359|           ''
          360|           + lib.concatStrings (
             |             ^
          361|             lib.mapAttrsToList (n: v: ''

       … while calling anonymous lambda
         at /nix/store/f9244ams07w6miywgkx5j3aabib1a6yv-source/modules/files.nix:361:36:
          360|           + lib.concatStrings (
          361|             lib.mapAttrsToList (n: v: ''
             |                                    ^
          362|               insertFile ${

       … from call site
         at /nix/store/f9244ams07w6miywgkx5j3aabib1a6yv-source/modules/files.nix:363:17:
          362|               insertFile ${
          363|                 lib.escapeShellArgs [
             |                 ^
          364|                   (sourceStorePath v)

       … while calling 'concatMapStringsSep'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/strings.nix:261:13:
          260|   concatMapStringsSep =
          261|     sep: f: list:
             |             ^
          262|     concatStringsSep sep (map f list);

       … while calling the 'concatStringsSep' builtin
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/strings.nix:262:5:
          261|     sep: f: list:
          262|     concatStringsSep sep (map f list);
             |     ^
          263|

       … while calling 'escapeShellArg'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/strings.nix:1201:5:
         1200|   escapeShellArg =
         1201|     arg:
             |     ^
         1202|     let

       … while evaluating a branch condition
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/strings.nix:1205:5:
         1204|     in
         1205|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |     ^
         1206|       "'${replaceString "'" "'\\''" string}'"

       … while calling the 'match' builtin
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/strings.nix:1205:8:
         1204|     in
         1205|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |        ^
         1206|       "'${replaceString "'" "'\\''" string}'"

       … while evaluating the second argument passed to builtins.match

       … while calling the 'toString' builtin
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/strings.nix:1203:16:
         1202|     let
         1203|       string = toString arg;
             |                ^
         1204|     in

       … from call site
         at /nix/store/f9244ams07w6miywgkx5j3aabib1a6yv-source/modules/files.nix:364:20:
          363|                 lib.escapeShellArgs [
          364|                   (sourceStorePath v)
             |                    ^
          365|                   v.target

       … while calling 'sourceStorePath'
         at /nix/store/f9244ams07w6miywgkx5j3aabib1a6yv-source/modules/files.nix:20:5:
           19|   sourceStorePath =
           20|     file:
             |     ^
           21|     let

       … while evaluating a branch condition
         at /nix/store/f9244ams07w6miywgkx5j3aabib1a6yv-source/modules/files.nix:25:5:
           24|     in
           25|     if builtins.hasContext sourcePath then
             |     ^
           26|       file.source

       … while calling the 'hasContext' builtin
         at /nix/store/f9244ams07w6miywgkx5j3aabib1a6yv-source/modules/files.nix:25:8:
           24|     in
           25|     if builtins.hasContext sourcePath then
             |        ^
           26|       file.source

       … while evaluating the argument passed to builtins.hasContext

       … while calling the 'toString' builtin
         at /nix/store/f9244ams07w6miywgkx5j3aabib1a6yv-source/modules/files.nix:22:20:
           21|     let
           22|       sourcePath = toString file.source;
             |                    ^
           23|       sourceName = config.lib.strings.storeFileName (baseNameOf sourcePath);

       … from call site
         at /nix/store/f9244ams07w6miywgkx5j3aabib1a6yv-source/modules/files.nix:22:29:
           21|     let
           22|       sourcePath = toString file.source;
             |                             ^
           23|       sourceName = config.lib.strings.storeFileName (baseNameOf sourcePath);

       … while calling anonymous lambda
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `home-manager.users.alex.home.file."/home/alex/.config/fontconfig/conf.d/10-hm-fonts.conf".source':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/f9244ams07w6miywgkx5j3aabib1a6yv-source/modules/files.nix':

       … from call site
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1145:80:
         1144|               }
         1145|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1146|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1282:5:
         1281|   dischargeProperties =
         1282|     def:
             |     ^
         1283|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1286:7:
         1285|     else if def._type or "" == "if" then
         1286|       if isBool def.condition then
             |       ^
         1287|         if def.condition then dischargeProperties def.content else [ ]

       … while calling the 'isBool' builtin
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1286:10:
         1285|     else if def._type or "" == "if" then
         1286|       if isBool def.condition then
             |          ^
         1287|         if def.condition then dischargeProperties def.content else [ ]

       … while evaluating the attribute 'condition'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1442:13:
         1441|     _type = "if";
         1442|     inherit condition content;
             |             ^
         1443|   };

       … from call site
         at /nix/store/f9244ams07w6miywgkx5j3aabib1a6yv-source/modules/lib/file-type.nix:145:28:
          144|             target = mkDefault name;
          145|             source = mkIf (config.text != null) (
             |                            ^
          146|               mkDefault (

       … while calling anonymous lambda
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `home-manager.users.alex.home.file."/home/alex/.config/fontconfig/conf.d/10-hm-fonts.conf".text':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/f9244ams07w6miywgkx5j3aabib1a6yv-source/modules/misc/xdg.nix':

       … from call site
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1145:80:
         1144|               }
         1145|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1146|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1282:5:
         1281|   dischargeProperties =
         1282|     def:
             |     ^
         1283|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1283:5:
         1282|     def:
         1283|     if def._type or "" == "merge" then
             |     ^
         1284|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:805:21:
          804|             inherit (module) file;
          805|             inherit value;
             |                     ^
          806|           }) module.config

       … from call site
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:805:21:
          804|             inherit (module) file;
          805|             inherit value;
             |                     ^
          806|           }) module.config

       … while calling anonymous lambda
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `home-manager.users.alex.xdg.configFile."fontconfig/conf.d/10-hm-fonts.conf".text':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/f9244ams07w6miywgkx5j3aabib1a6yv-source/modules/misc/fontconfig.nix':

       … from call site
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1145:80:
         1144|               }
         1145|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1146|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1282:5:
         1281|   dischargeProperties =
         1282|     def:
             |     ^
         1283|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1283:5:
         1282|     def:
         1283|     if def._type or "" == "merge" then
             |     ^
         1284|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:805:21:
          804|             inherit (module) file;
          805|             inherit value;
             |                     ^
          806|           }) module.config

       … from call site
         at /nix/store/f9244ams07w6miywgkx5j3aabib1a6yv-source/modules/misc/fontconfig.nix:342:33:
          341|       lib.nameValuePair "fontconfig/conf.d/${builtins.toString config.priority}-hm-${config.label}.conf" {
          342|         inherit (config) enable text;
             |                                 ^
          343|         source = lib.mkIf (config.source != null) config.source;

       … while calling anonymous lambda
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `home-manager.users.alex.fonts.fontconfig.configFile.fonts.text':

       (15 duplicate frames omitted)

       … from call site
         at /nix/store/f9244ams07w6miywgkx5j3aabib1a6yv-source/modules/misc/fontconfig.nix:256:18:
          255|           source = null; # Set the source as null explicitly so that it cannot be overwritten by mistake by a user
          256|           text = mkFontconfigConf ''
             |                  ^
          257|             <description>Add fonts in the Nix user profile</description>

       … while calling 'mkFontconfigConf'
         at /nix/store/f9244ams07w6miywgkx5j3aabib1a6yv-source/modules/misc/fontconfig.nix:240:28:
          239|       let
          240|         mkFontconfigConf = conf: ''
             |                            ^
          241|           <?xml version='1.0'?>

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

       … while evaluating derivation 'home-manager-path'
         whose name attribute is located at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'passAsFile' of derivation 'home-manager-path'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/build-support/trivial-builders/default.nix:81:9:
           80|         inherit buildCommand name;
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);
             |         ^
           82|       }

       … while evaluating the attribute 'passAsFile'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/build-support/buildenv/default.nix:113:9:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |         ^
          114|       }

       … while evaluating a branch condition
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/build-support/buildenv/default.nix:113:22:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                      ^
          114|       }

       … in the argument of the not operator
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/build-support/buildenv/default.nix:113:52:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                                                    ^
          114|       }

       … while calling the 'lessThan' builtin
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/build-support/buildenv/default.nix:113:52:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                                                    ^
          114|       }

       … while calling the 'stringLength' builtin
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/build-support/buildenv/default.nix:113:25:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                         ^
          114|       }

       … while calling the 'toJSON' builtin
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/build-support/buildenv/default.nix:108:16:
          107|           ;
          108|         pkgs = builtins.toJSON chosenOutputs;
             |                ^
          109|         extraPathsFrom = lib.optional includeClosures (writeClosure pathsForClosure);

       … while evaluating list element at index 9

       … while evaluating attribute 'paths'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/build-support/buildenv/default.nix:68:7:
           67|     chosenOutputs = map (drv: {
           68|       paths =
             |       ^
           69|         # First add the usual output(s): respect if user has chosen explicitly,

       … while evaluating list element at index 0
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/build-support/buildenv/default.nix:68:7:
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

       … while evaluating derivation 'davinci-resolve-studio-20.2.2'
         whose name attribute is located at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'buildCommand' of derivation 'davinci-resolve-studio-20.2.2'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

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

       … while evaluating derivation 'davinci-resolve-studio-20.2.2-bwrap'
         whose name attribute is located at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'text' of derivation 'davinci-resolve-studio-20.2.2-bwrap'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/build-support/trivial-builders/default.nix:129:13:
          128|           inherit
          129|             text
             |             ^
          130|             executable

       … from call site
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/build-support/build-fhsenv-bubblewrap/default.nix:326:43:
          325|
          326|   bin = writeShellScript "${name}-bwrap" (bwrapCmd {
             |                                           ^
          327|     initArgs = ''"$@"'';

       … while calling 'bwrapCmd'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/build-support/build-fhsenv-bubblewrap/default.nix:175:5:
          174|   bwrapCmd =
          175|     {
             |     ^
          176|       initArgs ? "",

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

       … while evaluating derivation 'davinci-resolve-studio-20.2.2-fhsenv-rootfs'
         whose name attribute is located at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'exportReferencesGraph' of derivation 'davinci-resolve-studio-20.2.2-fhsenv-rootfs'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix:214:9:
          213|         __structuredAttrs = true;
          214|         exportReferencesGraph.graph = lib.concatMap (p: p.paths) allPaths;
             |         ^
          215|         inherit

       … while evaluating attribute 'graph'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix:214:9:
          213|         __structuredAttrs = true;
          214|         exportReferencesGraph.graph = lib.concatMap (p: p.paths) allPaths;
             |         ^
          215|         inherit

       … while evaluating list element at index 56
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix:214:9:
          213|         __structuredAttrs = true;
          214|         exportReferencesGraph.graph = lib.concatMap (p: p.paths) allPaths;
             |         ^
          215|         inherit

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

       … while evaluating derivation 'davinci-resolve-studio-20.2.2'
         whose name attribute is located at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'nativeBuildInputs' of derivation 'davinci-resolve-studio-20.2.2'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/stdenv/generic/make-derivation.nix:593:13:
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

       … while evaluating derivation 'appimage-run'
         whose name attribute is located at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'buildCommand' of derivation 'appimage-run'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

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

       … while evaluating derivation 'appimage-run-init'
         whose name attribute is located at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'text' of derivation 'appimage-run-init'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/build-support/trivial-builders/default.nix:129:13:
          128|           inherit
          129|             text
             |             ^
          130|             executable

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

       … while evaluating derivation 'appimage-run-fhs'
         whose name attribute is located at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'buildCommand' of derivation 'appimage-run-fhs'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/build-support/build-fhsenv-chroot/env.nix:279:3:
          278|   inherit nativeBuildInputs;
          279|   buildCommand = ''
             |   ^
          280|     mkdir -p $out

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

       … while evaluating derivation 'appimage-run-usr-multi'
         whose name attribute is located at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'passAsFile' of derivation 'appimage-run-usr-multi'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/build-support/trivial-builders/default.nix:81:9:
           80|         inherit buildCommand name;
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);
             |         ^
           82|       }

       (6 duplicate frames omitted)

       … while evaluating list element at index 62

       … while evaluating attribute 'paths'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/build-support/buildenv/default.nix:68:7:
           67|     chosenOutputs = map (drv: {
           68|       paths =
             |       ^
           69|         # First add the usual output(s): respect if user has chosen explicitly,

       … while evaluating list element at index 0
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/build-support/buildenv/default.nix:68:7:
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

       … while evaluating derivation 'onetbb-2022.2.0'
         whose name attribute is located at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'buildInputs' of derivation 'onetbb-2022.2.0'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/stdenv/generic/make-derivation.nix:596:13:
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

       … while evaluating derivation 'hwloc-2.12.2'
         whose name attribute is located at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'buildInputs' of derivation 'hwloc-2.12.2'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/stdenv/generic/make-derivation.nix:596:13:
          595|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          596|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          597|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       … in the condition of the assert statement
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/lib/customisation.nix:413:15:
          412|             outPath =
          413|               assert condition;
             |               ^
          414|               drv.${outputName}.outPath;

       … while evaluating the attribute 'handled'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/stdenv/generic/check-meta.nix:749:9:
          748|         # or, alternatively, just output a warning message.
          749|         handled = (
             |         ^
          750|           if valid == "yes" then

       … from call site
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/stdenv/generic/check-meta.nix:753:14:
          752|           else if valid == "no" then
          753|             (handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; })
             |              ^
          754|           else if valid == "warn" then

       … while calling 'handleEvalIssue'
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/stdenv/generic/check-meta.nix:316:5:
          315|     { meta, attrs }:
          316|     {
             |     ^
          317|       reason,

       … while calling the 'throw' builtin
         at /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/stdenv/generic/check-meta.nix:333:5:
          332|     in
          333|     handler msg;
             |     ^
          334|

       error: Package ‘cuda_cudart-12.8.90’ in /nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source/pkgs/development/cuda-modules/generic-builders/manifest.nix:323 is not available on the requested hostPlatform:
         hostPlatform.system = "i686-linux"
         package.meta.platforms = [
           "aarch64-linux"
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [
           "aarch64-linux"
           "x86_64-linux"
         ]
       , refusing to evaluate.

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
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.51, NixOS, 25.11 (Xantusia), 25.11.20251007.c9b6fb7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/cqn6pzzwv7vmwis42mlzxvr1bdm7d1ff-nixpkgs/nixpkgs`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456928
