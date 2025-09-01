From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/zigbee2mqtt: evaluation failure
Date: Mon, 01 Sep 2025 18:17:56 +0000
Message-ID: <439276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439276
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Unable to use zigbee2mqtt module due to a failure in the yaml configuration generation.

### Steps to reproduce

Try to use the module with the following config:
```nix
  services.zigbee2mqtt = {
    enable = true;
    dataDir = "/var/lib/zigbee2mqtt";
    settings = {
      homeassistant = true;
      availability = true;
      permit_join = false;
      serial.port = "/dev/sonoff_zigbee";
      serial.adapter = "ember";

      mqtt.server = "mqtt://127.0.0.1:12343";
      mqtt.version = 5;

      frontend = {
        port = 12344;
        host = "127.0.0.1";
        url = "https://z2m.hass.lan";
      };

      external_converters = [ "TS0601_TZE200_lawxy9e2.js" ];
    };
  };
```
### Expected behaviour

Configuration evaluates normally and builds.

### Screenshots

_No response_

### Relevant log output
```console
error (ignored): error:
       … while checking the derivation 'checks.x86_64-linux.deploy-activate'

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'deploy-rs-check-activate'
         whose name attribute is located at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/pkgs/stdenv/generic/make-derivation.nix:538:13

       … while evaluating attribute 'buildCommand' of derivation 'deploy-rs-check-activate'
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … while calling the 'concatStringsSep' builtin
         at /nix/store/bq7fshk1vnd6z17jsyz8kspdfk1dap93-source/flake.nix:131:28:
          130|               final.runCommand "deploy-rs-check-activate" { } ''
          131|                 for x in ${builtins.concatStringsSep " " (map (p: builtins.concatStringsSep ":" p) profiles)}; do
             |                            ^
          132|                   profile_path=$(echo $x | cut -f1 -d:)

       … while calling anonymous lambda
         at /nix/store/bq7fshk1vnd6z17jsyz8kspdfk1dap93-source/flake.nix:131:64:
          130|               final.runCommand "deploy-rs-check-activate" { } ''
          131|                 for x in ${builtins.concatStringsSep " " (map (p: builtins.concatStringsSep ":" p) profiles)}; do
             |                                                                ^
          132|                   profile_path=$(echo $x | cut -f1 -d:)

       … while calling the 'concatStringsSep' builtin
         at /nix/store/bq7fshk1vnd6z17jsyz8kspdfk1dap93-source/flake.nix:131:67:
          130|               final.runCommand "deploy-rs-check-activate" { } ''
          131|                 for x in ${builtins.concatStringsSep " " (map (p: builtins.concatStringsSep ":" p) profiles)}; do
             |                                                                   ^
          132|                   profile_path=$(echo $x | cut -f1 -d:)

       … while calling the 'toString' builtin
         at /nix/store/bq7fshk1vnd6z17jsyz8kspdfk1dap93-source/flake.nix:128:143:
          127|               let
          128|                 profiles = builtins.concatLists (final.lib.mapAttrsToList (nodeName: node: final.lib.mapAttrsToList (profileName: profile: [ (toString profile.path) nodeName profileName ]) node.profiles) deploy.nodes);
             |                                                                                                                                               ^
          129|               in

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

       … while evaluating the derivation attribute 'name'
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/pkgs/stdenv/generic/make-derivation.nix:538:13:
          537|           // {
          538|             ${if (attrs ? name || (attrs ? pname && attrs ? version)) then "name" else null} =
             |             ^
          539|               let

       … while evaluating the `name` attribute passed to builtins.derivationStrict

       … from call site
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/pkgs/stdenv/generic/make-derivation.nix:554:15:
          553|               in
          554|               lib.strings.sanitizeDerivationName (
             |               ^
          555|                 if attrs ? name then

       … while calling anonymous lambda
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/strings.nix:2931:5:
         2930|     in
         2931|     string:
             |     ^
         2932|     # First detect the common case of already valid strings, to speed those up

       … while evaluating a branch condition
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/strings.nix:2933:5:
         2932|     # First detect the common case of already valid strings, to speed those up
         2933|     if stringLength string <= 207 && okRegex string != null then
             |     ^
         2934|       unsafeDiscardStringContext string

       … in the left operand of the AND (&&) operator
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/strings.nix:2933:35:
         2932|     # First detect the common case of already valid strings, to speed those up
         2933|     if stringLength string <= 207 && okRegex string != null then
             |                                   ^
         2934|       unsafeDiscardStringContext string

       … in the argument of the not operator
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/strings.nix:2933:28:
         2932|     # First detect the common case of already valid strings, to speed those up
         2933|     if stringLength string <= 207 && okRegex string != null then
             |                            ^
         2934|       unsafeDiscardStringContext string

       … while calling the 'lessThan' builtin
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/strings.nix:2933:28:
         2932|     # First detect the common case of already valid strings, to speed those up
         2933|     if stringLength string <= 207 && okRegex string != null then
             |                            ^
         2934|       unsafeDiscardStringContext string

       … while calling the 'stringLength' builtin
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/strings.nix:2933:8:
         2932|     # First detect the common case of already valid strings, to speed those up
         2933|     if stringLength string <= 207 && okRegex string != null then
             |        ^
         2934|       unsafeDiscardStringContext string

       … while evaluating the attribute 'name'
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/pkgs/build-support/trivial-builders/default.nix:80:30:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                              ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … from call site
         at /nix/store/bq7fshk1vnd6z17jsyz8kspdfk1dap93-source/flake.nix:96:15:
           95|               })
           96|               base.config.system.build.toplevel
             |               ^
           97|               ''

       … while calling anonymous lambda
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/attrsets.nix:1539:14:
         1538|         zipAttrsWith (
         1539|           n: values:
             |              ^
         1540|           let

       … while calling the 'head' builtin
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/attrsets.nix:1544:13:
         1543|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1544|             head values
             |             ^
         1545|           else

       … while calling anonymous lambda
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/attrsets.nix:1192:17:
         1191|         mapAttrs (
         1192|           name: value:
             |                 ^
         1193|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/attrsets.nix:1193:85:
         1192|           name: value:
         1193|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1194|         );

       … while calling anonymous lambda
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:1166:5:
         1165|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1166|     mergedValue =
             |     ^
         1167|       if isDefined then

       … while evaluating a branch condition
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:1167:7:
         1166|     mergedValue =
         1167|       if isDefined then
             |       ^
         1168|         if type.merge ? v2 then

       … while evaluating the attribute 'values'
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:1160:9:
         1159|       {
         1160|         values = defs''';
             |         ^
         1161|         inherit (defs'') highestPrio;

       … while evaluating a branch condition
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:1154:11:
         1153|           # Avoid sorting if we don't have to.
         1154|           if any (def: def.value._type or "" == "order") defs''.values then
             |           ^
         1155|             sortProperties defs''.values

       … while calling the 'any' builtin
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:1154:14:
         1153|           # Avoid sorting if we don't have to.
         1154|           if any (def: def.value._type or "" == "order") defs''.values then
             |              ^
         1155|             sortProperties defs''.values

       … while evaluating the attribute 'values'
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:1331:7:
         1330|     {
         1331|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |       ^
         1332|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:1331:16:
         1330|     {
         1331|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |                ^
         1332|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:1134:17:
         1133|         # Process mkMerge and mkIf properties.
         1134|         defs' = concatMap (
             |                 ^
         1135|           m:

       … while calling anonymous lambda
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:1135:11:
         1134|         defs' = concatMap (
         1135|           m:
             |           ^
         1136|           map (

       … while calling the 'map' builtin
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:1136:11:
         1135|           m:
         1136|           map (
             |           ^
         1137|             value:

       … while evaluating definitions from `/nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/nixos/modules/system/activation/top-level.nix':

       … from call site
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:1145:80:
         1144|               }
         1145|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1146|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:1282:5:
         1281|   dischargeProperties =
         1282|     def:
             |     ^
         1283|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:1283:5:
         1282|     def:
         1283|     if def._type or "" == "merge" then
             |     ^
         1284|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:805:21:
          804|             inherit (module) file;
          805|             inherit value;
             |                     ^
          806|           }) module.config

       … from call site
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/nixos/modules/system/activation/top-level.nix:80:26:
           79|   # Handle assertions and warnings
           80|   baseSystemAssertWarn = lib.asserts.checkAssertWarn config.assertions config.warnings baseSystem;
             |                          ^
           81|

       … while calling 'checkAssertWarn'
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/asserts.nix:193:27:
          192|   checkAssertWarn =
          193|     assertions: warnings: val:
             |                           ^
          194|     let

       … from call site
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/asserts.nix:200:7:
          199|     else
          200|       showWarnings warnings val;
             |       ^
          201|

       … while calling 'showWarnings'
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/trivial.nix:962:28:
          961|
          962|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                            ^
          963|

       … from call site
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/trivial.nix:962:33:
          961|
          962|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                                 ^
          963|

       … while calling 'foldr'
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/lists.nix:139:14:
          138|   foldr =
          139|     op: nul: list:
             |              ^
          140|     let

       … from call site
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/lists.nix:144:5:
          143|     in
          144|     fold' 0;
             |     ^
          145|

       … while calling 'fold''
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/lists.nix:142:15:
          141|       len = length list;
          142|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));
             |               ^
          143|     in

       … while evaluating a branch condition
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/lists.nix:142:18:
          141|       len = length list;
          142|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));
             |                  ^
          143|     in

       … while calling the 'length' builtin
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/lists.nix:141:13:
          140|     let
          141|       len = length list;
             |             ^
          142|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));

       … from call site
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/nixos/modules/system/activation/top-level.nix:80:72:
           79|   # Handle assertions and warnings
           80|   baseSystemAssertWarn = lib.asserts.checkAssertWarn config.assertions config.warnings baseSystem;
             |                                                                        ^
           81|

       … while calling anonymous lambda
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/attrsets.nix:1192:17:
         1191|         mapAttrs (
         1192|           name: value:
             |                 ^
         1193|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/attrsets.nix:1193:85:
         1192|           name: value:
         1193|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1194|         );

       … while calling anonymous lambda
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `warnings':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/nixos/modules/system/boot/systemd.nix':

       … from call site
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:1145:80:
         1144|               }
         1145|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1146|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:1282:5:
         1281|   dischargeProperties =
         1282|     def:
             |     ^
         1283|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:1283:5:
         1282|     def:
         1283|     if def._type or "" == "merge" then
             |     ^
         1284|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:805:21:
          804|             inherit (module) file;
          805|             inherit value;
             |                     ^
          806|           }) module.config

       … while calling the 'concatLists' builtin
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/nixos/modules/system/boot/systemd.nix:490:7:
          489|       in
          490|       concatLists (
             |       ^
          491|         mapAttrsToList (

       … while calling anonymous lambda
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/nixos/modules/system/boot/systemd.nix:492:17:
          491|         mapAttrsToList (
          492|           name: service:
             |                 ^
          493|           let

       … while calling the 'concatLists' builtin
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/nixos/modules/system/boot/systemd.nix:498:11:
          497|           in
          498|           concatLists [
             |           ^
          499|             (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))

       … from call site
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/nixos/modules/system/boot/systemd.nix:499:14:
          498|           concatLists [
          499|             (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))
             |              ^
          500|               "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'"

       … while calling 'optional'
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/lists.nix:777:20:
          776|   */
          777|   optional = cond: elem: if cond then [ elem ] else [ ];
             |                    ^
          778|

       … while evaluating a branch condition
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/lists.nix:777:26:
          776|   */
          777|   optional = cond: elem: if cond then [ elem ] else [ ];
             |                          ^
          778|

       … in the left operand of the AND (&&) operator
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/nixos/modules/system/boot/systemd.nix:499:42:
          498|           concatLists [
          499|             (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))
             |                                          ^
          500|               "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'"

       … from call site
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/nixos/modules/system/boot/systemd.nix:494:20:
          493|           let
          494|             type = service.serviceConfig.Type or "";
             |                    ^
          495|             restart = service.serviceConfig.Restart or "no";

       … while calling anonymous lambda
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/attrsets.nix:1192:17:
         1191|         mapAttrs (
         1192|           name: value:
             |                 ^
         1193|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/attrsets.nix:1193:85:
         1192|           name: value:
         1193|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1194|         );

       … while calling anonymous lambda
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `systemd.services.zigbee2mqtt.serviceConfig':

       (13 duplicate frames omitted)

       … while evaluating a branch condition
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:1286:7:
         1285|     else if def._type or "" == "if" then
         1286|       if isBool def.condition then
             |       ^
         1287|         if def.condition then dischargeProperties def.content else [ ]

       … while calling the 'isBool' builtin
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:1286:10:
         1285|     else if def._type or "" == "if" then
         1286|       if isBool def.condition then
             |          ^
         1287|         if def.condition then dischargeProperties def.content else [ ]

       … while evaluating the attribute 'condition'
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:1442:13:
         1441|     _type = "if";
         1442|     inherit condition content;
             |             ^
         1443|   };

       … while evaluating the attribute 'condition'
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:1442:13:
         1441|     _type = "if";
         1442|     inherit condition content;
             |             ^
         1443|   };

       … from call site
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/nixos/lib/systemd-unit-options.nix:485:16:
          484|       config = mkMerge [
          485|         (mkIf (config.preStart != "") rec {
             |                ^
          486|           jobScripts = makeJobScript {

       … while calling anonymous lambda
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/attrsets.nix:1192:17:
         1191|         mapAttrs (
         1192|           name: value:
             |                 ^
         1193|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/attrsets.nix:1193:85:
         1192|           name: value:
         1193|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1194|         );

       … while calling anonymous lambda
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `systemd.services.zigbee2mqtt.preStart':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/nixos/modules/services/home-automation/zigbee2mqtt.nix':

       (6 duplicate frames omitted)

       … while evaluating derivation 'zigbee2mqtt.yaml'
         whose name attribute is located at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/pkgs/stdenv/generic/make-derivation.nix:538:13

       … while evaluating attribute 'value' of derivation 'zigbee2mqtt.yaml'
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/pkgs/pkgs-lib/formats.nix:173:15:
          172|               nativeBuildInputs = [ remarshal_0_17 ];
          173|               value = builtins.toJSON value;
             |               ^
          174|               passAsFile = [ "value" ];

       … while calling the 'toJSON' builtin
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/pkgs/pkgs-lib/formats.nix:173:23:
          172|               nativeBuildInputs = [ remarshal_0_17 ];
          173|               value = builtins.toJSON value;
             |                       ^
          174|               passAsFile = [ "value" ];

       … while evaluating attribute 'homeassistant'

       … while calling anonymous lambda
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/types.nix:848:22:
          847|                 value = mapAttrs (
          848|                   n: v:
             |                      ^
          849|                   if lazy then

       … while evaluating the attribute 'optionalValue.value'
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:1227:41:
         1226|
         1227|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |                                         ^
         1228|   };

       … from call site
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/modules.nix:1176:11:
         1175|         else if all (def: type.check def.value) defsFinal then
         1176|           type.merge loc defsFinal
             |           ^
         1177|         else

       … while calling 'merge'
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/types.nix:1044:18:
         1043|           merge =
         1044|             loc: defs:
             |                  ^
         1045|             let

       … from call site
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/types.nix:1053:15:
         1052|             else
         1053|               elemType.merge loc defs;
             |               ^
         1054|           emptyValue = {

       … while calling '__functor'
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/types.nix:1419:26:
         1418|             __functor =
         1419|               self: loc: defs:
             |                          ^
         1420|               (self.v2 { inherit loc defs; }).value;

       … while evaluating the attribute 'value'
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/types.nix:1456:23:
         1455|                       };
         1456|                       value = abort "(t.merge.v2 defs).value must only be accessed when `.headError == null`. This is a bug in code that consumes a module system type.";
             |                       ^
         1457|                     };

       … while calling the 'abort' builtin
         at /nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source/lib/types.nix:1456:31:
         1455|                       };
         1456|                       value = abort "(t.merge.v2 defs).value must only be accessed when `.headError == null`. This is a bug in code that consumes a module system type.";
             |                               ^
         1457|                     };

       error: evaluation aborted with the following error message: '(t.merge.v2 defs).value must only be accessed when `.headError == null`. This is a bug in code that consumes a module system type.'
```
### Additional context

_No response_

### System metadata

N/A

Error showed up even after updating to latest unstable:
```
'github:nixos/nixpkgs/d7600c775f877cd87b4f5a831c28aa94137377aa?narHash=sha256-tlOn88coG5fzdyqz6R93SQL5Gpq%2Bm/DsWpekNFhqPQk%3D' (2025-08-30)
```
### Notify maintainers

@mweinelt @bjornfor

There was no `meta.maintainers` in the module so I've mentioned the last 3 to touch it.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/439276
