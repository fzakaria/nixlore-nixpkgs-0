From: "non-bin" <non-bin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: webkitgtk: dep libsoup is EOL
Date: Mon, 04 Aug 2025 23:56:03 +0000
Message-ID: <431058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431058
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Libsoup 2.74.3 is EOL, but webkit depends on it. It seems to have some check for the libsoup version:
```nix
{
  name = "${finalAttrs.pname}-${finalAttrs.version}+abi=${
    if lib.versionAtLeast gtk3.version "4.0" then
      "6.0"
    else
      "4.${if lib.versions.major libsoup.version == "2" then "0" else "1"}"
  }";
}
```
but `nixpkgs.libsoup` points to `nixpkgs.libsoup_2_4`. Can it be updated to `nixpkgs.libsoup_3` or would that break things?

I found this because `orca-slicer` bepends on it but I'm sure others do too.

I feel like Hydra should have picked this up, or does it only run on stable?

### Steps to reproduce
```nix
  environment.systemPackages = with pkgs; [
    orca-slicer
  ];
```
Or another that depends on libsoup

### Expected behaviour

not fail

### Screenshots

_No response_

### Relevant log output

  Full error log
```console
error:
       … while calling anonymous lambda
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/attrsets.nix:1529:14:
         1528|         zipAttrsWith (
         1529|           n: values:
             |              ^
         1530|           let

       … while calling the 'head' builtin
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while calling anonymous lambda
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:274:71:
          273|           # For definitions that have an associated option
          274|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          275|

       … while evaluating the attribute 'value'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1085:7:
         1084|     // {
         1085|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1086|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1132:5:
         1131|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1132|     mergedValue =
             |     ^
         1133|       if isDefined then

       … while evaluating a branch condition
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1133:7:
         1132|     mergedValue =
         1133|       if isDefined then
             |       ^
         1134|         if all (def: type.check def.value) defsFinal then

       … while evaluating the attribute 'values'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1126:9:
         1125|       {
         1126|         values = defs''';
             |         ^
         1127|         inherit (defs'') highestPrio;

       … while evaluating a branch condition
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1120:11:
         1119|           # Avoid sorting if we don't have to.
         1120|           if any (def: def.value._type or "" == "order") defs''.values then
             |           ^
         1121|             sortProperties defs''.values

       … while calling the 'any' builtin
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1120:14:
         1119|           # Avoid sorting if we don't have to.
         1120|           if any (def: def.value._type or "" == "order") defs''.values then
             |              ^
         1121|             sortProperties defs''.values

       … while evaluating the attribute 'values'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1253:7:
         1252|     {
         1253|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |       ^
         1254|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1253:16:
         1252|     {
         1253|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |                ^
         1254|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1100:17:
         1099|         # Process mkMerge and mkIf properties.
         1100|         defs' = concatMap (
             |                 ^
         1101|           m:

       … while calling anonymous lambda
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1101:11:
         1100|         defs' = concatMap (
         1101|           m:
             |           ^
         1102|           map (

       … while calling the 'map' builtin
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1102:11:
         1101|           m:
         1102|           map (
             |           ^
         1103|             value:

       … while evaluating definitions from `/nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/nixos/modules/system/activation/top-level.nix':

       … from call site
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1111:80:
         1110|               }
         1111|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1112|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1204:5:
         1203|   dischargeProperties =
         1204|     def:
             |     ^
         1205|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1205:5:
         1204|     def:
         1205|     if def._type or "" == "merge" then
             |     ^
         1206|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:772:21:
          771|             inherit (module) file;
          772|             inherit value;
             |                     ^
          773|           }) module.config

       … from call site
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/nixos/modules/system/activation/top-level.nix:80:26:
           79|   # Handle assertions and warnings
           80|   baseSystemAssertWarn = lib.asserts.checkAssertWarn config.assertions config.warnings baseSystem;
             |                          ^
           81|

       … while calling 'checkAssertWarn'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/asserts.nix:193:27:
          192|   checkAssertWarn =
          193|     assertions: warnings: val:
             |                           ^
          194|     let

       … from call site
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/asserts.nix:200:7:
          199|     else
          200|       showWarnings warnings val;
             |       ^
          201|

       … while calling 'showWarnings'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/trivial.nix:962:28:
          961|
          962|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                            ^
          963|

       … from call site
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/trivial.nix:962:33:
          961|
          962|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                                 ^
          963|

       … while calling 'foldr'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/lists.nix:139:14:
          138|   foldr =
          139|     op: nul: list:
             |              ^
          140|     let

       … from call site
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/lists.nix:144:5:
          143|     in
          144|     fold' 0;
             |     ^
          145|

       … while calling 'fold''
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/lists.nix:142:15:
          141|       len = length list;
          142|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));
             |               ^
          143|     in

       … while evaluating a branch condition
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/lists.nix:142:18:
          141|       len = length list;
          142|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));
             |                  ^
          143|     in

       … while calling the 'length' builtin
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/lists.nix:141:13:
          140|     let
          141|       len = length list;
             |             ^
          142|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));

       … from call site
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/nixos/modules/system/activation/top-level.nix:80:72:
           79|   # Handle assertions and warnings
           80|   baseSystemAssertWarn = lib.asserts.checkAssertWarn config.assertions config.warnings baseSystem;
             |                                                                        ^
           81|

       … while calling anonymous lambda
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:274:71:
          273|           # For definitions that have an associated option
          274|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          275|

       … while evaluating the attribute 'value'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1085:7:
         1084|     // {
         1085|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1086|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `warnings':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/nixos/modules/system/boot/systemd.nix':

       … from call site
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1111:80:
         1110|               }
         1111|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1112|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1204:5:
         1203|   dischargeProperties =
         1204|     def:
             |     ^
         1205|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1205:5:
         1204|     def:
         1205|     if def._type or "" == "merge" then
             |     ^
         1206|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:772:21:
          771|             inherit (module) file;
          772|             inherit value;
             |                     ^
          773|           }) module.config

       … while calling the 'concatLists' builtin
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/nixos/modules/system/boot/systemd.nix:485:7:
          484|       in
          485|       concatLists (
             |       ^
          486|         mapAttrsToList (

       … while calling anonymous lambda
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/nixos/modules/system/boot/systemd.nix:487:17:
          486|         mapAttrsToList (
          487|           name: service:
             |                 ^
          488|           let

       … while calling the 'concatLists' builtin
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/nixos/modules/system/boot/systemd.nix:493:11:
          492|           in
          493|           concatLists [
             |           ^
          494|             (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))

       … from call site
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/nixos/modules/system/boot/systemd.nix:494:14:
          493|           concatLists [
          494|             (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))
             |              ^
          495|               "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'"

       … while calling 'optional'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/lists.nix:777:20:
          776|   */
          777|   optional = cond: elem: if cond then [ elem ] else [ ];
             |                    ^
          778|

       … while evaluating a branch condition
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/lists.nix:777:26:
          776|   */
          777|   optional = cond: elem: if cond then [ elem ] else [ ];
             |                          ^
          778|

       … in the left operand of the AND (&&) operator
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/nixos/modules/system/boot/systemd.nix:494:42:
          493|           concatLists [
          494|             (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))
             |                                          ^
          495|               "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'"

       … from call site
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/nixos/modules/system/boot/systemd.nix:489:20:
          488|           let
          489|             type = service.serviceConfig.Type or "";
             |                    ^
          490|             restart = service.serviceConfig.Restart or "no";

       … while calling anonymous lambda
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:274:71:
          273|           # For definitions that have an associated option
          274|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          275|

       … while evaluating the attribute 'value'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1085:7:
         1084|     // {
         1085|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1086|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `systemd.services.home-manager-alice.serviceConfig':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1132:5:
         1131|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1132|     mergedValue =
             |     ^
         1133|       if isDefined then

       … from call site
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1135:11:
         1134|         if all (def: type.check def.value) defsFinal then
         1135|           type.merge loc defsFinal
             |           ^
         1136|         else

       … while calling anonymous lambda
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/types.nix:831:22:
          830|                 # Non-lazy merge Function
          831|                 loc: defs:
             |                      ^
          832|                 mapAttrs (n: v: v.value) (

       … while calling the 'mapAttrs' builtin
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/types.nix:832:17:
          831|                 loc: defs:
          832|                 mapAttrs (n: v: v.value) (
             |                 ^
          833|                   filterAttrs (n: v: v ? value) (

       … from call site
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/types.nix:833:19:
          832|                 mapAttrs (n: v: v.value) (
          833|                   filterAttrs (n: v: v ? value) (
             |                   ^
          834|                     zipAttrsWith (name: defs: (mergeDefinitions (loc ++ [ name ]) elemType (defs)).optionalValue)

       … while calling 'filterAttrs'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/attrsets.nix:657:23:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                       ^
          658|

       … while calling the 'removeAttrs' builtin
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/attrsets.nix:657:28:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                            ^
          658|

       … while calling the 'filter' builtin
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/attrsets.nix:657:45:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                             ^
          658|

       … while calling anonymous lambda
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/attrsets.nix:657:53:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                     ^
          658|

       … in the argument of the not operator
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/attrsets.nix:657:60:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                            ^
          658|

       … from call site
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/attrsets.nix:657:60:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                            ^
          658|

       … while calling anonymous lambda
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/types.nix:833:35:
          832|                 mapAttrs (n: v: v.value) (
          833|                   filterAttrs (n: v: v ? value) (
             |                                   ^
          834|                     zipAttrsWith (name: defs: (mergeDefinitions (loc ++ [ name ]) elemType (defs)).optionalValue)

       … from call site
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/attrsets.nix:657:70:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                                      ^
          658|

       … while calling anonymous lambda
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/types.nix:834:41:
          833|                   filterAttrs (n: v: v ? value) (
          834|                     zipAttrsWith (name: defs: (mergeDefinitions (loc ++ [ name ]) elemType (defs)).optionalValue)
             |                                         ^
          835|                       # Push down position info.

       … while evaluating the attribute 'optionalValue'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1149:5:
         1148|
         1149|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |     ^
         1150|   };

       … while evaluating a branch condition
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1149:21:
         1148|
         1149|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |                     ^
         1150|   };

       (8 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/45866qn0iprrnpmws5srphvadm3c12a2-source/nixos':

       … from call site
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1111:80:
         1110|               }
         1111|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1112|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1204:5:
         1203|   dischargeProperties =
         1204|     def:
             |     ^
         1205|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1205:5:
         1204|     def:
         1205|     if def._type or "" == "merge" then
             |     ^
         1206|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/types.nix:774:15:
          773|               inherit (def) file;
          774|               value = v;
             |               ^
          775|             }) def.value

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
         whose name attribute is located at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/pkgs/stdenv/generic/make-derivation.nix:482:13

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-generation'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/pkgs/build-support/trivial-builders/default.nix:80:17:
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
         whose name attribute is located at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/pkgs/stdenv/generic/make-derivation.nix:482:13

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-files'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … while calling the 'concatStringsSep' builtin
         at /nix/store/45866qn0iprrnpmws5srphvadm3c12a2-source/modules/files.nix:357:13:
          356|           ''
          357|           + lib.concatStrings (
             |             ^
          358|             lib.mapAttrsToList (n: v: ''

       … while calling anonymous lambda
         at /nix/store/45866qn0iprrnpmws5srphvadm3c12a2-source/modules/files.nix:358:36:
          357|           + lib.concatStrings (
          358|             lib.mapAttrsToList (n: v: ''
             |                                    ^
          359|               insertFile ${

       … from call site
         at /nix/store/45866qn0iprrnpmws5srphvadm3c12a2-source/modules/files.nix:360:17:
          359|               insertFile ${
          360|                 lib.escapeShellArgs [
             |                 ^
          361|                   (sourceStorePath v)

       … while calling 'concatMapStringsSep'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/strings.nix:231:13:
          230|   concatMapStringsSep =
          231|     sep: f: list:
             |             ^
          232|     concatStringsSep sep (map f list);

       … while calling the 'concatStringsSep' builtin
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/strings.nix:232:5:
          231|     sep: f: list:
          232|     concatStringsSep sep (map f list);
             |     ^
          233|

       … while calling 'escapeShellArg'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/strings.nix:1171:5:
         1170|   escapeShellArg =
         1171|     arg:
             |     ^
         1172|     let

       … while evaluating a branch condition
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/strings.nix:1175:5:
         1174|     in
         1175|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |     ^
         1176|       "'${replaceString "'" "'\\''" string}'"

       … while calling the 'match' builtin
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/strings.nix:1175:8:
         1174|     in
         1175|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |        ^
         1176|       "'${replaceString "'" "'\\''" string}'"

       … while evaluating the second argument passed to builtins.match

       … while calling the 'toString' builtin
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/strings.nix:1173:16:
         1172|     let
         1173|       string = toString arg;
             |                ^
         1174|     in

       … from call site
         at /nix/store/45866qn0iprrnpmws5srphvadm3c12a2-source/modules/files.nix:361:20:
          360|                 lib.escapeShellArgs [
          361|                   (sourceStorePath v)
             |                    ^
          362|                   v.target

       … while calling 'sourceStorePath'
         at /nix/store/45866qn0iprrnpmws5srphvadm3c12a2-source/modules/files.nix:20:5:
           19|   sourceStorePath =
           20|     file:
             |     ^
           21|     let

       … while evaluating a branch condition
         at /nix/store/45866qn0iprrnpmws5srphvadm3c12a2-source/modules/files.nix:25:5:
           24|     in
           25|     if builtins.hasContext sourcePath then
             |     ^
           26|       file.source

       … while calling the 'hasContext' builtin
         at /nix/store/45866qn0iprrnpmws5srphvadm3c12a2-source/modules/files.nix:25:8:
           24|     in
           25|     if builtins.hasContext sourcePath then
             |        ^
           26|       file.source

       … while evaluating the argument passed to builtins.hasContext

       … while calling the 'toString' builtin
         at /nix/store/45866qn0iprrnpmws5srphvadm3c12a2-source/modules/files.nix:22:20:
           21|     let
           22|       sourcePath = toString file.source;
             |                    ^
           23|       sourceName = config.lib.strings.storeFileName (baseNameOf sourcePath);

       … from call site
         at /nix/store/45866qn0iprrnpmws5srphvadm3c12a2-source/modules/files.nix:22:29:
           21|     let
           22|       sourcePath = toString file.source;
             |                             ^
           23|       sourceName = config.lib.strings.storeFileName (baseNameOf sourcePath);

       … while calling anonymous lambda
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:274:71:
          273|           # For definitions that have an associated option
          274|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          275|

       … while evaluating the attribute 'value'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1085:7:
         1084|     // {
         1085|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1086|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `home-manager.users.alice.home.file."/home/alice/.config/fontconfig/conf.d/10-hm-fonts.conf".source':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/45866qn0iprrnpmws5srphvadm3c12a2-source/modules/files.nix':

       … from call site
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1111:80:
         1110|               }
         1111|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1112|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1204:5:
         1203|   dischargeProperties =
         1204|     def:
             |     ^
         1205|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1208:7:
         1207|     else if def._type or "" == "if" then
         1208|       if isBool def.condition then
             |       ^
         1209|         if def.condition then dischargeProperties def.content else [ ]

       … while calling the 'isBool' builtin
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1208:10:
         1207|     else if def._type or "" == "if" then
         1208|       if isBool def.condition then
             |          ^
         1209|         if def.condition then dischargeProperties def.content else [ ]

       … while evaluating the attribute 'condition'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1364:13:
         1363|     _type = "if";
         1364|     inherit condition content;
             |             ^
         1365|   };

       … from call site
         at /nix/store/45866qn0iprrnpmws5srphvadm3c12a2-source/modules/lib/file-type.nix:145:28:
          144|             target = mkDefault name;
          145|             source = mkIf (config.text != null) (
             |                            ^
          146|               mkDefault (

       … while calling anonymous lambda
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:274:71:
          273|           # For definitions that have an associated option
          274|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          275|

       … while evaluating the attribute 'value'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1085:7:
         1084|     // {
         1085|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1086|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `home-manager.users.alice.home.file."/home/alice/.config/fontconfig/conf.d/10-hm-fonts.conf".text':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/45866qn0iprrnpmws5srphvadm3c12a2-source/modules/misc/xdg.nix':

       … from call site
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1111:80:
         1110|               }
         1111|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1112|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1204:5:
         1203|   dischargeProperties =
         1204|     def:
             |     ^
         1205|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1205:5:
         1204|     def:
         1205|     if def._type or "" == "merge" then
             |     ^
         1206|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:772:21:
          771|             inherit (module) file;
          772|             inherit value;
             |                     ^
          773|           }) module.config

       … from call site
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:772:21:
          771|             inherit (module) file;
          772|             inherit value;
             |                     ^
          773|           }) module.config

       … while calling anonymous lambda
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:274:71:
          273|           # For definitions that have an associated option
          274|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          275|

       … while evaluating the attribute 'value'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1085:7:
         1084|     // {
         1085|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1086|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `home-manager.users.alice.xdg.configFile."fontconfig/conf.d/10-hm-fonts.conf".text':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/45866qn0iprrnpmws5srphvadm3c12a2-source/modules/misc/fontconfig.nix':

       … from call site
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1111:80:
         1110|               }
         1111|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1112|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1204:5:
         1203|   dischargeProperties =
         1204|     def:
             |     ^
         1205|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:1205:5:
         1204|     def:
         1205|     if def._type or "" == "merge" then
             |     ^
         1206|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/modules.nix:772:21:
          771|             inherit (module) file;
          772|             inherit value;
             |                     ^
          773|           }) module.config

       … from call site
         at /nix/store/45866qn0iprrnpmws5srphvadm3c12a2-source/modules/misc/fontconfig.nix:143:53:
          142|       {
          143|         "fontconfig/conf.d/10-hm-fonts.conf".text = mkFontconfigConf ''
             |                                                     ^
          144|           <description>Add fonts in the Nix user profile</description>

       … while calling 'mkFontconfigConf'
         at /nix/store/45866qn0iprrnpmws5srphvadm3c12a2-source/modules/misc/fontconfig.nix:131:28:
          130|       let
          131|         mkFontconfigConf = conf: ''
             |                            ^
          132|           <?xml version='1.0'?>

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
         whose name attribute is located at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/pkgs/stdenv/generic/make-derivation.nix:482:13

       … while evaluating attribute 'passAsFile' of derivation 'home-manager-path'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/pkgs/build-support/trivial-builders/default.nix:81:9:
           80|         inherit buildCommand name;
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);
             |         ^
           82|       }

       … while evaluating the attribute 'passAsFile'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/pkgs/build-support/buildenv/default.nix:113:9:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |         ^
          114|       }

       … while evaluating a branch condition
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/pkgs/build-support/buildenv/default.nix:113:22:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                      ^
          114|       }

       … in the argument of the not operator
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/pkgs/build-support/buildenv/default.nix:113:52:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                                                    ^
          114|       }

       … while calling the 'lessThan' builtin
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/pkgs/build-support/buildenv/default.nix:113:52:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                                                    ^
          114|       }

       … while calling the 'stringLength' builtin
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/pkgs/build-support/buildenv/default.nix:113:25:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                         ^
          114|       }

       … while calling the 'toJSON' builtin
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/pkgs/build-support/buildenv/default.nix:108:16:
          107|           ;
          108|         pkgs = builtins.toJSON chosenOutputs;
             |                ^
          109|         extraPathsFrom = lib.optional includeClosures (writeClosure pathsForClosure);

       … while evaluating list element at index 29

       … while evaluating attribute 'paths'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/pkgs/build-support/buildenv/default.nix:68:7:
           67|     chosenOutputs = map (drv: {
           68|       paths =
             |       ^
           69|         # First add the usual output(s): respect if user has chosen explicitly,

       … while evaluating list element at index 0
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/pkgs/build-support/buildenv/default.nix:68:7:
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

       … while evaluating derivation 'orca-slicer-v2.3.0'
         whose name attribute is located at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/pkgs/stdenv/generic/make-derivation.nix:482:13

       … while evaluating attribute 'buildInputs' of derivation 'orca-slicer-v2.3.0'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/pkgs/stdenv/generic/make-derivation.nix:537:13:
          536|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          537|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          538|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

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

       … while evaluating derivation 'webkitgtk-2.48.5+abi=4.0'
         whose name attribute is located at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/pkgs/stdenv/generic/make-derivation.nix:482:13

       … while evaluating attribute 'propagatedBuildInputs' of derivation 'webkitgtk-2.48.5+abi=4.0'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/pkgs/stdenv/generic/make-derivation.nix:544:13:
          543|             depsHostHostPropagated = elemAt (elemAt propagatedDependencies 1) 0;
          544|             propagatedBuildInputs = elemAt (elemAt propagatedDependencies 1) 1;
             |             ^
          545|             depsTargetTargetPropagated = elemAt (elemAt propagatedDependencies 2) 0;

       … in the condition of the assert statement
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/lib/customisation.nix:401:15:
          400|             outPath =
          401|               assert condition;
             |               ^
          402|               drv.${outputName}.outPath;

       … while evaluating the attribute 'handled'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/pkgs/stdenv/generic/check-meta.nix:653:9:
          652|         # or, alternatively, just output a warning message.
          653|         handled = (
             |         ^
          654|           if valid == "yes" then

       … from call site
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/pkgs/stdenv/generic/check-meta.nix:657:14:
          656|           else if valid == "no" then
          657|             (handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; })
             |              ^
          658|           else if valid == "warn" then

       … while calling 'handleEvalIssue'
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/pkgs/stdenv/generic/check-meta.nix:301:5:
          300|     { meta, attrs }:
          301|     {
             |     ^
          302|       reason,

       … while calling the 'throw' builtin
         at /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/pkgs/stdenv/generic/check-meta.nix:318:5:
          317|     in
          318|     handler msg;
             |     ^
          319|

       error: Package ‘libsoup-2.74.3’ in /nix/store/4danq4f7rxpsax7bx18709c533v9krii-source/pkgs/development/libraries/libsoup/default.nix:134 is marked as insecure, refusing to evaluate.


       Known issues:
        - libsoup 2 is EOL, with many known unfixed CVEs.
       The last release happened 2023-10-11,
       with few security backports since and no stable release.

       Vulnerabilities likely include (incomplete list):
       - CVE-2025-4948: https://gitlab.gnome.org/GNOME/libsoup/-/issues/449
       - CVE-2025-46421: https://gitlab.gnome.org/GNOME/libsoup/-/issues/439
       - CVE-2025-32914: https://gitlab.gnome.org/GNOME/libsoup/-/issues/436
       - CVE-2025-32913: https://gitlab.gnome.org/GNOME/libsoup/-/issues/435
       - CVE-2025-32912: https://gitlab.gnome.org/GNOME/libsoup/-/issues/434
       - CVE-2025-32911: https://gitlab.gnome.org/GNOME/libsoup/-/issues/433
       - CVE-2025-32910: https://gitlab.gnome.org/GNOME/libsoup/-/issues/432
       - CVE-2025-32909: https://gitlab.gnome.org/GNOME/libsoup/-/issues/431
       - CVE-2025-32907: https://gitlab.gnome.org/GNOME/libsoup/-/issues/428
       - CVE-2025-32053: https://gitlab.gnome.org/GNOME/libsoup/-/issues/426
       - CVE-2025-32052: https://gitlab.gnome.org/GNOME/libsoup/-/issues/425
       - CVE-2025-32050: https://gitlab.gnome.org/GNOME/libsoup/-/issues/424
       - CVE-2024-52531: https://gitlab.gnome.org/GNOME/libsoup/-/issues/423
       - CVE-2025-2784: https://gitlab.gnome.org/GNOME/libsoup/-/issues/422

       These vulnerabilities were fixed in libsoup 3,
       with the vulnerable code present in libsoup 2 versions.


       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) for `nixos-rebuild` you can add ‘libsoup-2.74.3’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "libsoup-2.74.3"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘libsoup-2.74.3’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "libsoup-2.74.3"
              ];
            }
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."skellybones".config.system.build.toplevel' --show-trace --no-link' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata

System is still rebuilding after the flake update so this might be outdated

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.8, NixOS, 25.11 (Xantusia), 25.11.20250725.7fd36ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/nzkmbbqv7r856kckd7v8ywz23lkmgh0w-source`

### Notify maintainers

@bobby285271 @hedning @jtojnar @dasj19

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/431058
