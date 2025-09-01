From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix withCFlags when NIX_CFLAGS_COMPILE exists outside of env
Date: Mon, 01 Sep 2025 13:56:22 +0000
Message-ID: <438709.c3242478830@nixpkgs.nixlore.dev>
In-Reply-To: <438709@nixpkgs.nixlore.dev>
References: <438709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438709#issuecomment-3242478830
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is the full trace I got first:
Nix Stack Trace
```
       … while checking the derivation 'checks.x86_64-linux.nextcloud-plain'

       … from call site
         at /nix/store/9qrkvnhqz5bv3gvcx5jnlbdlbqi5y6ra-source/tests/default.nix:16:15:
           15| in
           16| lib.mapAttrs (name: value: let
             |               ^
           17|   inherit (value.config.system.build) toplevel;

       … while calling anonymous lambda
         at /nix/store/9qrkvnhqz5bv3gvcx5jnlbdlbqi5y6ra-source/tests/default.nix:16:21:
           15| in
           16| lib.mapAttrs (name: value: let
             |                     ^
           17|   inherit (value.config.system.build) toplevel;

       … in the left operand of the update (//) operator
         at /nix/store/9qrkvnhqz5bv3gvcx5jnlbdlbqi5y6ra-source/tests/default.nix:18:13:
           17|   inherit (value.config.system.build) toplevel;
           18| in toplevel // {
             |             ^
           19|   inherit (value) config options;

       … from call site
         at /nix/store/9qrkvnhqz5bv3gvcx5jnlbdlbqi5y6ra-source/tests/default.nix:17:39:
           16| lib.mapAttrs (name: value: let
           17|   inherit (value.config.system.build) toplevel;
             |                                       ^
           18| in toplevel // {

       … while calling anonymous lambda
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/attrsets.nix:1529:14:
         1528|         zipAttrsWith (
         1529|           n: values:
             |              ^
         1530|           let

       … while calling the 'head' builtin
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while calling anonymous lambda
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/modules.nix:274:71:
          273|           # For definitions that have an associated option
          274|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          275|

       … while evaluating the attribute 'value'
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/modules.nix:1086:7:
         1085|     // {
         1086|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1087|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/modules.nix:1133:5:
         1132|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1133|     mergedValue =
             |     ^
         1134|       if isDefined then

       … while evaluating a branch condition
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/modules.nix:1134:7:
         1133|     mergedValue =
         1134|       if isDefined then
             |       ^
         1135|         if all (def: type.check def.value) defsFinal then

       … while evaluating the attribute 'values'
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/modules.nix:1127:9:
         1126|       {
         1127|         values = defs''';
             |         ^
         1128|         inherit (defs'') highestPrio;

       … while evaluating a branch condition
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/modules.nix:1121:11:
         1120|           # Avoid sorting if we don't have to.
         1121|           if any (def: def.value._type or "" == "order") defs''.values then
             |           ^
         1122|             sortProperties defs''.values

       … while calling the 'any' builtin
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/modules.nix:1121:14:
         1120|           # Avoid sorting if we don't have to.
         1121|           if any (def: def.value._type or "" == "order") defs''.values then
             |              ^
         1122|             sortProperties defs''.values

       … while evaluating the attribute 'values'
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/modules.nix:1254:7:
         1253|     {
         1254|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |       ^
         1255|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/modules.nix:1254:16:
         1253|     {
         1254|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |                ^
         1255|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/modules.nix:1101:17:
         1100|         # Process mkMerge and mkIf properties.
         1101|         defs' = concatMap (
             |                 ^
         1102|           m:

       … while calling anonymous lambda
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/modules.nix:1102:11:
         1101|         defs' = concatMap (
         1102|           m:
             |           ^
         1103|           map (

       … while calling the 'map' builtin
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/modules.nix:1103:11:
         1102|           m:
         1103|           map (
             |           ^
         1104|             value:

       … while evaluating definitions from `/nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/nixos/modules/system/activation/top-level.nix':

       … from call site
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/modules.nix:1112:80:
         1111|               }
         1112|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1113|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/modules.nix:1205:5:
         1204|   dischargeProperties =
         1205|     def:
             |     ^
         1206|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/modules.nix:1206:5:
         1205|     def:
         1206|     if def._type or "" == "merge" then
             |     ^
         1207|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/modules.nix:772:21:
          771|             inherit (module) file;
          772|             inherit value;
             |                     ^
          773|           }) module.config

       … from call site
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/nixos/modules/system/activation/top-level.nix:80:26:
           79|   # Handle assertions and warnings
           80|   baseSystemAssertWarn = lib.asserts.checkAssertWarn config.assertions config.warnings baseSystem;
             |                          ^
           81|

       … while calling 'checkAssertWarn'
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/asserts.nix:193:27:
          192|   checkAssertWarn =
          193|     assertions: warnings: val:
             |                           ^
          194|     let

       … while evaluating a branch condition
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/asserts.nix:197:5:
          196|     in
          197|     if failedAssertions != [ ] then
             |     ^
          198|       throw "\nFailed assertions:\n${concatStringsSep "\n" (map (x: "- ${x}") failedAssertions)}"

       … while calling the 'map' builtin
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/asserts.nix:195:26:
          194|     let
          195|       failedAssertions = map (x: x.message) (filter (x: !x.assertion) assertions);
             |                          ^
          196|     in

       … while calling the 'filter' builtin
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/asserts.nix:195:46:
          194|     let
          195|       failedAssertions = map (x: x.message) (filter (x: !x.assertion) assertions);
             |                                              ^
          196|     in

       … while calling anonymous lambda
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/asserts.nix:195:54:
          194|     let
          195|       failedAssertions = map (x: x.message) (filter (x: !x.assertion) assertions);
             |                                                      ^
          196|     in

       … in the argument of the not operator
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/asserts.nix:195:58:
          194|     let
          195|       failedAssertions = map (x: x.message) (filter (x: !x.assertion) assertions);
             |                                                          ^
          196|     in

       … while evaluating the attribute 'assertion'
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/nixos/modules/config/users-groups.nix:1168:17:
         1167|               (shell: {
         1168|                 assertion =
             |                 ^
         1169|                   !user.ignoreShellProgramCheck

       … in the right operand of the IMPL (->) operator
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/nixos/modules/config/users-groups.nix:1170:19:
         1169|                   !user.ignoreShellProgramCheck
         1170|                   -> (user.shell == pkgs.${shell})
             |                   ^
         1171|                   -> (config.programs.${shell}.enable == true);

       … in the left operand of the IMPL (->) operator
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/nixos/modules/config/users-groups.nix:1171:19:
         1170|                   -> (user.shell == pkgs.${shell})
         1171|                   -> (config.programs.${shell}.enable == true);
             |                   ^
         1172|                 message = ''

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

       … while evaluating derivation 'fish-4.0.2'
         whose name attribute is located at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/stdenv/generic/make-derivation.nix:482:13

       … while evaluating attribute 'cargoDeps' of derivation 'fish-4.0.2'
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/by-name/fi/fish/package.nix:170:3:
          169|
          170|   cargoDeps = rustPlatform.fetchCargoVendor {
             |   ^
          171|     inherit (finalAttrs) src patches;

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

       … while evaluating derivation 'cargo-deps-vendor'
         whose name attribute is located at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/stdenv/generic/make-derivation.nix:482:13

       … while evaluating attribute 'nativeBuildInputs' of derivation 'cargo-deps-vendor'
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/stdenv/generic/make-derivation.nix:534:13:
          533|             depsBuildBuild = elemAt (elemAt dependencies 0) 0;
          534|             nativeBuildInputs = elemAt (elemAt dependencies 0) 1;
             |             ^
          535|             depsBuildTarget = elemAt (elemAt dependencies 0) 2;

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

       … while evaluating derivation 'fetch-cargo-vendor-util'
         whose name attribute is located at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/stdenv/generic/make-derivation.nix:482:13

       … while evaluating attribute 'interpreter' of derivation 'fetch-cargo-vendor-util'
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/build-support/writers/scripts.nix:120:35:
          119|                 {
          120|                   inherit content interpreter;
             |                                   ^
          121|                   passAsFile = [ "content" ];

       … while evaluating a branch condition
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/build-support/writers/scripts.nix:1196:11:
         1195|         interpreter =
         1196|           if pythonPackages != pkgs.pypy2Packages || pythonPackages != pkgs.pypy3Packages then
             |           ^
         1197|             if libraries == [ ] then

       … in the left operand of the OR (||) operator
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/build-support/writers/scripts.nix:1196:51:
         1195|         interpreter =
         1196|           if pythonPackages != pkgs.pypy2Packages || pythonPackages != pkgs.pypy3Packages then
             |                                                   ^
         1197|             if libraries == [ ] then

       … while evaluating the attribute 'pypy2Packages'
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/top-level/all-packages.nix:6590:3:
         6589|   pypyPackages = pypy.pkgs;
         6590|   pypy2Packages = pypy2.pkgs;
             |   ^
         6591|   pypy27Packages = pypy27.pkgs;

       … while evaluating the attribute 'pypy27'
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/development/interpreters/python/default.nix:148:5:
          147|
          148|     pypy27 = callPackage ./pypy {
             |     ^
          149|       self = __splicedPackages.pypy27;

       … from call site
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/development/interpreters/python/default.nix:148:14:
          147|
          148|     pypy27 = callPackage ./pypy {
             |              ^
          149|       self = __splicedPackages.pypy27;

       … while calling 'callPackageWith'
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/customisation.nix:240:19:
          239|   callPackageWith =
          240|     autoArgs: fn: args:
             |                   ^
          241|     let

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/customisation.nix:306:7:
          305|     if missingArgs == { } then
          306|       makeOverridable f allArgs
             |       ^
          307|     # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … from call site
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/trivial.nix:989:5:
          988|     # TODO: Should we add call-time "type" checking like built in?
          989|     __functor = self: f;
             |     ^
          990|     __functionArgs = args;

       … while calling anonymous lambda
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/customisation.nix:161:7:
          160|     mirrorArgs (
          161|       origArgs:
             |       ^
          162|       let

       … while evaluating a branch condition
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/customisation.nix:173:7:
          172|       in
          173|       if isAttrs result then
             |       ^
          174|         result

       … while calling the 'isAttrs' builtin
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/customisation.nix:173:10:
          172|       in
          173|       if isAttrs result then
             |          ^
          174|         result

       … from call site
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/customisation.nix:163:18:
          162|       let
          163|         result = f origArgs;
             |                  ^
          164|

       … while calling anonymous lambda
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/development/interpreters/python/pypy/default.nix:1:1:
            1| {
             | ^
            2|   lib,

       … from call site
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/development/interpreters/python/pypy/default.nix:75:1:
           74| with passthru;
           75| stdenv.mkDerivation rec {
             | ^
           76|   inherit pname version;

       … while calling anonymous lambda
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/stdenv/adapters.nix:36:29:
           35|     withOldMkDerivation old (
           36|       _: mkDerivationSuper: args:
             |                             ^
           37|       (mkDerivationSuper args).overrideAttrs f

       … from call site
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/stdenv/adapters.nix:37:8:
           36|       _: mkDerivationSuper: args:
           37|       (mkDerivationSuper args).overrideAttrs f
             |        ^
           38|     );

       … while calling anonymous lambda
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/stdenv/adapters.nix:36:29:
           35|     withOldMkDerivation old (
           36|       _: mkDerivationSuper: args:
             |                             ^
           37|       (mkDerivationSuper args).overrideAttrs f

       … from call site
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/stdenv/adapters.nix:37:7:
           36|       _: mkDerivationSuper: args:
           37|       (mkDerivationSuper args).overrideAttrs f
             |       ^
           38|     );

       … while calling 'overrideAttrs'
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/stdenv/generic/make-derivation.nix:88:9:
           87|       overrideAttrs =
           88|         f0:
             |         ^
           89|         let

       … from call site
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/stdenv/generic/make-derivation.nix:132:9:
          131|         in
          132|         makeDerivationExtensible (extends' (lib.toExtension f0) rattrs);
             |         ^
          133|

       … while calling 'makeDerivationExtensible'
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/stdenv/generic/make-derivation.nix:77:5:
           76|   makeDerivationExtensible =
           77|     rattrs:
             |     ^
           78|     let

       … from call site
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/stdenv/generic/make-derivation.nix:134:22:
          133|
          134|       finalPackage = mkDerivationSimple overrideAttrs args;
             |                      ^
          135|

       … while calling 'mkDerivationSimple'
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/stdenv/generic/make-derivation.nix:711:5:
          710|     # * [package attributes]: https://nixos.org/manual/nix/stable/glossary#package-attribute-set
          711|     {
             |     ^
          712|

       … from call site
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/stdenv/generic/make-derivation.nix:813:5:
          812|
          813|     extendDerivation validity.handled (
             |     ^
          814|       {

       … while calling 'extendDerivation'
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/customisation.nix:383:26:
          382|   extendDerivation =
          383|     condition: passthru: drv:
             |                          ^
          384|     let

       … in the left operand of the update (//) operator
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/customisation.nix:417:5:
          416|     commonAttrs
          417|     // {
             |     ^
          418|       drvPath =

       … in the left operand of the update (//) operator
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/customisation.nix:388:13:
          387|       commonAttrs =
          388|         drv // (listToAttrs outputsList) // ({ all = map (x: x.value) outputsList; }) // passthru;
             |             ^
          389|

       … from call site
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/stdenv/generic/make-derivation.nix:885:8:
          884|         passthru
          885|     ) (derivation (derivationArg // optionalAttrs envIsExportable checkedEnv));
             |        ^
          886|

       … in the right operand of the update (//) operator
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/stdenv/generic/make-derivation.nix:885:34:
          884|         passthru
          885|     ) (derivation (derivationArg // optionalAttrs envIsExportable checkedEnv));
             |                                  ^
          886|

       … from call site
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/stdenv/generic/make-derivation.nix:885:37:
          884|         passthru
          885|     ) (derivation (derivationArg // optionalAttrs envIsExportable checkedEnv));
             |                                     ^
          886|

       … while calling 'optionalAttrs'
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/attrsets.nix:1316:25:
         1315|   */
         1316|   optionalAttrs = cond: as: if cond then as else { };
             |                         ^
         1317|

       … in the condition of the assert statement
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/stdenv/generic/make-derivation.nix:792:9:
          791|           "When using structured attributes, `env` must be an attribute set of environment variables.";
          792|         assert assertMsg (overlappingNames == [ ])
             |         ^
          793|           "The `env` attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping:\n${errors}";

       … from call site
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/pkgs/stdenv/generic/make-derivation.nix:792:16:
          791|           "When using structured attributes, `env` must be an attribute set of environment variables.";
          792|         assert assertMsg (overlappingNames == [ ])
             |                ^
          793|           "The `env` attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping:\n${errors}";

       … while calling 'assertMsg'
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/asserts.nix:50:21:
           49|   # TODO(Profpatsch): add tests that check stderr
           50|   assertMsg = pred: msg: pred || builtins.throw msg;
             |                     ^
           51|

       … in the right operand of the OR (||) operator
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/asserts.nix:50:31:
           49|   # TODO(Profpatsch): add tests that check stderr
           50|   assertMsg = pred: msg: pred || builtins.throw msg;
             |                               ^
           51|

       … while calling the 'throw' builtin
         at /nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source/lib/asserts.nix:50:34:
           49|   # TODO(Profpatsch): add tests that check stderr
           50|   assertMsg = pred: msg: pred || builtins.throw msg;
             |                                  ^
           51|

       error: The `env` attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping:
         - NIX_CFLAGS_COMPILE: in `env`: " -O2 -pipe"; in derivation arguments: null
```
