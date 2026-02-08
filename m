From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-required-mounts: fix infinite recursion with userborn
Date: Sun, 08 Feb 2026 06:54:16 +0000
Message-ID: <488199.c3866336387@nixpkgs.nixlore.dev>
In-Reply-To: <488199@nixpkgs.nixlore.dev>
References: <488199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488199#issuecomment-3866336387
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling `services.userborn` and the `programs.nix-required-mounts` nvidia-gpu preset together produces an infinite recursion during evaluation.
See [below](https://github.com/NixOS/nixpkgs/pull/488199#issuecomment-3867552855) regarding `hardware.graphics`.

Reproduction from nixpkgs:
```bash
nix-instantiate --eval -E '
  let
    nixos = import ./nixos/lib/eval-config.nix {
      system = builtins.currentSystem;
      modules = [{
        services.userborn.enable = true;
        hardware.graphics.enable = true;
        programs.nix-required-mounts = {
          enable = true;
          presets.nvidia-gpu.enable = true;
        };
        fileSystems."/".device = "/dev/null";
        boot.loader.grub.enable = false;
      }];
    };
  in builtins.toJSON nixos.config.nix.settings
'
```
log
```sh
error:
       … while calling the 'toJSON' builtin
         at «string»:16:6:
           15|     };
           16|   in builtins.toJSON nixos.config.nix.settings
             |      ^
           17|

       … from call site
         at «string»:16:22:
           15|     };
           16|   in builtins.toJSON nixos.config.nix.settings
             |                      ^
           17|

       … while calling anonymous lambda
         at ./nixpkgs/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at ./nixpkgs/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at ./nixpkgs/lib/modules.nix:284:71:
          283|           # For definitions that have an associated option
          284|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          285|

       … while evaluating the attribute 'value'
         at ./nixpkgs/lib/modules.nix:1160:7:
         1159|     // {
         1160|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1161|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `nix.settings':

       … while evaluating the attribute 'mergedValue'
         at ./nixpkgs/lib/modules.nix:1234:5:
         1233|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1234|     mergedValue =
             |     ^
         1235|       if isDefined then

       … while evaluating the attribute 'value'
         at ./nixpkgs/lib/types.nix:1308:13:
         1307|             headError = checkDefsForError check loc defs;
         1308|             value = configuration.config;
             |             ^
         1309|             valueMeta = { inherit configuration; };

       … while evaluating the attribute 'config'
         at ./nixpkgs/lib/modules.nix:403:9:
          402|         options = checked options;
          403|         config = checked (removeAttrs config [ "_module" ]);
             |         ^
          404|         _module = checked (config._module);

       … while calling the 'seq' builtin
         at ./nixpkgs/lib/modules.nix:403:18:
          402|         options = checked options;
          403|         config = checked (removeAttrs config [ "_module" ]);
             |                  ^
          404|         _module = checked (config._module);

       … while evaluating a branch condition
         at ./nixpkgs/lib/modules.nix:306:9:
          305|       checkUnmatched =
          306|         if config._module.check && config._module.freeformType == null && merged.unmatchedDefns != [ ] then
             |         ^
          307|           let

       … in the left operand of the AND (&&) operator
         at ./nixpkgs/lib/modules.nix:306:72:
          305|       checkUnmatched =
          306|         if config._module.check && config._module.freeformType == null && merged.unmatchedDefns != [ ] then
             |                                                                        ^
          307|           let

       … in the left operand of the AND (&&) operator
         at ./nixpkgs/lib/modules.nix:306:33:
          305|       checkUnmatched =
          306|         if config._module.check && config._module.freeformType == null && merged.unmatchedDefns != [ ] then
             |                                 ^
          307|           let

       … from call site
         at ./nixpkgs/lib/modules.nix:303:11:
          302|         else
          303|           recursiveUpdate freeformConfig declaredConfig;
             |           ^
          304|

       … while calling 'recursiveUpdate'
         at ./nixpkgs/lib/attrsets.nix:1763:10:
         1762|   recursiveUpdate =
         1763|     lhs: rhs:
             |          ^
         1764|     recursiveUpdateUntil (

       … from call site
         at ./nixpkgs/lib/attrsets.nix:1764:5:
         1763|     lhs: rhs:
         1764|     recursiveUpdateUntil (
             |     ^
         1765|       path: lhs: rhs:

       … while calling 'recursiveUpdateUntil'
         at ./nixpkgs/lib/attrsets.nix:1703:16:
         1702|   recursiveUpdateUntil =
         1703|     pred: lhs: rhs:
             |                ^
         1704|     let

       … while calling the 'zipAttrsWith' builtin
         at ./nixpkgs/lib/attrsets.nix:1718:5:
         1717|     in
         1718|     f [ ] [ rhs lhs ];
             |     ^
         1719|

       … from call site
         at ./nixpkgs/lib/modules.nix:294:42:
          293|             in
          294|             if defs == [ ] then { } else declaredConfig._module.freeformType.merge prefix defs;
             |                                          ^
          295|

       … while calling '__functor'
         at ./nixpkgs/lib/types.nix:862:22:
          861|         __functor =
          862|           self: loc: defs:
             |                      ^
          863|           (self.v2 { inherit loc defs; }).value;

       … while evaluating the attribute 'value'
         at ./nixpkgs/lib/types.nix:879:13:
          878|             headError = checkDefsForError check loc defs;
          879|             value = mapAttrs (
             |             ^
          880|               n: v:

       … while calling the 'mapAttrs' builtin
         at ./nixpkgs/lib/types.nix:879:21:
          878|             headError = checkDefsForError check loc defs;
          879|             value = mapAttrs (
             |                     ^
          880|               n: v:

       … from call site
         at ./nixpkgs/lib/types.nix:873:17:
          872|                 # Meaning it is less lazy
          873|                 filterAttrs (n: v: v.optionalValue ? value) (
             |                 ^
          874|                   zipAttrsWith (name: defs: mergeDefinitions (loc ++ [ name ]) elemType defs) (pushPositions defs)

       … while calling 'filterAttrs'
         at ./nixpkgs/lib/attrsets.nix:663:23:
          662|   */
          663|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                       ^
          664|

       … while calling the 'removeAttrs' builtin
         at ./nixpkgs/lib/attrsets.nix:663:28:
          662|   */
          663|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                            ^
          664|

       … while calling the 'filter' builtin
         at ./nixpkgs/lib/attrsets.nix:663:45:
          662|   */
          663|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                             ^
          664|

       … while calling anonymous lambda
         at ./nixpkgs/lib/attrsets.nix:663:53:
          662|   */
          663|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                     ^
          664|

       … in the argument of the not operator
         at ./nixpkgs/lib/attrsets.nix:663:60:
          662|   */
          663|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                            ^
          664|

       … from call site
         at ./nixpkgs/lib/attrsets.nix:663:60:
          662|   */
          663|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                            ^
          664|

       … while calling anonymous lambda
         at ./nixpkgs/lib/types.nix:873:33:
          872|                 # Meaning it is less lazy
          873|                 filterAttrs (n: v: v.optionalValue ? value) (
             |                                 ^
          874|                   zipAttrsWith (name: defs: mergeDefinitions (loc ++ [ name ]) elemType defs) (pushPositions defs)

       … while evaluating the attribute 'optionalValue'
         at ./nixpkgs/lib/modules.nix:1298:5:
         1297|
         1298|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |     ^
         1299|   };

       … while evaluating a branch condition
         at ./nixpkgs/lib/modules.nix:1298:21:
         1297|
         1298|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |                     ^
         1299|   };

       … while evaluating the attribute 'values'
         at ./nixpkgs/lib/modules.nix:1228:9:
         1227|       {
         1228|         values = defsSorted;
             |         ^
         1229|         inherit (defsFiltered) highestPrio;

       … while evaluating a branch condition
         at ./nixpkgs/lib/modules.nix:1222:11:
         1221|           # Avoid sorting if we don't have to.
         1222|           if any (def: def.value._type or "" == "order") defsFiltered.values then
             |           ^
         1223|             sortProperties defsFiltered.values

       … while calling the 'any' builtin
         at ./nixpkgs/lib/modules.nix:1222:14:
         1221|           # Avoid sorting if we don't have to.
         1222|           if any (def: def.value._type or "" == "order") defsFiltered.values then
             |              ^
         1223|             sortProperties defsFiltered.values

       … while evaluating the attribute 'values'
         at ./nixpkgs/lib/modules.nix:1402:7:
         1401|     {
         1402|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |       ^
         1403|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at ./nixpkgs/lib/modules.nix:1402:16:
         1401|     {
         1402|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |                ^
         1403|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at ./nixpkgs/lib/modules.nix:1202:26:
         1201|         # Process mkMerge and mkIf properties.
         1202|         defsNormalized = concatMap (
             |                          ^
         1203|           m:

       … while calling anonymous lambda
         at ./nixpkgs/lib/modules.nix:1203:11:
         1202|         defsNormalized = concatMap (
         1203|           m:
             |           ^
         1204|           map (

       … while calling the 'map' builtin
         at ./nixpkgs/lib/modules.nix:1204:11:
         1203|           m:
         1204|           map (
             |           ^
         1205|             value:

       … while evaluating definitions from `./nixpkgs/nixos/modules/programs/nix-required-mounts.nix':

       … from call site
         at ./nixpkgs/lib/modules.nix:1213:80:
         1212|               }
         1213|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1214|         ) defs;

       … while calling 'dischargeProperties'
         at ./nixpkgs/lib/modules.nix:1353:5:
         1352|   dischargeProperties =
         1353|     def:
             |     ^
         1354|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at ./nixpkgs/lib/modules.nix:1354:5:
         1353|     def:
         1354|     if def._type or "" == "merge" then
             |     ^
         1355|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at ./nixpkgs/lib/types.nix:820:11:
          819|           inherit (def) file;
          820|           value = v;
             |           ^
          821|         }) def.value

       … from call site
         at ./nixpkgs/lib/attrsets.nix:289:73:
          288|       len = length attrPath;
          289|       atDepth = n: if n == len then value else { ${elemAt attrPath n} = atDepth (n + 1); };
             |                                                                         ^
          290|     in

       … while calling 'atDepth'
         at ./nixpkgs/lib/attrsets.nix:289:17:
          288|       len = length attrPath;
          289|       atDepth = n: if n == len then value else { ${elemAt attrPath n} = atDepth (n + 1); };
             |                 ^
          290|     in

       … while evaluating the attribute 'value'
         at ./nixpkgs/lib/modules.nix:847:21:
          846|             inherit (module) file;
          847|             inherit value;
             |                     ^
          848|           }) module.config

       … from call site
         at ./nixpkgs/nixos/modules/programs/nix-required-mounts.nix:113:39:
          112|     lib.mkMerge [
          113|       { nix.settings.pre-build-hook = lib.getExe cfg.package; }
             |                                       ^
          114|       (lib.mkIf cfg.presets.nvidia-gpu.enable {

       … while calling 'getExe'
         at ./nixpkgs/lib/meta.nix:445:5:
          444|   getExe =
          445|     x:
             |     ^
          446|     getExe' x (

       … from call site
         at ./nixpkgs/lib/meta.nix:446:5:
          445|     x:
          446|     getExe' x (
             |     ^
          447|       x.meta.mainProgram or (

       … while calling 'getExe''
         at ./nixpkgs/lib/meta.nix:491:8:
          490|   getExe' =
          491|     x: y:
             |        ^
          492|     assert assertMsg (isDerivation x)

       … while evaluating the attribute 'out.outPath'
         at ./nixpkgs/lib/customisation.nix:428:13:
          427|               drv.${outputName}.drvPath;
          428|             outPath =
             |             ^
          429|               assert condition;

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

       … while evaluating derivation 'nix-required-mounts-0.0.1'
         whose name attribute is located at ./nixpkgs/pkgs/stdenv/generic/make-derivation.nix:536:13

       … while evaluating attribute 'postFixup' of derivation 'nix-required-mounts-0.0.1'
         at ./nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:399:7:
          398|
          399|       postFixup =
             |       ^
          400|         optionalString (!finalAttrs.dontWrapPythonPrograms) ''

       … while evaluating the attribute 'postFixup'
         at ./nixpkgs/pkgs/by-name/ni/nix-required-mounts/package.nix:47:3:
           46|
           47|   postFixup = ''
             |   ^
           48|     wrapProgram $out/bin/${pname} \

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

       … while evaluating derivation 'allowed-patterns.json'
         whose name attribute is located at ./nixpkgs/pkgs/stdenv/generic/make-derivation.nix:536:13

       … while evaluating attribute 'exportReferencesGraph' of derivation 'allowed-patterns.json'
         at ./nixpkgs/pkgs/by-name/ni/nix-required-mounts/closure.nix:15:5:
           14|     nativeBuildInputs = [ python3Packages.python ];
           15|     exportReferencesGraph = builtins.concatMap (
             |     ^
           16|       name:

       … while calling the 'concatMap' builtin
         at ./nixpkgs/pkgs/by-name/ni/nix-required-mounts/closure.nix:15:29:
           14|     nativeBuildInputs = [ python3Packages.python ];
           15|     exportReferencesGraph = builtins.concatMap (
             |                             ^
           16|       name:

       … while calling anonymous lambda
         at ./nixpkgs/pkgs/by-name/ni/nix-required-mounts/closure.nix:16:7:
           15|     exportReferencesGraph = builtins.concatMap (
           16|       name:
             |       ^
           17|       builtins.concatMap (

       … while calling the 'concatMap' builtin
         at ./nixpkgs/pkgs/by-name/ni/nix-required-mounts/closure.nix:17:7:
           16|       name:
           17|       builtins.concatMap (
             |       ^
           18|         path:

       … from call site
         at ./nixpkgs/pkgs/by-name/ni/nix-required-mounts/closure.nix:29:9:
           28|         ]
           29|       ) allowedPatterns.${name}.paths
             |         ^
           30|     ) (builtins.attrNames allowedPatterns);

       … while calling anonymous lambda
         at ./nixpkgs/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at ./nixpkgs/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at ./nixpkgs/lib/modules.nix:284:71:
          283|           # For definitions that have an associated option
          284|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          285|

       … while evaluating the attribute 'value'
         at ./nixpkgs/lib/modules.nix:1160:7:
         1159|     // {
         1160|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1161|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `programs.nix-required-mounts.allowedPatterns.nvidia-gpu.paths':

       … while evaluating the attribute 'mergedValue'
         at ./nixpkgs/lib/modules.nix:1234:5:
         1233|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1234|     mergedValue =
             |     ^
         1235|       if isDefined then

       … while evaluating the attribute 'value'
         at ./nixpkgs/lib/types.nix:770:13:
          769|             headError = checkDefsForError check loc defs;
          770|             value = map (x: x.optionalValue.value or x.mergedValue) evals;
             |             ^
          771|             valueMeta.list = map (v: v.checkedAndMerged.valueMeta) evals;

       … while calling the 'map' builtin
         at ./nixpkgs/lib/types.nix:770:21:
          769|             headError = checkDefsForError check loc defs;
          770|             value = map (x: x.optionalValue.value or x.mergedValue) evals;
             |                     ^
          771|             valueMeta.list = map (v: v.checkedAndMerged.valueMeta) evals;

       … while calling the 'filter' builtin
         at ./nixpkgs/lib/types.nix:751:21:
          750|           let
          751|             evals = filter (x: x.optionalValue ? value) (
             |                     ^
          752|               concatLists (

       … while calling anonymous lambda
         at ./nixpkgs/lib/types.nix:751:29:
          750|           let
          751|             evals = filter (x: x.optionalValue ? value) (
             |                             ^
          752|               concatLists (

       (14 duplicate frames omitted)

       … while evaluating the attribute 'value'
         at ./nixpkgs/lib/types.nix:760:25:
          759|                         inherit (def) file;
          760|                         value = def';
             |                         ^
          761|                       }

       … while calling the 'elemAt' builtin
         at ./nixpkgs/lib/lists.nix:347:43:
          346|   */
          347|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                           ^
          348|

       … from call site
         at ./nixpkgs/nixos/modules/programs/nix-required-mounts.nix:53:5:
           52|     pkgs.addDriverRunpath.driverLink
           53|     config.systemd.tmpfiles.settings.graphics-driver."/run/opengl-driver"."L+".argument
             |     ^
           54|

       … while calling anonymous lambda
         at ./nixpkgs/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at ./nixpkgs/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at ./nixpkgs/lib/modules.nix:284:71:
          283|           # For definitions that have an associated option
          284|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          285|

       … while evaluating the attribute 'value'
         at ./nixpkgs/lib/modules.nix:1160:7:
         1159|     // {
         1160|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1161|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `systemd.tmpfiles.settings':

       (21 duplicate frames omitted)

       … while evaluating definitions from `./nixpkgs/nixos/modules/services/system/userborn.nix':

       … from call site
         at ./nixpkgs/lib/modules.nix:1213:80:
         1212|               }
         1213|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1214|         ) defs;

       … while calling 'dischargeProperties'
         at ./nixpkgs/lib/modules.nix:1353:5:
         1352|   dischargeProperties =
         1353|     def:
             |     ^
         1354|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at ./nixpkgs/lib/modules.nix:1354:5:
         1353|     def:
         1354|     if def._type or "" == "merge" then
             |     ^
         1355|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at ./nixpkgs/lib/types.nix:820:11:
          819|           inherit (def) file;
          820|           value = v;
             |           ^
          821|         }) def.value

       … from call site
         at ./nixpkgs/nixos/modules/services/system/userborn.nix:121:9:
          120|       tmpfiles.settings.home-directories =
          121|         lib.mapAttrs'
             |         ^
          122|           (

       … while calling 'mapAttrs''
         at ./nixpkgs/lib/attrsets.nix:1051:18:
         1050|   */
         1051|   mapAttrs' = f: set: listToAttrs (mapAttrsToList f set);
             |                  ^
         1052|

       … while calling the 'listToAttrs' builtin
         at ./nixpkgs/lib/attrsets.nix:1051:23:
         1050|   */
         1051|   mapAttrs' = f: set: listToAttrs (mapAttrsToList f set);
             |                       ^
         1052|

       … from call site
         at ./nixpkgs/lib/attrsets.nix:1051:36:
         1050|   */
         1051|   mapAttrs' = f: set: listToAttrs (mapAttrsToList f set);
             |                                    ^
         1052|

       … while calling 'mapAttrsToList'
         at ./nixpkgs/lib/attrsets.nix:1085:23:
         1084|   */
         1085|   mapAttrsToList = f: attrs: attrValues (mapAttrs f attrs);
             |                       ^
         1086|

       … while calling the 'attrValues' builtin
         at ./nixpkgs/lib/attrsets.nix:1085:30:
         1084|   */
         1085|   mapAttrsToList = f: attrs: attrValues (mapAttrs f attrs);
             |                              ^
         1086|

       … while calling the 'mapAttrs' builtin
         at ./nixpkgs/lib/attrsets.nix:1085:42:
         1084|   */
         1085|   mapAttrsToList = f: attrs: attrValues (mapAttrs f attrs);
             |                                          ^
         1086|

       … from call site
         at ./nixpkgs/nixos/modules/services/system/userborn.nix:133:13:
          132|           (
          133|             lib.filterAttrs (
             |             ^
          134|               _username: opts: opts.enable && opts.createHome && opts.home != "/var/empty"

       … while calling 'filterAttrs'
         at ./nixpkgs/lib/attrsets.nix:663:23:
          662|   */
          663|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                       ^
          664|

       … while calling the 'removeAttrs' builtin
         at ./nixpkgs/lib/attrsets.nix:663:28:
          662|   */
          663|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                            ^
          664|

       … from call site
         at ./nixpkgs/nixos/modules/services/system/userborn.nix:135:15:
          134|               _username: opts: opts.enable && opts.createHome && opts.home != "/var/empty"
          135|             ) userCfg.users
             |               ^
          136|           );

       … while calling anonymous lambda
         at ./nixpkgs/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at ./nixpkgs/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at ./nixpkgs/lib/modules.nix:284:71:
          283|           # For definitions that have an associated option
          284|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          285|

       … while evaluating the attribute 'value'
         at ./nixpkgs/lib/modules.nix:1160:7:
         1159|     // {
         1160|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1161|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `users.users':

       … while evaluating the attribute 'mergedValue'
         at ./nixpkgs/lib/modules.nix:1234:5:
         1233|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1234|     mergedValue =
             |     ^
         1235|       if isDefined then

       … while evaluating a branch condition
         at ./nixpkgs/lib/modules.nix:1235:7:
         1234|     mergedValue =
         1235|       if isDefined then
             |       ^
         1236|         if type.merge ? v2 then

       (8 duplicate frames omitted)

       … while evaluating definitions from `./nixpkgs/nixos/modules/services/system/nix-daemon.nix':

       … from call site
         at ./nixpkgs/lib/modules.nix:1213:80:
         1212|               }
         1213|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1214|         ) defs;

       … while calling 'dischargeProperties'
         at ./nixpkgs/lib/modules.nix:1353:5:
         1352|   dischargeProperties =
         1353|     def:
             |     ^
         1354|     if def._type or "" == "merge" then

       … from call site
         at ./nixpkgs/lib/modules.nix:1358:31:
         1357|       if isBool def.condition then
         1358|         if def.condition then dischargeProperties def.content else [ ]
             |                               ^
         1359|       else

       … while calling 'dischargeProperties'
         at ./nixpkgs/lib/modules.nix:1353:5:
         1352|   dischargeProperties =
         1353|     def:
             |     ^
         1354|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at ./nixpkgs/lib/modules.nix:1354:5:
         1353|     def:
         1354|     if def._type or "" == "merge" then
             |     ^
         1355|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'content'
         at ./nixpkgs/lib/modules.nix:1513:23:
         1512|     _type = "if";
         1513|     inherit condition content;
             |                       ^
         1514|   };

       … while calling the 'listToAttrs' builtin
         at ./nixpkgs/nixos/modules/services/system/nix-daemon.nix:36:17:
           35|
           36|   nixbldUsers = lib.listToAttrs (map makeNixBuildUser (lib.range 1 cfg.nrBuildUsers));
             |                 ^
           37|

       … while calling the 'map' builtin
         at ./nixpkgs/nixos/modules/services/system/nix-daemon.nix:36:34:
           35|
           36|   nixbldUsers = lib.listToAttrs (map makeNixBuildUser (lib.range 1 cfg.nrBuildUsers));
             |                                  ^
           37|

       … from call site
         at ./nixpkgs/nixos/modules/services/system/nix-daemon.nix:36:56:
           35|
           36|   nixbldUsers = lib.listToAttrs (map makeNixBuildUser (lib.range 1 cfg.nrBuildUsers));
             |                                                        ^
           37|

       … while calling 'range'
         at ./nixpkgs/lib/lists.nix:873:18:
          872|   */
          873|   range = first: last: if first > last then [ ] else genList (n: first + n) (last - first + 1);
             |                  ^
          874|

       … while evaluating a branch condition
         at ./nixpkgs/lib/lists.nix:873:24:
          872|   */
          873|   range = first: last: if first > last then [ ] else genList (n: first + n) (last - first + 1);
             |                        ^
          874|

       … while calling the 'lessThan' builtin
         at ./nixpkgs/lib/lists.nix:873:33:
          872|   */
          873|   range = first: last: if first > last then [ ] else genList (n: first + n) (last - first + 1);
             |                                 ^
          874|

       … from call site
         at ./nixpkgs/nixos/modules/services/system/nix-daemon.nix:36:68:
           35|
           36|   nixbldUsers = lib.listToAttrs (map makeNixBuildUser (lib.range 1 cfg.nrBuildUsers));
             |                                                                    ^
           37|

       … while calling anonymous lambda
         at ./nixpkgs/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at ./nixpkgs/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at ./nixpkgs/lib/modules.nix:284:71:
          283|           # For definitions that have an associated option
          284|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          285|

       … while evaluating the attribute 'value'
         at ./nixpkgs/lib/modules.nix:1160:7:
         1159|     // {
         1160|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1161|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `nix.nrBuildUsers':

       … while evaluating the attribute 'mergedValue'
         at ./nixpkgs/lib/modules.nix:1234:5:
         1233|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1234|     mergedValue =
             |     ^
         1235|       if isDefined then

       … while evaluating a branch condition
         at ./nixpkgs/lib/modules.nix:1235:7:
         1234|     mergedValue =
         1235|       if isDefined then
             |       ^
         1236|         if type.merge ? v2 then

       … while evaluating the attribute 'values'
         at ./nixpkgs/lib/modules.nix:1228:9:
         1227|       {
         1228|         values = defsSorted;
             |         ^
         1229|         inherit (defsFiltered) highestPrio;

       … while evaluating a branch condition
         at ./nixpkgs/lib/modules.nix:1222:11:
         1221|           # Avoid sorting if we don't have to.
         1222|           if any (def: def.value._type or "" == "order") defsFiltered.values then
             |           ^
         1223|             sortProperties defsFiltered.values

       … while calling the 'any' builtin
         at ./nixpkgs/lib/modules.nix:1222:14:
         1221|           # Avoid sorting if we don't have to.
         1222|           if any (def: def.value._type or "" == "order") defsFiltered.values then
             |              ^
         1223|             sortProperties defsFiltered.values

       … while calling anonymous lambda
         at ./nixpkgs/lib/modules.nix:1222:19:
         1221|           # Avoid sorting if we don't have to.
         1222|           if any (def: def.value._type or "" == "order") defsFiltered.values then
             |                   ^
         1223|             sortProperties defsFiltered.values

       … while evaluating the attribute 'value._type'
         at ./nixpkgs/lib/modules.nix:1399:67:
         1398|       strip =
         1399|         def: if def.value._type or "" == "override" then def // { value = def.value.content; } else def;
             |                                                                   ^
         1400|     in

       … while evaluating the attribute 'value.content'
         at ./nixpkgs/lib/modules.nix:1532:22:
         1531|     _type = "override";
         1532|     inherit priority content;
             |                      ^
         1533|   };

       … while evaluating a branch condition
         at ./nixpkgs/nixos/modules/services/system/nix-daemon.nix:259:7:
          258|     nix.nrBuildUsers = lib.mkDefault (
          259|       if cfg.settings.auto-allocate-uids or false then
             |       ^
          260|         0

       … from call site
         at ./nixpkgs/nixos/modules/services/system/nix-daemon.nix:259:10:
          258|     nix.nrBuildUsers = lib.mkDefault (
          259|       if cfg.settings.auto-allocate-uids or false then
             |          ^
          260|         0

       … while calling anonymous lambda
         at ./nixpkgs/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at ./nixpkgs/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at ./nixpkgs/lib/modules.nix:284:71:
          283|           # For definitions that have an associated option
          284|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          285|

       … while evaluating the attribute 'value'
         at ./nixpkgs/lib/modules.nix:1160:7:
         1159|     // {
         1160|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1161|       inherit (res.defsFinal') highestPrio;

       error: infinite recursion encountered
       at ./nixpkgs/lib/modules.nix:1160:7:
         1159|     // {
         1160|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1161|       inherit (res.defsFinal') highestPrio;

```
`nix-required-mounts` reads `config.systemd.tmpfiles.settings.graphics-driver` in its `driverPaths` computation. Merging `systemd.tmpfiles.settings` forces evaluation of all conditional contributors, including `userborn.nix`, which iterates `config.users.users` for its `home-directories` entry. `nix-daemon` contributes `nixbldUsers` to `users.users` gated on `nix.settings.auto-allocate-uids`, and `nix-required-mounts` itself contributes to `nix.settings` — closing the cycle:
```
nix-required-mounts (driverPaths)
  → systemd.tmpfiles.settings
  → userborn (home-directories iterates users.users)
  → nix-daemon (nixbldUsers from nix.nrBuildUsers)
  → nix.settings
  → nix-required-mounts
```
---

The `driverPaths` read through `systemd.tmpfiles.settings` is an indirect reference to a `buildEnv` derivation computed from `hardware.graphics.package` and `extraPackages` in `hardware/graphics.nix`. [This change set](https://github.com/cameronraysmith/nixpkgs/tree/fix-userborn-nrm-recursion-driverSearchPath) (now superseded on this PR below) exposes that derivation as the internal option `hardware.graphics.driverSearchPath` and reads from it directly in `nix-required-mounts`, breaking the cycle. The tmpfiles entry for `/run/opengl-driver` is also routed through `cfg.driverSearchPath` so that both consumers see the same value if the option is overridden by another module.

A pure-eval regression test (`nix-required-mounts-eval`) instantiates a nixos config with all three features enabled. Successful evaluation is the primary check. The test also asserts two invariants: that `toString config.hardware.graphics.driverSearchPath` equals the tmpfiles symlink target for `/run/opengl-driver` (confirming the fix is behavior-preserving), and that `driverSearchPath` appears in the nvidia-gpu pattern paths (confirming the new option is wired into `nix-required-mounts`).

---

Context: [srvos#575](https://github.com/nix-community/srvos/pull/575) enabled `services.userborn` by default, surfacing this cycle for anyone using it with the `nvidia-gpu` preset.
