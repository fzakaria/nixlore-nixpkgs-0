From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CI: Check `PR / Eval / compare (pull_request_target)` fails after #488014
Date: Fri, 06 Mar 2026 06:14:25 +0000
Message-ID: <497110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497110
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
       error: attribute 'maintainers' missing
       at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/nixos/modules/services/display-managers/dms-greeter.nix:297:22:
          296|
          297|   meta.maintainers = lib.teams.danklinux.maintainers;
             |                      ^
          298| }
```
Full Log
```console
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'compare'
         whose name attribute is located at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'teams' of derivation 'compare'
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted/ci/eval/compare/default.nix:182:5:
          181|     users = builtins.toJSON users;
          182|     teams = builtins.toJSON teams;
             |     ^
          183|     packages = builtins.toJSON (lib.map (lib.concatStringsSep ".") packages);

       … while calling the 'toJSON' builtin
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted/ci/eval/compare/default.nix:182:13:
          181|     users = builtins.toJSON users;
          182|     teams = builtins.toJSON teams;
             |             ^
          183|     packages = builtins.toJSON (lib.map (lib.concatStringsSep ".") packages);

       … while evaluating the attribute 'teams'
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted/ci/eval/compare/maintainers.nix:150:3:
          149|   users = byUser;
          150|   teams = byTeam;
             |   ^
          151|   packages = attrPathsToGetMaintainersFor;

       … while calling the 'foldl'' builtin
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted/ci/eval/compare/maintainers.nix:143:12:
          142|   ];
          143|   byTeam = lib.pipe (byType.team or [ ]) [
             |            ^
          144|     (lib.groupBy (ping: toString ping.teamId))

       … while calling anonymous lambda
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/lib/trivial.nix:146:30:
          145|   */
          146|   pipe = builtins.foldl' (x: f: f x);
             |                              ^
          147|

       … while calling the 'groupBy' builtin
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/lib/trivial.nix:146:33:
          145|   */
          146|   pipe = builtins.foldl' (x: f: f x);
             |                                 ^
          147|

       … while calling the 'groupBy' builtin
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted/ci/eval/compare/maintainers.nix:137:12:
          136|
          137|   byType = lib.groupBy (ping: ping.type) (attrPathEntities ++ changedFileEntities);
             |            ^
          138|

       … while calling the 'concatMap' builtin
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted/ci/eval/compare/maintainers.nix:110:25:
          109|
          110|   changedFileEntities = lib.concatMap (
             |                         ^
          111|     file:

       … while calling anonymous lambda
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted/ci/eval/compare/maintainers.nix:111:5:
          110|   changedFileEntities = lib.concatMap (
          111|     file:
             |     ^
          112|     userPings { inherit file; } (fileUsers.${file} or [ ])

       … while calling the 'map' builtin
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted/ci/eval/compare/maintainers.nix:112:5:
          111|     file:
          112|     userPings { inherit file; } (fileUsers.${file} or [ ])
             |     ^
          113|     ++ lib.concatMap (teamPings { inherit file; }) (fileTeams.${file} or [ ])

       … from call site
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted/ci/eval/compare/maintainers.nix:41:15:
           40|   # Currently just nixos module maintainers, but in the future we can use this for code owners too
           41|   fileUsers = stripNixpkgsRootFromKeys moduleMeta.maintainers;
             |               ^
           42|   fileTeams = stripNixpkgsRootFromKeys moduleMeta.teams;

       … while calling 'mapAttrs''
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/lib/attrsets.nix:1051:18:
         1050|   */
         1051|   mapAttrs' = f: set: listToAttrs (mapAttrsToList f set);
             |                  ^
         1052|

       … while calling the 'listToAttrs' builtin
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/lib/attrsets.nix:1051:23:
         1050|   */
         1051|   mapAttrs' = f: set: listToAttrs (mapAttrsToList f set);
             |                       ^
         1052|

       … from call site
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/lib/attrsets.nix:1051:36:
         1050|   */
         1051|   mapAttrs' = f: set: listToAttrs (mapAttrsToList f set);
             |                                    ^
         1052|

       … while calling 'mapAttrsToList'
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/lib/attrsets.nix:1085:23:
         1084|   */
         1085|   mapAttrsToList = f: attrs: attrValues (mapAttrs f attrs);
             |                       ^
         1086|

       … while calling the 'attrValues' builtin
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/lib/attrsets.nix:1085:30:
         1084|   */
         1085|   mapAttrsToList = f: attrs: attrValues (mapAttrs f attrs);
             |                              ^
         1086|

       … while calling the 'mapAttrs' builtin
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/lib/attrsets.nix:1085:42:
         1084|   */
         1085|   mapAttrsToList = f: attrs: attrValues (mapAttrs f attrs);
             |                                          ^
         1086|

       … from call site
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted/ci/eval/compare/maintainers.nix:41:40:
           40|   # Currently just nixos module maintainers, but in the future we can use this for code owners too
           41|   fileUsers = stripNixpkgsRootFromKeys moduleMeta.maintainers;
             |                                        ^
           42|   fileTeams = stripNixpkgsRootFromKeys moduleMeta.teams;

       … while calling anonymous lambda
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `meta.maintainers':

       … while evaluating the attribute 'mergedValue'
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/lib/modules.nix:1192:5:
         1191|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1192|     mergedValue =
             |     ^
         1193|       if isDefined then

       … while evaluating a branch condition
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/lib/modules.nix:1193:7:
         1192|     mergedValue =
         1193|       if isDefined then
             |       ^
         1194|         if type.merge ? v2 then

       … while evaluating the attribute 'values'
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/lib/modules.nix:1186:9:
         1185|       {
         1186|         values = defsSorted;
             |         ^
         1187|         inherit (defsFiltered) highestPrio;

       … while evaluating a branch condition
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/lib/modules.nix:1180:11:
         1179|           # Avoid sorting if we don't have to.
         1180|           if any (def: def.value._type or "" == "order") defsFiltered.values then
             |           ^
         1181|             sortProperties defsFiltered.values

       … while calling the 'any' builtin
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/lib/modules.nix:1180:14:
         1179|           # Avoid sorting if we don't have to.
         1180|           if any (def: def.value._type or "" == "order") defsFiltered.values then
             |              ^
         1181|             sortProperties defsFiltered.values

       … while evaluating the attribute 'values'
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/lib/modules.nix:1360:7:
         1359|     {
         1360|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |       ^
         1361|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/lib/modules.nix:1360:16:
         1359|     {
         1360|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |                ^
         1361|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/lib/modules.nix:1160:26:
         1159|         # Process mkMerge and mkIf properties.
         1160|         defsNormalized = concatMap (
             |                          ^
         1161|           m:

       … while calling anonymous lambda
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/lib/modules.nix:1161:11:
         1160|         defsNormalized = concatMap (
         1161|           m:
             |           ^
         1162|           map (

       … while calling the 'map' builtin
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/lib/modules.nix:1162:11:
         1161|           m:
         1162|           map (
             |           ^
         1163|             value:

       … while evaluating definitions from `/home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/nixos/modules/services/display-managers/dms-greeter.nix':

       … from call site
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/lib/modules.nix:1171:80:
         1170|               }
         1171|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1172|         ) defs;

       … while calling 'dischargeProperties'
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/lib/modules.nix:1311:5:
         1310|   dischargeProperties =
         1311|     def:
             |     ^
         1312|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/lib/modules.nix:1312:5:
         1311|     def:
         1312|     if def._type or "" == "merge" then
             |     ^
         1313|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/lib/modules.nix:805:21:
          804|             inherit (module) file;
          805|             inherit value;
             |                     ^
          806|           }) module.config

       error: attribute 'maintainers' missing
       at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/nixos/modules/services/display-managers/dms-greeter.nix:297:22:
          296|
          297|   meta.maintainers = lib.teams.danklinux.maintainers;
             |                      ^
          298| }
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497110
