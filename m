From: "H2WO4" <H2WO4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tuxedo-drivers: incompatibility with unstable?
Date: Thu, 15 Jan 2026 18:21:41 +0000
Message-ID: <480391.c3756262444@nixpkgs.nixlore.dev>
In-Reply-To: <480391@nixpkgs.nixlore.dev>
References: <480391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480391#issuecomment-3756262444
X-GitHub-Login: H2WO4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm the exact same problem on my machine.

Having either `hardware.tuxedo-rs.enable = true` or `hardware.tuxedo-drivers.enable = true` trigger the same error message.

Here is my full stacktrace:
```

nixos on  main [/!2+12]
zsh ❯ nho switch --show-trace
> Building NixOS configuration
warning: Git tree '/home/user/nixos' is dirty
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixos-system-main-26.05.20260113.1412caf'
         whose name attribute is located at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'buildCommand' of derivation 'nixos-system-main-26.05.20260113.1412caf'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/modules/system/activation/top-level.nix:69:7:
           68|       passAsFile = [ "extraDependencies" ];
           69|       buildCommand = systemBuilder;
             |       ^
           70|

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
         whose name attribute is located at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'buildCommand' of derivation 'etc'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … from call site
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/modules/system/etc/etc.nix:56:11:
           55|         mkdir -p "$out/etc"
           56|         ${lib.concatMapStringsSep "\n" (
             |           ^
           57|           etcEntry:

       … while calling 'concatMapStringsSep'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/strings.nix:261:13:
          260|   concatMapStringsSep =
          261|     sep: f: list:
             |             ^
          262|     concatStringsSep sep (map f list);

       … while calling the 'concatStringsSep' builtin
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/strings.nix:262:5:
          261|     sep: f: list:
          262|     concatStringsSep sep (map f list);
             |     ^
          263|

       … while calling anonymous lambda
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/modules/system/etc/etc.nix:57:11:
           56|         ${lib.concatMapStringsSep "\n" (
           57|           etcEntry:
             |           ^
           58|           lib.escapeShellArgs [

       … from call site
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/modules/system/etc/etc.nix:58:11:
           57|           etcEntry:
           58|           lib.escapeShellArgs [
             |           ^
           59|             "makeEtcEntry"

       … while calling 'concatMapStringsSep'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/strings.nix:261:13:
          260|   concatMapStringsSep =
          261|     sep: f: list:
             |             ^
          262|     concatStringsSep sep (map f list);

       … while calling the 'concatStringsSep' builtin
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/strings.nix:262:5:
          261|     sep: f: list:
          262|     concatStringsSep sep (map f list);
             |     ^
          263|

       … while calling 'escapeShellArg'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/strings.nix:1201:5:
         1200|   escapeShellArg =
         1201|     arg:
             |     ^
         1202|     let

       … while evaluating a branch condition
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/strings.nix:1205:5:
         1204|     in
         1205|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |     ^
         1206|       "'${replaceString "'" "'\\''" string}'"

       … while calling the 'match' builtin
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/strings.nix:1205:8:
         1204|     in
         1205|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |        ^
         1206|       "'${replaceString "'" "'\\''" string}'"

       … while evaluating the second argument passed to builtins.match

       … while calling the 'toString' builtin
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/strings.nix:1203:16:
         1202|     let
         1203|       string = toString arg;
             |                ^
         1204|     in

       … from call site
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/modules/system/etc/etc.nix:61:16:
           60|             # Force local source paths to be added to the store
           61|             "${etcEntry.source}"
             |                ^
           62|             etcEntry.target

       … while calling anonymous lambda
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `environment.etc."systemd/system".source':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1192:5:
         1191|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1192|     mergedValue =
             |     ^
         1193|       if isDefined then

       … while evaluating a branch condition
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1201:14:
         1200|             checkedAndMerged.value
         1201|         else if all (def: type.check def.value) defsFinal then
             |              ^
         1202|           type.merge loc defsFinal

       … while calling the 'all' builtin
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1201:17:
         1200|             checkedAndMerged.value
         1201|         else if all (def: type.check def.value) defsFinal then
             |                 ^
         1202|           type.merge loc defsFinal

       … while calling anonymous lambda
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1201:22:
         1200|             checkedAndMerged.value
         1201|         else if all (def: type.check def.value) defsFinal then
             |                      ^
         1202|           type.merge loc defsFinal

       … from call site
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1201:27:
         1200|             checkedAndMerged.value
         1201|         else if all (def: type.check def.value) defsFinal then
             |                           ^
         1202|           type.merge loc defsFinal

       … while calling 'check'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/types.nix:711:15:
          710|             check =
          711|               x:
             |               ^
          712|               let

       … in the right operand of the AND (&&) operator
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/types.nix:728:15:
          727|               && (inStore == null || inStore == isInStore)
          728|               && (absolute == null || absolute == isAbsolute);
             |               ^
          729|           };

       … in the right operand of the OR (||) operator
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/types.nix:728:36:
          727|               && (inStore == null || inStore == isInStore)
          728|               && (absolute == null || absolute == isAbsolute);
             |                                    ^
          729|           };

       … while calling the 'substring' builtin
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/types.nix:721:30:
          720|                 );
          721|                 isAbsolute = builtins.substring 0 1 (toString x) == "/";
             |                              ^
          722|                 isExpectedType = (

       … while calling the 'toString' builtin
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/types.nix:721:54:
          720|                 );
          721|                 isAbsolute = builtins.substring 0 1 (toString x) == "/";
             |                                                      ^
          722|                 isExpectedType = (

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

       … while evaluating derivation 'system-units'
         whose name attribute is located at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'buildCommand' of derivation 'system-units'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … while calling the 'toString' builtin
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:446:11:
          445|         for i in ${
          446|           toString (
             |           ^
          447|             mapAttrsToList (n: v: v.unit) (

       … while evaluating the first argument passed to builtins.toString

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

       … while evaluating derivation 'unit-systemd-udevd.service'
         whose name attribute is located at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'text' of derivation 'unit-systemd-udevd.service'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:82:11:
           81|           # making the mv operation fail.
           82|           text = optionalString (unit.text != null) unit.text;
             |           ^
           83|           passAsFile = [ "text" ];

       … from call site
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:82:18:
           81|           # making the mv operation fail.
           82|           text = optionalString (unit.text != null) unit.text;
             |                  ^
           83|           passAsFile = [ "text" ];

       … while calling 'optionalString'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/strings.nix:766:26:
          765|   */
          766|   optionalString = cond: string: if cond then string else "";
             |                          ^
          767|

       … while evaluating a branch condition
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/strings.nix:766:34:
          765|   */
          766|   optionalString = cond: string: if cond then string else "";
             |                                  ^
          767|

       … from call site
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:82:34:
           81|           # making the mv operation fail.
           82|           text = optionalString (unit.text != null) unit.text;
             |                                  ^
           83|           passAsFile = [ "text" ];

       … while calling anonymous lambda
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `systemd.units."systemd-udevd.service".text':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1192:5:
         1191|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1192|     mergedValue =
             |     ^
         1193|       if isDefined then

       … while evaluating a branch condition
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1193:7:
         1192|     mergedValue =
         1193|       if isDefined then
             |       ^
         1194|         if type.merge ? v2 then

       … while evaluating the attribute 'values'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1186:9:
         1185|       {
         1186|         values = defsSorted;
             |         ^
         1187|         inherit (defsFiltered) highestPrio;

       … while evaluating a branch condition
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1180:11:
         1179|           # Avoid sorting if we don't have to.
         1180|           if any (def: def.value._type or "" == "order") defsFiltered.values then
             |           ^
         1181|             sortProperties defsFiltered.values

       … while calling the 'any' builtin
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1180:14:
         1179|           # Avoid sorting if we don't have to.
         1180|           if any (def: def.value._type or "" == "order") defsFiltered.values then
             |              ^
         1181|             sortProperties defsFiltered.values

       … while evaluating the attribute 'values'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1360:7:
         1359|     {
         1360|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |       ^
         1361|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1360:16:
         1359|     {
         1360|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |                ^
         1361|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1160:26:
         1159|         # Process mkMerge and mkIf properties.
         1160|         defsNormalized = concatMap (
             |                          ^
         1161|           m:

       … while calling anonymous lambda
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1161:11:
         1160|         defsNormalized = concatMap (
         1161|           m:
             |           ^
         1162|           map (

       … while calling the 'map' builtin
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1162:11:
         1161|           m:
         1162|           map (
             |           ^
         1163|             value:

       … while evaluating definitions from `/nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/modules/system/boot/systemd.nix':

       … from call site
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1171:80:
         1170|               }
         1171|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1172|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1311:5:
         1310|   dischargeProperties =
         1311|     def:
             |     ^
         1312|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1312:5:
         1311|     def:
         1312|     if def._type or "" == "merge" then
             |     ^
         1313|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:805:21:
          804|             inherit (module) file;
          805|             inherit value;
             |                     ^
          806|           }) module.config

       … from call site
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:767:12:
          766|       ;
          767|     text = commonUnitText def (
             |            ^
          768|       ''

       … while calling 'commonUnitText'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:735:10:
          734|   commonUnitText =
          735|     def: lines:
             |          ^
          736|     (settingsToSections { Unit = def.unitConfig; })

       … from call site
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:736:6:
          735|     def: lines:
          736|     (settingsToSections { Unit = def.unitConfig; })
             |      ^
          737|     + lines

       … while calling 'settingsToSections'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:353:5:
          352|   settingsToSections =
          353|     settings:
             |     ^
          354|     concatStringsSep "\n" (

       … while calling the 'concatStringsSep' builtin
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:354:5:
          353|     settings:
          354|     concatStringsSep "\n" (
             |     ^
          355|       mapAttrsToList (section_name: section_attrs: ''

       … while calling anonymous lambda
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:355:37:
          354|     concatStringsSep "\n" (
          355|       mapAttrsToList (section_name: section_attrs: ''
             |                                     ^
          356|         [${section_name}]

       … from call site
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:357:11:
          356|         [${section_name}]
          357|         ${attrsToSection section_attrs}
             |           ^
          358|       '') settings

       … while calling 'attrsToSection'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:340:5:
          339|   attrsToSection =
          340|     as:
             |     ^
          341|     concatStrings (

       … while calling the 'concatStringsSep' builtin
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:341:5:
          340|     as:
          341|     concatStrings (
             |     ^
          342|       concatLists (

       … while calling the 'concatLists' builtin
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:342:7:
          341|     concatStrings (
          342|       concatLists (
             |       ^
          343|         mapAttrsToList (

       … from call site
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:343:9:
          342|       concatLists (
          343|         mapAttrsToList (
             |         ^
          344|           name: value:

       … while calling 'mapAttrsToList'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/attrsets.nix:1085:23:
         1084|   */
         1085|   mapAttrsToList = f: attrs: attrValues (mapAttrs f attrs);
             |                       ^
         1086|

       … while calling the 'attrValues' builtin
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/attrsets.nix:1085:30:
         1084|   */
         1085|   mapAttrsToList = f: attrs: attrValues (mapAttrs f attrs);
             |                              ^
         1086|

       … while calling the 'mapAttrs' builtin
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/attrsets.nix:1085:42:
         1084|   */
         1085|   mapAttrsToList = f: attrs: attrValues (mapAttrs f attrs);
             |                                          ^
         1086|

       … from call site
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:736:34:
          735|     def: lines:
          736|     (settingsToSections { Unit = def.unitConfig; })
             |                                  ^
          737|     + lines

       … while calling anonymous lambda
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `systemd.services.systemd-udevd.unitConfig':

       (15 duplicate frames omitted)

       … in the right operand of the update (//) operator
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:583:11:
          582|           optionalAttrs (config.requires != [ ]) { Requires = toString config.requires; }
          583|           // optionalAttrs (config.wants != [ ]) { Wants = toString config.wants; }
             |           ^
          584|           // optionalAttrs (config.upholds != [ ]) { Upholds = toString config.upholds; }

       … in the right operand of the update (//) operator
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:584:11:
          583|           // optionalAttrs (config.wants != [ ]) { Wants = toString config.wants; }
          584|           // optionalAttrs (config.upholds != [ ]) { Upholds = toString config.upholds; }
             |           ^
          585|           // optionalAttrs (config.after != [ ]) { After = toString config.after; }

       … in the right operand of the update (//) operator
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:585:11:
          584|           // optionalAttrs (config.upholds != [ ]) { Upholds = toString config.upholds; }
          585|           // optionalAttrs (config.after != [ ]) { After = toString config.after; }
             |           ^
          586|           // optionalAttrs (config.before != [ ]) { Before = toString config.before; }

       … in the right operand of the update (//) operator
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:586:11:
          585|           // optionalAttrs (config.after != [ ]) { After = toString config.after; }
          586|           // optionalAttrs (config.before != [ ]) { Before = toString config.before; }
             |           ^
          587|           // optionalAttrs (config.bindsTo != [ ]) { BindsTo = toString config.bindsTo; }

       … in the right operand of the update (//) operator
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:587:11:
          586|           // optionalAttrs (config.before != [ ]) { Before = toString config.before; }
          587|           // optionalAttrs (config.bindsTo != [ ]) { BindsTo = toString config.bindsTo; }
             |           ^
          588|           // optionalAttrs (config.partOf != [ ]) { PartOf = toString config.partOf; }

       … in the right operand of the update (//) operator
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:588:11:
          587|           // optionalAttrs (config.bindsTo != [ ]) { BindsTo = toString config.bindsTo; }
          588|           // optionalAttrs (config.partOf != [ ]) { PartOf = toString config.partOf; }
             |           ^
          589|           // optionalAttrs (config.conflicts != [ ]) { Conflicts = toString config.conflicts; }

       … in the right operand of the update (//) operator
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:589:11:
          588|           // optionalAttrs (config.partOf != [ ]) { PartOf = toString config.partOf; }
          589|           // optionalAttrs (config.conflicts != [ ]) { Conflicts = toString config.conflicts; }
             |           ^
          590|           // optionalAttrs (config.requisite != [ ]) { Requisite = toString config.requisite; }

       … in the right operand of the update (//) operator
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:590:11:
          589|           // optionalAttrs (config.conflicts != [ ]) { Conflicts = toString config.conflicts; }
          590|           // optionalAttrs (config.requisite != [ ]) { Requisite = toString config.requisite; }
             |           ^
          591|           // optionalAttrs (config ? restartTriggers && config.restartTriggers != [ ]) {

       … in the right operand of the update (//) operator
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:591:11:
          590|           // optionalAttrs (config.requisite != [ ]) { Requisite = toString config.requisite; }
          591|           // optionalAttrs (config ? restartTriggers && config.restartTriggers != [ ]) {
             |           ^
          592|             X-Restart-Triggers = "${pkgs.writeText "X-Restart-Triggers-${name}" (

       … in the left operand of the update (//) operator
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:600:11:
          599|           }
          600|           // optionalAttrs (config ? reloadTriggers && config.reloadTriggers != [ ]) {
             |           ^
          601|             X-Reload-Triggers = "${pkgs.writeText "X-Reload-Triggers-${name}" (

       … from call site
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:591:14:
          590|           // optionalAttrs (config.requisite != [ ]) { Requisite = toString config.requisite; }
          591|           // optionalAttrs (config ? restartTriggers && config.restartTriggers != [ ]) {
             |              ^
          592|             X-Restart-Triggers = "${pkgs.writeText "X-Restart-Triggers-${name}" (

       … while calling 'optionalAttrs'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/attrsets.nix:1478:25:
         1477|   */
         1478|   optionalAttrs = cond: as: if cond then as else { };
             |                         ^
         1479|

       … while evaluating a branch condition
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/attrsets.nix:1478:29:
         1477|   */
         1478|   optionalAttrs = cond: as: if cond then as else { };
             |                             ^
         1479|

       … in the right operand of the AND (&&) operator
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:591:54:
          590|           // optionalAttrs (config.requisite != [ ]) { Requisite = toString config.requisite; }
          591|           // optionalAttrs (config ? restartTriggers && config.restartTriggers != [ ]) {
             |                                                      ^
          592|             X-Restart-Triggers = "${pkgs.writeText "X-Restart-Triggers-${name}" (

       … from call site
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/lib/systemd-lib.nix:591:57:
          590|           // optionalAttrs (config.requisite != [ ]) { Requisite = toString config.requisite; }
          591|           // optionalAttrs (config ? restartTriggers && config.restartTriggers != [ ]) {
             |                                                         ^
          592|             X-Restart-Triggers = "${pkgs.writeText "X-Restart-Triggers-${name}" (

       … while calling anonymous lambda
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `systemd.services.systemd-udevd.restartTriggers':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1192:5:
         1191|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1192|     mergedValue =
             |     ^
         1193|       if isDefined then

       … while evaluating the attribute 'value'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/types.nix:769:17:
          768|                 headError = checkDefsForError check loc defs;
          769|                 value = map (x: x.optionalValue.value or x.mergedValue) evals;
             |                 ^
          770|                 valueMeta.list = map (v: v.checkedAndMerged.valueMeta) evals;

       … while calling the 'map' builtin
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/types.nix:769:25:
          768|                 headError = checkDefsForError check loc defs;
          769|                 value = map (x: x.optionalValue.value or x.mergedValue) evals;
             |                         ^
          770|                 valueMeta.list = map (v: v.checkedAndMerged.valueMeta) evals;

       … while calling the 'filter' builtin
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/types.nix:750:25:
          749|               let
          750|                 evals = filter (x: x.optionalValue ? value) (
             |                         ^
          751|                   concatLists (

       … while calling anonymous lambda
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/types.nix:750:33:
          749|               let
          750|                 evals = filter (x: x.optionalValue ? value) (
             |                                 ^
          751|                   concatLists (

       … while evaluating the attribute 'optionalValue'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1256:5:
         1255|
         1256|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |     ^
         1257|   };

       … while evaluating a branch condition
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1256:21:
         1255|
         1256|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |                     ^
         1257|   };

       (8 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/modules/services/hardware/udev.nix':

       … from call site
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1171:80:
         1170|               }
         1171|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1172|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1311:5:
         1310|   dischargeProperties =
         1311|     def:
             |     ^
         1312|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1312:5:
         1311|     def:
         1312|     if def._type or "" == "merge" then
             |     ^
         1313|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/types.nix:759:29:
          758|                             inherit (def) file;
          759|                             value = def';
             |                             ^
          760|                           }

       … while calling the 'elemAt' builtin
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/lists.nix:347:43:
          346|   */
          347|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                           ^
          348|

       … from call site
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/modules/services/hardware/udev.nix:532:27:
          531|     systemd.services.systemd-udevd = {
          532|       restartTriggers = [ config.environment.etc."udev/rules.d".source ];
             |                           ^
          533|       notSocketActivated = true;

       … while calling anonymous lambda
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `environment.etc."udev/rules.d".source':

       (12 duplicate frames omitted)

       … while evaluating derivation 'udev-rules'
         whose name attribute is located at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'buildCommand' of derivation 'udev-rules'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … while calling the 'toString' builtin
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/modules/services/hardware/udev.nix:140:24:
          139|             remoteFile="origin unknown"
          140|             for i in ${toString binPackages}; do
             |                        ^
          141|               for j in "$i"/*/udev/rules.d/*; do

       … from call site
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/modules/services/hardware/udev.nix:502:23:
          501|         systemd = config.systemd.package;
          502|         binPackages = cfg.packages;
             |                       ^
          503|         inherit udevPath udev;

       … while calling anonymous lambda
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `services.udev.packages':

       … while calling the 'map' builtin
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1109:35:
         1108|       # yield a value computed from the definitions
         1109|       value = if opt ? apply then opt.apply res.mergedValue else res.mergedValue;
             |                                   ^
         1110|

       (15 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/modules/hardware/tuxedo-drivers.nix':

       … from call site
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1171:80:
         1170|               }
         1171|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1172|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1311:5:
         1310|   dischargeProperties =
         1311|     def:
             |     ^
         1312|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1312:5:
         1311|     def:
         1312|     if def._type or "" == "merge" then
             |     ^
         1313|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/types.nix:759:29:
          758|                             inherit (def) file;
          759|                             value = def';
             |                             ^
          760|                           }

       … while calling the 'elemAt' builtin
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/lists.nix:347:43:
          346|   */
          347|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                           ^
          348|

       … while calling the 'any' builtin
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/modules/hardware/tuxedo-drivers.nix:98:8:
           97|       lib.mkIf
           98|       (lib.any (v: v != null) cfg.settings)
             |        ^
           99|       (pkgs.writeTextDir "etc/udev/rules.d/90-tuxedo.rules" (

       … while evaluating the second argument passed to builtins.any

       error: expected a list but found a set: { charging-priority = «thunk»; charging-profile = «thunk»; fn-lock = «thunk»; }
┏━ 1 Errors:
 ⋮
┃              |                                   ^
┃          1110|
┃
┃        (15 duplicate frames omitted)
┃
┃        … while evaluating definitions from `/nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/modules/hardware/tuxedo-drivers.nix':
┃
┃        … from call site
┃          at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1171:80:
┃          1170|               }
┃          1171|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
┃              |                                                                                ^
┃          1172|         ) defs;
┃
┃        … while calling 'dischargeProperties'
┃          at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1311:5:
┃          1310|   dischargeProperties =
┃          1311|     def:
┃              |     ^
┃          1312|     if def._type or "" == "merge" then
┃
┃        … while evaluating a branch condition
┃          at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/modules.nix:1312:5:
┃          1311|     def:
┃          1312|     if def._type or "" == "merge" then
┃              |     ^
┃          1313|       concatMap dischargeProperties def.contents
┃
┃        … while evaluating the attribute 'value'
┃          at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/types.nix:759:29:
┃           758|                             inherit (def) file;
┃           759|                             value = def';
┃              |                             ^
┃           760|                           }
┃
┃        … while calling the 'elemAt' builtin
┃          at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/lib/lists.nix:347:43:
┃           346|   */
┃           347|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
┃              |                                           ^
┃           348|
┃
┃        … while calling the 'any' builtin
┃          at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/modules/hardware/tuxedo-drivers.nix:98:8:
┃            97|       lib.mkIf
┃            98|       (lib.any (v: v != null) cfg.settings)
┃              |        ^
┃            99|       (pkgs.writeTextDir "etc/udev/rules.d/90-tuxedo.rules" (
┃
┃        … while evaluating the second argument passed to builtins.any
┃
┃        error: expected a list but found a set: { charging-priority = «thunk»; charging-profile = «thunk»; fn-lock = «thunk»; }
┣━━━
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 19:18:23 after 35s
Error:
   0: Failed to build configuration
   1: Command exited with status Exited(1)

Location:
   src/commands.rs:693
```
</details
