From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gurk-rs
Date: Mon, 05 Jan 2026 17:52:45 +0000
Message-ID: <477228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477228
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

- Updated the system to the newest version
- Tried to rebuild my system and received a build failure (as seen below)

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/318370140

### Relevant log output

log output (long due to --show-trace)
```console
❯ sudo nixos-rebuild test --flake ~/.config/nixos#pc --show-trace
warning: Git tree '/home/user/.config/nixos' is dirty
building the system configuration...
warning: Git tree '/home/user/.config/nixos' is dirty
error:
       … while calling anonymous lambda
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/attrsets.nix:1691:14:
         1690|         zipAttrsWith (
         1691|           n: values:
             |              ^
         1692|           let

       … while calling the 'head' builtin
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/attrsets.nix:1696:13:
         1695|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1696|             head values
             |             ^
         1697|           else

       … while calling anonymous lambda
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1192:5:
         1191|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1192|     mergedValue =
             |     ^
         1193|       if isDefined then

       … while evaluating a branch condition
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1193:7:
         1192|     mergedValue =
         1193|       if isDefined then
             |       ^
         1194|         if type.merge ? v2 then

       … while evaluating the attribute 'values'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1186:9:
         1185|       {
         1186|         values = defsSorted;
             |         ^
         1187|         inherit (defsFiltered) highestPrio;

       … while evaluating a branch condition
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1180:11:
         1179|           # Avoid sorting if we don't have to.
         1180|           if any (def: def.value._type or "" == "order") defsFiltered.values then
             |           ^
         1181|             sortProperties defsFiltered.values

       … while calling the 'any' builtin
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1180:14:
         1179|           # Avoid sorting if we don't have to.
         1180|           if any (def: def.value._type or "" == "order") defsFiltered.values then
             |              ^
         1181|             sortProperties defsFiltered.values

       … while evaluating the attribute 'values'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1360:7:
         1359|     {
         1360|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |       ^
         1361|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1360:16:
         1359|     {
         1360|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |                ^
         1361|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1160:26:
         1159|         # Process mkMerge and mkIf properties.
         1160|         defsNormalized = concatMap (
             |                          ^
         1161|           m:

       … while calling anonymous lambda
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1161:11:
         1160|         defsNormalized = concatMap (
         1161|           m:
             |           ^
         1162|           map (

       … while calling the 'map' builtin
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1162:11:
         1161|           m:
         1162|           map (
             |           ^
         1163|             value:

       … while evaluating definitions from `/nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/nixos/modules/system/activation/top-level.nix':

       … from call site
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1171:80:
         1170|               }
         1171|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1172|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1311:5:
         1310|   dischargeProperties =
         1311|     def:
             |     ^
         1312|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1312:5:
         1311|     def:
         1312|     if def._type or "" == "merge" then
             |     ^
         1313|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:805:21:
          804|             inherit (module) file;
          805|             inherit value;
             |                     ^
          806|           }) module.config

       … from call site
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/nixos/modules/system/activation/top-level.nix:81:26:
           80|   # Handle assertions and warnings
           81|   baseSystemAssertWarn = lib.asserts.checkAssertWarn config.assertions config.warnings baseSystem;
             |                          ^
           82|

       … while calling 'checkAssertWarn'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/asserts.nix:193:27:
          192|   checkAssertWarn =
          193|     assertions: warnings: val:
             |                           ^
          194|     let

       … from call site
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/asserts.nix:200:7:
          199|     else
          200|       showWarnings warnings val;
             |       ^
          201|

       … while calling 'showWarnings'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/trivial.nix:985:28:
          984|
          985|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                            ^
          986|

       … from call site
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/trivial.nix:985:33:
          984|
          985|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                                 ^
          986|

       … while calling 'foldr'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/lists.nix:138:14:
          137|   foldr =
          138|     op: nul: list:
             |              ^
          139|     let

       … from call site
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/lists.nix:143:5:
          142|     in
          143|     fold' 0;
             |     ^
          144|

       … while calling 'fold''
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/lists.nix:141:15:
          140|       len = length list;
          141|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));
             |               ^
          142|     in

       … while evaluating a branch condition
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/lists.nix:141:18:
          140|       len = length list;
          141|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));
             |                  ^
          142|     in

       … while calling the 'length' builtin
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/lists.nix:140:13:
          139|     let
          140|       len = length list;
             |             ^
          141|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));

       … from call site
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/nixos/modules/system/activation/top-level.nix:81:72:
           80|   # Handle assertions and warnings
           81|   baseSystemAssertWarn = lib.asserts.checkAssertWarn config.assertions config.warnings baseSystem;
             |                                                                        ^
           82|

       … while calling anonymous lambda
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `warnings':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/nixos/modules/system/boot/systemd.nix':

       … from call site
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1171:80:
         1170|               }
         1171|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1172|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1311:5:
         1310|   dischargeProperties =
         1311|     def:
             |     ^
         1312|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1312:5:
         1311|     def:
         1312|     if def._type or "" == "merge" then
             |     ^
         1313|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:805:21:
          804|             inherit (module) file;
          805|             inherit value;
             |                     ^
          806|           }) module.config

       … while calling the 'concatLists' builtin
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/nixos/modules/system/boot/systemd.nix:495:7:
          494|       in
          495|       concatLists (
             |       ^
          496|         mapAttrsToList (

       … while calling anonymous lambda
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/nixos/modules/system/boot/systemd.nix:497:17:
          496|         mapAttrsToList (
          497|           name: service:
             |                 ^
          498|           let

       … while calling the 'concatLists' builtin
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/nixos/modules/system/boot/systemd.nix:503:11:
          502|           in
          503|           concatLists [
             |           ^
          504|             (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))

       … from call site
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/nixos/modules/system/boot/systemd.nix:504:14:
          503|           concatLists [
          504|             (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))
             |              ^
          505|               "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'"

       … while calling 'optional'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/lists.nix:779:20:
          778|   */
          779|   optional = cond: elem: if cond then [ elem ] else [ ];
             |                    ^
          780|

       … while evaluating a branch condition
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/lists.nix:779:26:
          778|   */
          779|   optional = cond: elem: if cond then [ elem ] else [ ];
             |                          ^
          780|

       … in the left operand of the AND (&&) operator
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/nixos/modules/system/boot/systemd.nix:504:42:
          503|           concatLists [
          504|             (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))
             |                                          ^
          505|               "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'"

       … from call site
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/nixos/modules/system/boot/systemd.nix:499:20:
          498|           let
          499|             type = service.serviceConfig.Type or "";
             |                    ^
          500|             restart = service.serviceConfig.Restart or "no";

       … while calling anonymous lambda
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `systemd.services.home-manager-user.serviceConfig':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1192:5:
         1191|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1192|     mergedValue =
             |     ^
         1193|       if isDefined then

       … while evaluating the attribute 'value'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/types.nix:878:17:
          877|                 headError = checkDefsForError check loc defs;
          878|                 value = mapAttrs (
             |                 ^
          879|                   n: v:

       … while calling the 'mapAttrs' builtin
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/types.nix:878:25:
          877|                 headError = checkDefsForError check loc defs;
          878|                 value = mapAttrs (
             |                         ^
          879|                   n: v:

       … from call site
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/types.nix:872:21:
          871|                     # Meaning it is less lazy
          872|                     filterAttrs (n: v: v.optionalValue ? value) (
             |                     ^
          873|                       zipAttrsWith (name: defs: mergeDefinitions (loc ++ [ name ]) elemType defs) (pushPositions defs)

       … while calling 'filterAttrs'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/attrsets.nix:663:23:
          662|   */
          663|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                       ^
          664|

       … while calling the 'removeAttrs' builtin
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/attrsets.nix:663:28:
          662|   */
          663|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                            ^
          664|

       … while calling the 'filter' builtin
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/attrsets.nix:663:45:
          662|   */
          663|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                             ^
          664|

       … while calling anonymous lambda
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/attrsets.nix:663:53:
          662|   */
          663|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                     ^
          664|

       … in the argument of the not operator
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/attrsets.nix:663:60:
          662|   */
          663|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                            ^
          664|

       … from call site
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/attrsets.nix:663:60:
          662|   */
          663|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                            ^
          664|

       … while calling anonymous lambda
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/types.nix:872:37:
          871|                     # Meaning it is less lazy
          872|                     filterAttrs (n: v: v.optionalValue ? value) (
             |                                     ^
          873|                       zipAttrsWith (name: defs: mergeDefinitions (loc ++ [ name ]) elemType defs) (pushPositions defs)

       … while evaluating the attribute 'optionalValue'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1256:5:
         1255|
         1256|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |     ^
         1257|   };

       … while evaluating a branch condition
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1256:21:
         1255|
         1256|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |                     ^
         1257|   };

       (8 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/p985r9xv6wvb2a97a9v48jc1rl3wjpsp-source/nixos':

       … from call site
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1171:80:
         1170|               }
         1171|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1172|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1311:5:
         1310|   dischargeProperties =
         1311|     def:
             |     ^
         1312|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1312:5:
         1311|     def:
         1312|     if def._type or "" == "merge" then
             |     ^
         1313|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/types.nix:819:15:
          818|               inherit (def) file;
          819|               value = v;
             |               ^
          820|             }) def.value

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
         whose name attribute is located at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-generation'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/pkgs/build-support/trivial-builders/default.nix:80:17:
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
         whose name attribute is located at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-files'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … while calling the 'concatStringsSep' builtin
         at /nix/store/p985r9xv6wvb2a97a9v48jc1rl3wjpsp-source/modules/files.nix:365:13:
          364|           ''
          365|           + lib.concatStrings (
             |             ^
          366|             lib.mapAttrsToList (n: v: ''

       … while calling anonymous lambda
         at /nix/store/p985r9xv6wvb2a97a9v48jc1rl3wjpsp-source/modules/files.nix:366:36:
          365|           + lib.concatStrings (
          366|             lib.mapAttrsToList (n: v: ''
             |                                    ^
          367|               insertFile ${

       … from call site
         at /nix/store/p985r9xv6wvb2a97a9v48jc1rl3wjpsp-source/modules/files.nix:368:17:
          367|               insertFile ${
          368|                 lib.escapeShellArgs [
             |                 ^
          369|                   (sourceStorePath v)

       … while calling 'concatMapStringsSep'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/strings.nix:261:13:
          260|   concatMapStringsSep =
          261|     sep: f: list:
             |             ^
          262|     concatStringsSep sep (map f list);

       … while calling the 'concatStringsSep' builtin
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/strings.nix:262:5:
          261|     sep: f: list:
          262|     concatStringsSep sep (map f list);
             |     ^
          263|

       … while calling 'escapeShellArg'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/strings.nix:1201:5:
         1200|   escapeShellArg =
         1201|     arg:
             |     ^
         1202|     let

       … while evaluating a branch condition
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/strings.nix:1205:5:
         1204|     in
         1205|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |     ^
         1206|       "'${replaceString "'" "'\\''" string}'"

       … while calling the 'match' builtin
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/strings.nix:1205:8:
         1204|     in
         1205|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |        ^
         1206|       "'${replaceString "'" "'\\''" string}'"

       … while evaluating the second argument passed to builtins.match

       … while calling the 'toString' builtin
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/strings.nix:1203:16:
         1202|     let
         1203|       string = toString arg;
             |                ^
         1204|     in

       … from call site
         at /nix/store/p985r9xv6wvb2a97a9v48jc1rl3wjpsp-source/modules/files.nix:369:20:
          368|                 lib.escapeShellArgs [
          369|                   (sourceStorePath v)
             |                    ^
          370|                   v.target

       … while calling 'sourceStorePath'
         at /nix/store/p985r9xv6wvb2a97a9v48jc1rl3wjpsp-source/modules/files.nix:20:5:
           19|   sourceStorePath =
           20|     file:
             |     ^
           21|     let

       … while evaluating a branch condition
         at /nix/store/p985r9xv6wvb2a97a9v48jc1rl3wjpsp-source/modules/files.nix:25:5:
           24|     in
           25|     if builtins.hasContext sourcePath then
             |     ^
           26|       file.source

       … while calling the 'hasContext' builtin
         at /nix/store/p985r9xv6wvb2a97a9v48jc1rl3wjpsp-source/modules/files.nix:25:8:
           24|     in
           25|     if builtins.hasContext sourcePath then
             |        ^
           26|       file.source

       … while evaluating the argument passed to builtins.hasContext

       … while calling the 'toString' builtin
         at /nix/store/p985r9xv6wvb2a97a9v48jc1rl3wjpsp-source/modules/files.nix:22:20:
           21|     let
           22|       sourcePath = toString file.source;
             |                    ^
           23|       sourceName = config.lib.strings.storeFileName (baseNameOf sourcePath);

       … from call site
         at /nix/store/p985r9xv6wvb2a97a9v48jc1rl3wjpsp-source/modules/files.nix:22:29:
           21|     let
           22|       sourcePath = toString file.source;
             |                             ^
           23|       sourceName = config.lib.strings.storeFileName (baseNameOf sourcePath);

       … while calling anonymous lambda
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `home-manager.users.user.home.file."/home/user/.config/fontconfig/conf.d/10-hm-fonts.conf".source':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/p985r9xv6wvb2a97a9v48jc1rl3wjpsp-source/modules/files.nix':

       … from call site
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1171:80:
         1170|               }
         1171|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1172|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1311:5:
         1310|   dischargeProperties =
         1311|     def:
             |     ^
         1312|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1315:7:
         1314|     else if def._type or "" == "if" then
         1315|       if isBool def.condition then
             |       ^
         1316|         if def.condition then dischargeProperties def.content else [ ]

       … while calling the 'isBool' builtin
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1315:10:
         1314|     else if def._type or "" == "if" then
         1315|       if isBool def.condition then
             |          ^
         1316|         if def.condition then dischargeProperties def.content else [ ]

       … while evaluating the attribute 'condition'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1471:13:
         1470|     _type = "if";
         1471|     inherit condition content;
             |             ^
         1472|   };

       … from call site
         at /nix/store/p985r9xv6wvb2a97a9v48jc1rl3wjpsp-source/modules/lib/file-type.nix:145:28:
          144|             target = mkDefault name;
          145|             source = mkIf (config.text != null) (
             |                            ^
          146|               mkDefault (

       … while calling anonymous lambda
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `home-manager.users.user.home.file."/home/user/.config/fontconfig/conf.d/10-hm-fonts.conf".text':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/p985r9xv6wvb2a97a9v48jc1rl3wjpsp-source/modules/misc/xdg.nix':

       … from call site
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1171:80:
         1170|               }
         1171|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1172|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1311:5:
         1310|   dischargeProperties =
         1311|     def:
             |     ^
         1312|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1312:5:
         1311|     def:
         1312|     if def._type or "" == "merge" then
             |     ^
         1313|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:805:21:
          804|             inherit (module) file;
          805|             inherit value;
             |                     ^
          806|           }) module.config

       … from call site
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:805:21:
          804|             inherit (module) file;
          805|             inherit value;
             |                     ^
          806|           }) module.config

       … while calling anonymous lambda
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `home-manager.users.user.xdg.configFile."fontconfig/conf.d/10-hm-fonts.conf".text':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/p985r9xv6wvb2a97a9v48jc1rl3wjpsp-source/modules/misc/fontconfig.nix':

       … from call site
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1171:80:
         1170|               }
         1171|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1172|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1311:5:
         1310|   dischargeProperties =
         1311|     def:
             |     ^
         1312|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1312:5:
         1311|     def:
         1312|     if def._type or "" == "merge" then
             |     ^
         1313|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:805:21:
          804|             inherit (module) file;
          805|             inherit value;
             |                     ^
          806|           }) module.config

       … from call site
         at /nix/store/p985r9xv6wvb2a97a9v48jc1rl3wjpsp-source/modules/misc/fontconfig.nix:342:33:
          341|       lib.nameValuePair "fontconfig/conf.d/${builtins.toString config.priority}-hm-${config.label}.conf" {
          342|         inherit (config) enable text;
             |                                 ^
          343|         source = lib.mkIf (config.source != null) config.source;

       … while calling anonymous lambda
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `home-manager.users.user.fonts.fontconfig.configFile.fonts.text':

       (15 duplicate frames omitted)

       … from call site
         at /nix/store/p985r9xv6wvb2a97a9v48jc1rl3wjpsp-source/modules/misc/fontconfig.nix:256:18:
          255|           source = null; # Set the source as null explicitly so that it cannot be overwritten by mistake by a user
          256|           text = mkFontconfigConf ''
             |                  ^
          257|             <description>Add fonts in the Nix user profile</description>

       … while calling 'mkFontconfigConf'
         at /nix/store/p985r9xv6wvb2a97a9v48jc1rl3wjpsp-source/modules/misc/fontconfig.nix:240:28:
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
         whose name attribute is located at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'passAsFile' of derivation 'home-manager-path'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/pkgs/build-support/trivial-builders/default.nix:81:9:
           80|         inherit buildCommand name;
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);
             |         ^
           82|       }

       … while evaluating the attribute 'passAsFile'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/pkgs/build-support/buildenv/default.nix:114:9:
          113|         # XXX: The size is somewhat arbitrary
          114|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |         ^
          115|       }

       … while evaluating a branch condition
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/pkgs/build-support/buildenv/default.nix:114:22:
          113|         # XXX: The size is somewhat arbitrary
          114|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                      ^
          115|       }

       … in the argument of the not operator
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/pkgs/build-support/buildenv/default.nix:114:52:
          113|         # XXX: The size is somewhat arbitrary
          114|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                                                    ^
          115|       }

       … while calling the 'lessThan' builtin
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/pkgs/build-support/buildenv/default.nix:114:52:
          113|         # XXX: The size is somewhat arbitrary
          114|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                                                    ^
          115|       }

       … while calling the 'stringLength' builtin
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/pkgs/build-support/buildenv/default.nix:114:25:
          113|         # XXX: The size is somewhat arbitrary
          114|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                         ^
          115|       }

       … while calling the 'toJSON' builtin
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/pkgs/build-support/buildenv/default.nix:109:16:
          108|         pathsToLinkJSON = builtins.toJSON pathsToLink;
          109|         pkgs = builtins.toJSON chosenOutputs;
             |                ^
          110|         extraPathsFrom = lib.optional includeClosures (writeClosure pathsForClosure);

       … while evaluating list element at index 65

       … while evaluating attribute 'paths'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/pkgs/build-support/buildenv/default.nix:68:7:
           67|     chosenOutputs = map (drv: {
           68|       paths =
             |       ^
           69|         # First add the usual output(s): respect if user has chosen explicitly,

       … while evaluating list element at index 0
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/pkgs/build-support/buildenv/default.nix:68:7:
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

       … while evaluating derivation 'gurk-rs-0.6.4'
         whose name attribute is located at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'NIX_LDFLAGS' of derivation 'gurk-rs-0.6.4'

       … while calling anonymous lambda
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/pkgs/stdenv/generic/make-derivation.nix:853:14:
          852|         mapAttrs (
          853|           n: v:
             |              ^
          854|           assert assertMsg (isString v || isBool v || isInt v || isDerivation v)

       … in the condition of the assert statement
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/pkgs/stdenv/generic/make-derivation.nix:854:11:
          853|           n: v:
          854|           assert assertMsg (isString v || isBool v || isInt v || isDerivation v)
             |           ^
          855|             "The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `${n}` attribute is of type ${builtins.typeOf v}.";

       … from call site
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/pkgs/stdenv/generic/make-derivation.nix:854:18:
          853|           n: v:
          854|           assert assertMsg (isString v || isBool v || isInt v || isDerivation v)
             |                  ^
          855|             "The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `${n}` attribute is of type ${builtins.typeOf v}.";

       … while calling 'assertMsg'
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/asserts.nix:50:21:
           49|   # TODO(Profpatsch): add tests that check stderr
           50|   assertMsg = pred: msg: pred || throw msg;
             |                     ^
           51|

       … in the right operand of the OR (||) operator
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/asserts.nix:50:31:
           49|   # TODO(Profpatsch): add tests that check stderr
           50|   assertMsg = pred: msg: pred || throw msg;
             |                               ^
           51|

       … while calling the 'throw' builtin
         at /nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source/lib/asserts.nix:50:34:
           49|   # TODO(Profpatsch): add tests that check stderr
           50|   assertMsg = pred: msg: pred || throw msg;
             |                                  ^
           51|

       error: The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `NIX_LDFLAGS` attribute is of type list.
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/user/.config/nixos#nixosConfigurations."pc".config.system.build.toplevel' --no-link --show-trace' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251230.cad22e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/lv4kcr2y4b9k4ynhkga157507zxf372b-source`

### Notify maintainers

@devhell

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/477228
