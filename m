From: "ShooTeX" <ShooTeX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: acl: unavailable for arm64-apple-darwin, breaking darwin-system build
Date: Mon, 14 Jul 2025 18:51:36 +0000
Message-ID: <425180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425180
X-GitHub-Login: ShooTeX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I'm encountering an error while building my darwin-system configuration using Nix and nix-darwin. The error appears to stem from the acl package not being available for this platform. Could be related to #424291 and #401364 but i'm not sure. Only happens after updating nixpkgs.

### Steps to reproduce

try activating darwin-system-25.11.e04a388

### Expected behaviour

it should work

### Screenshots

_No response_

### Relevant log output
```console
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'darwin-system-25.11.e04a388'
         whose name attribute is located at /nix/store/9g7vwfbsk7hcp12vrm8a82cnv6y9v8fb-source/pkgs/stdenv/generic/make-derivation.nix:468:13

       … while evaluating attribute 'activationScript' of derivation 'darwin-system-25.11.e04a388'
         at /nix/store/hfdckhk2m6azhhdf7msn0nvhvcgzl30y-source/modules/system/default.nix:89:7:
           88|
           89|       activationScript = cfg.activationScripts.script.text;
             |       ^
           90|

       … while evaluating the option `system.activationScripts.script.text':

       … while evaluating definitions from `/nix/store/hfdckhk2m6azhhdf7msn0nvhvcgzl30y-source/modules/system/activation-scripts.nix':

       … while evaluating the option `system.activationScripts.postActivation.text':

       … while evaluating definitions from `/nix/store/y65vjjqa4ymvy0a1hgvjx5qpi68ga8xi-source/nix-darwin':

       … while evaluating the option `home-manager.users.stx.home.activation.checkFilesChanged.data':

       … while evaluating definitions from `/nix/store/y65vjjqa4ymvy0a1hgvjx5qpi68ga8xi-source/modules/files.nix':

       … while evaluating the option `home-manager.users.stx.home.file."Library/Fonts/.home-manager-fonts-version".onChange':

       … while evaluating definitions from `/nix/store/y65vjjqa4ymvy0a1hgvjx5qpi68ga8xi-source/modules/targets/darwin/fonts.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘acl-2.3.2’ in /nix/store/9g7vwfbsk7hcp12vrm8a82cnv6y9v8fb-source/pkgs/development/libraries/acl/default.nix:41 is not available on the requested hostPlatform:
         hostPlatform.config = "arm64-apple-darwin"
         package.meta.platforms = [
           "aarch64-linux"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "i686-linux"
           "loongarch64-linux"
           "m68k-linux"
           "microblaze-linux"
           "microblazeel-linux"
           "mips-linux"
           "mips64-linux"
           "mips64el-linux"
           "mipsel-linux"
           "powerpc64-linux"
           "powerpc64le-linux"
           "riscv32-linux"
           "riscv64-linux"
           "s390-linux"
           "s390x-linux"
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [
           "microblaze-linux"
           "microblazeel-linux"
           "microblaze-none"
           "microblazeel-none"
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
```console
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'darwin-system-25.11.e04a388'
         whose name attribute is located at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/pkgs/stdenv/generic/make-derivation.nix:482:13

       … while evaluating attribute 'activationScript' of derivation 'darwin-system-25.11.e04a388'
         at /nix/store/hfdckhk2m6azhhdf7msn0nvhvcgzl30y-source/modules/system/default.nix:89:7:
           88|
           89|       activationScript = cfg.activationScripts.script.text;
             |       ^
           90|

       … from call site
         at /nix/store/hfdckhk2m6azhhdf7msn0nvhvcgzl30y-source/modules/system/default.nix:89:26:
           88|
           89|       activationScript = cfg.activationScripts.script.text;
             |                          ^
           90|

       … while calling anonymous lambda
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/modules.nix:274:71:
          273|           # For definitions that have an associated option
          274|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          275|

       … while evaluating the attribute 'value'
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/modules.nix:1086:7:
         1085|     // {
         1086|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1087|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.activationScripts.script.text':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/modules.nix:1133:5:
         1132|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1133|     mergedValue =
             |     ^
         1134|       if isDefined then

       … while evaluating a branch condition
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/modules.nix:1134:7:
         1133|     mergedValue =
         1134|       if isDefined then
             |       ^
         1135|         if all (def: type.check def.value) defsFinal then

       … while evaluating the attribute 'values'
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/modules.nix:1127:9:
         1126|       {
         1127|         values = defs''';
             |         ^
         1128|         inherit (defs'') highestPrio;

       … while evaluating a branch condition
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/modules.nix:1121:11:
         1120|           # Avoid sorting if we don't have to.
         1121|           if any (def: def.value._type or "" == "order") defs''.values then
             |           ^
         1122|             sortProperties defs''.values

       … while calling the 'any' builtin
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/modules.nix:1121:14:
         1120|           # Avoid sorting if we don't have to.
         1121|           if any (def: def.value._type or "" == "order") defs''.values then
             |              ^
         1122|             sortProperties defs''.values

       … while evaluating the attribute 'values'
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/modules.nix:1254:7:
         1253|     {
         1254|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |       ^
         1255|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/modules.nix:1254:16:
         1253|     {
         1254|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |                ^
         1255|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/modules.nix:1101:17:
         1100|         # Process mkMerge and mkIf properties.
         1101|         defs' = concatMap (
             |                 ^
         1102|           m:

       … while calling anonymous lambda
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/modules.nix:1102:11:
         1101|         defs' = concatMap (
         1102|           m:
             |           ^
         1103|           map (

       … while calling the 'map' builtin
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/modules.nix:1103:11:
         1102|           m:
         1103|           map (
             |           ^
         1104|             value:

       … while evaluating definitions from `/nix/store/hfdckhk2m6azhhdf7msn0nvhvcgzl30y-source/modules/system/activation-scripts.nix':

       … from call site
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/modules.nix:1112:80:
         1111|               }
         1112|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1113|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/modules.nix:1205:5:
         1204|   dischargeProperties =
         1205|     def:
             |     ^
         1206|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/modules.nix:1206:5:
         1205|     def:
         1206|     if def._type or "" == "merge" then
             |     ^
         1207|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/modules.nix:772:21:
          771|             inherit (module) file;
          772|             inherit value;
             |                     ^
          773|           }) module.config

       … from call site
         at /nix/store/hfdckhk2m6azhhdf7msn0nvhvcgzl30y-source/modules/system/activation-scripts.nix:138:9:
          137|
          138|       ${cfg.activationScripts.postActivation.text}
             |         ^
          139|

       … while calling anonymous lambda
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/modules.nix:274:71:
          273|           # For definitions that have an associated option
          274|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          275|

       … while evaluating the attribute 'value'
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/modules.nix:1086:7:
         1085|     // {
         1086|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1087|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.activationScripts.postActivation.text':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/9l4is00nl6psibx84n097ygfakkdcrrd-source/nix-darwin':

       … from call site
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/modules.nix:1112:80:
         1111|               }
         1112|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1113|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/modules.nix:1205:5:
         1204|   dischargeProperties =
         1205|     def:
             |     ^
         1206|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/modules.nix:1206:5:
         1205|     def:
         1206|     if def._type or "" == "merge" then
             |     ^
         1207|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/modules.nix:772:21:
          771|             inherit (module) file;
          772|             inherit value;
             |                     ^
          773|           }) module.config

       … while calling the 'concatStringsSep' builtin
         at /nix/store/9l4is00nl6psibx84n097ygfakkdcrrd-source/nix-darwin/default.nix:19:54:
           18|     (lib.mkIf (cfg.users != { }) {
           19|       system.activationScripts.postActivation.text = lib.concatStringsSep "\n" (
             |                                                      ^
           20|         lib.mapAttrsToList (

       … while calling anonymous lambda
         at /nix/store/9l4is00nl6psibx84n097ygfakkdcrrd-source/nix-darwin/default.nix:21:21:
           20|         lib.mapAttrsToList (
           21|           username: usercfg:
             |                     ^
           22|           let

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

       … while evaluating derivation 'activation-stx'
         whose name attribute is located at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/pkgs/stdenv/generic/make-derivation.nix:482:13

       … while evaluating attribute 'text' of derivation 'activation-stx'
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/pkgs/build-support/trivial-builders/default.nix:129:13:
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

       … while evaluating derivation 'home-manager-generation'
         whose name attribute is located at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/pkgs/stdenv/generic/make-derivation.nix:482:13

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-generation'
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/pkgs/build-support/trivial-builders/default.nix:80:17:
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
         whose name attribute is located at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/pkgs/stdenv/generic/make-derivation.nix:482:13

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-files'
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … while calling the 'concatStringsSep' builtin
         at /nix/store/9l4is00nl6psibx84n097ygfakkdcrrd-source/modules/files.nix:357:13:
          356|           ''
          357|           + lib.concatStrings (
             |             ^
          358|             lib.mapAttrsToList (n: v: ''

       … while calling anonymous lambda
         at /nix/store/9l4is00nl6psibx84n097ygfakkdcrrd-source/modules/files.nix:358:36:
          357|           + lib.concatStrings (
          358|             lib.mapAttrsToList (n: v: ''
             |                                    ^
          359|               insertFile ${

       … from call site
         at /nix/store/9l4is00nl6psibx84n097ygfakkdcrrd-source/modules/files.nix:360:17:
          359|               insertFile ${
          360|                 lib.escapeShellArgs [
             |                 ^
          361|                   (sourceStorePath v)

       … while calling 'concatMapStringsSep'
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/strings.nix:231:13:
          230|   concatMapStringsSep =
          231|     sep: f: list:
             |             ^
          232|     concatStringsSep sep (map f list);

       … while calling the 'concatStringsSep' builtin
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/strings.nix:232:5:
          231|     sep: f: list:
          232|     concatStringsSep sep (map f list);
             |     ^
          233|

       … while calling 'escapeShellArg'
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/strings.nix:1171:5:
         1170|   escapeShellArg =
         1171|     arg:
             |     ^
         1172|     let

       … while evaluating a branch condition
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/strings.nix:1175:5:
         1174|     in
         1175|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |     ^
         1176|       "'${replaceString "'" "'\\''" string}'"

       … while calling the 'match' builtin
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/strings.nix:1175:8:
         1174|     in
         1175|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |        ^
         1176|       "'${replaceString "'" "'\\''" string}'"

       … while evaluating the second argument passed to builtins.match

       … while calling the 'toString' builtin
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/strings.nix:1173:16:
         1172|     let
         1173|       string = toString arg;
             |                ^
         1174|     in

       … from call site
         at /nix/store/9l4is00nl6psibx84n097ygfakkdcrrd-source/modules/files.nix:361:20:
          360|                 lib.escapeShellArgs [
          361|                   (sourceStorePath v)
             |                    ^
          362|                   v.target

       … while calling 'sourceStorePath'
         at /nix/store/9l4is00nl6psibx84n097ygfakkdcrrd-source/modules/files.nix:20:5:
           19|   sourceStorePath =
           20|     file:
             |     ^
           21|     let

       … while evaluating a branch condition
         at /nix/store/9l4is00nl6psibx84n097ygfakkdcrrd-source/modules/files.nix:25:5:
           24|     in
           25|     if builtins.hasContext sourcePath then
             |     ^
           26|       file.source

       … while calling the 'hasContext' builtin
         at /nix/store/9l4is00nl6psibx84n097ygfakkdcrrd-source/modules/files.nix:25:8:
           24|     in
           25|     if builtins.hasContext sourcePath then
             |        ^
           26|       file.source

       … while evaluating the argument passed to builtins.hasContext

       … while calling the 'toString' builtin
         at /nix/store/9l4is00nl6psibx84n097ygfakkdcrrd-source/modules/files.nix:22:20:
           21|     let
           22|       sourcePath = toString file.source;
             |                    ^
           23|       sourceName = config.lib.strings.storeFileName (baseNameOf sourcePath);

       … from call site
         at /nix/store/9l4is00nl6psibx84n097ygfakkdcrrd-source/modules/files.nix:22:29:
           21|     let
           22|       sourcePath = toString file.source;
             |                             ^
           23|       sourceName = config.lib.strings.storeFileName (baseNameOf sourcePath);

       … while calling anonymous lambda
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/modules.nix:274:71:
          273|           # For definitions that have an associated option
          274|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          275|

       … while evaluating the attribute 'value'
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/modules.nix:1086:7:
         1085|     // {
         1086|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1087|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `home-manager.users.stx.home.file."Applications/Home Manager Apps".source':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/9l4is00nl6psibx84n097ygfakkdcrrd-source/modules/targets/darwin/linkapps.nix':

       (6 duplicate frames omitted)

       … while evaluating derivation 'home-manager-applications'
         whose name attribute is located at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/pkgs/stdenv/generic/make-derivation.nix:482:13

       … while evaluating attribute 'passAsFile' of derivation 'home-manager-applications'
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/pkgs/build-support/trivial-builders/default.nix:81:9:
           80|         inherit buildCommand name;
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);
             |         ^
           82|       }

       … while evaluating the attribute 'passAsFile'
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/pkgs/build-support/buildenv/default.nix:113:9:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |         ^
          114|       }

       … while evaluating a branch condition
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/pkgs/build-support/buildenv/default.nix:113:22:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                      ^
          114|       }

       … in the argument of the not operator
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/pkgs/build-support/buildenv/default.nix:113:52:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                                                    ^
          114|       }

       … while calling the 'lessThan' builtin
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/pkgs/build-support/buildenv/default.nix:113:52:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                                                    ^
          114|       }

       … while calling the 'stringLength' builtin
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/pkgs/build-support/buildenv/default.nix:113:25:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                         ^
          114|       }

       … while calling the 'toJSON' builtin
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/pkgs/build-support/buildenv/default.nix:108:16:
          107|           ;
          108|         pkgs = builtins.toJSON chosenOutputs;
             |                ^
          109|         extraPathsFrom = lib.optional includeClosures (writeClosure pathsForClosure);

       … while evaluating list element at index 54

       … while evaluating attribute 'paths'
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/pkgs/build-support/buildenv/default.nix:68:7:
           67|     chosenOutputs = map (drv: {
           68|       paths =
             |       ^
           69|         # First add the usual output(s): respect if user has chosen explicitly,

       … while evaluating list element at index 0
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/pkgs/build-support/buildenv/default.nix:68:7:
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

       … while evaluating derivation 'xcp-0.24.1'
         whose name attribute is located at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/pkgs/stdenv/generic/make-derivation.nix:482:13

       … while evaluating attribute 'buildInputs' of derivation 'xcp-0.24.1'
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/pkgs/stdenv/generic/make-derivation.nix:537:13:
          536|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          537|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          538|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       … in the condition of the assert statement
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/lib/customisation.nix:401:15:
          400|             outPath =
          401|               assert condition;
             |               ^
          402|               drv.${outputName}.outPath;

       … while evaluating the attribute 'handled'
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/pkgs/stdenv/generic/check-meta.nix:653:9:
          652|         # or, alternatively, just output a warning message.
          653|         handled = (
             |         ^
          654|           if valid == "yes" then

       … from call site
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/pkgs/stdenv/generic/check-meta.nix:657:14:
          656|           else if valid == "no" then
          657|             (handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; })
             |              ^
          658|           else if valid == "warn" then

       … while calling 'handleEvalIssue'
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/pkgs/stdenv/generic/check-meta.nix:301:5:
          300|     { meta, attrs }:
          301|     {
             |     ^
          302|       reason,

       … while calling the 'throw' builtin
         at /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/pkgs/stdenv/generic/check-meta.nix:318:5:
          317|     in
          318|     handler msg;
             |     ^
          319|

       error: Package ‘acl-2.3.2’ in /nix/store/y5nha09ij4jcpbziwx1am75ig1jhyzrg-source/pkgs/development/libraries/acl/default.nix:41 is not available on the requested hostPlatform:
         hostPlatform.config = "arm64-apple-darwin"
         package.meta.platforms = [
           "aarch64-linux"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "i686-linux"
           "loongarch64-linux"
           "m68k-linux"
           "microblaze-linux"
           "microblazeel-linux"
           "mips-linux"
           "mips64-linux"
           "mips64el-linux"
           "mipsel-linux"
           "powerpc64-linux"
           "powerpc64le-linux"
           "riscv32-linux"
           "riscv64-linux"
           "s390-linux"
           "s390x-linux"
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [
           "microblaze-linux"
           "microblazeel-linux"
           "microblaze-none"
           "microblazeel-none"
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

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - channels(stx): `"darwin"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/79gbw5njpli7l84av7j0c06pqnps1qwl-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425180
