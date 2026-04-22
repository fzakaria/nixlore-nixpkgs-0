From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: use configuration file instead of scattered env vars
Date: Wed, 22 Apr 2026 15:05:24 +0000
Message-ID: <510385.c4297383973@nixpkgs.nixlore.dev>
In-Reply-To: <510385@nixpkgs.nixlore.dev>
References: <510385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510385#issuecomment-4297383973
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change caused eval issues on darwin, some logs below.  Situation is complicated because there were multiple eval issues in there in the past few day, sometimes overlapping each other.

You can build e.g. like `nix build -f pkgs/top-level/release.nix release-checks` (which is blocking the `nixpkgs-unstable` channel)
```
checking Nixpkgs on aarch64-darwin
+++ nix-env -f /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source --show-trace --argstr system aarch64-darwin --arg config '{ allowAliases = false; allowDeprecatedx86_64Darwin = true; }' --option lint-url-literals fatal -qa --drv-path --system-filter '*' --system
evaluation warning: Do not use the `pkgs` module argument in tests you want to run on darwin. It is ambiguous, and many tests are broken because of it. If you need to use a package on the VM host, use `hostPkgs`. Otherwise, use `config.node.pkgs`, or `config.nodes.<name>.nixpkgs.pkgs`.
error:
       … while querying the derivation named 'vm-test-run-docker-tools-nix-shell'

       … while evaluating the attribute 'drvPath'
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/lib/customisation.nix:445:7:
          444|     // {
          445|       drvPath =
             |       ^
          446|         assert condition;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'vm-test-run-docker-tools-nix-shell'
         whose name attribute is located at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/pkgs/stdenv/generic/make-derivation.nix:541:11

       … while evaluating attribute 'buildCommand' of derivation 'vm-test-run-docker-tools-nix-shell'
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/nixos/lib/testing/run.nix:115:9:
          114|
          115|         buildCommand = ''
             |         ^
          116|           mkdir -p $out

       … while calling the 'getAttr' builtin
         at «nix-internal»/derivation-internal.nix:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixos-test-driver-docker-tools-nix-shell'
         whose name attribute is located at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/pkgs/stdenv/generic/make-derivation.nix:541:11

       … while evaluating attribute 'buildCommand' of derivation 'nixos-test-driver-docker-tools-nix-shell'
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … from call site
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/nixos/lib/testing/driver.nix:88:15:
           87|
           88|         cp "${config.driverConfiguration.test_script}" $out/test-script
             |               ^
           89|

       … while calling anonymous lambda
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/lib/attrsets.nix:1187:17:
         1186|         mapAttrs (
         1187|           name: value:
             |                 ^
         1188|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/lib/attrsets.nix:1188:85:
         1187|           name: value:
         1188|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1189|         );

       … while calling anonymous lambda
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/lib/modules.nix:283:71:
          282|           # For definitions that have an associated option
          283|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          284|

       … while evaluating the attribute 'value'
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/lib/modules.nix:1164:7:
         1163|     // {
         1164|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1165|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `driverConfiguration.test_script':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/lib/modules.nix:1261:5:
         1260|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1261|     mergedValue =
             |     ^
         1262|       if isDefined then

       … while evaluating a branch condition
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/lib/modules.nix:1262:7:
         1261|     mergedValue =
         1262|       if isDefined then
             |       ^
         1263|         if type.merge ? v2 then

       … while evaluating a branch condition
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/lib/modules.nix:1238:7:
         1237|       # above are lazy and thus never forced on this branch.
         1238|       if
             |       ^
         1239|         length defs == 1

       … in the right operand of the AND (&&) operator
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/lib/modules.nix:1240:9:
         1239|         length defs == 1
         1240|         && (
             |         ^
         1241|           let

       … while evaluating definitions from `/nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/nixos/lib/testing/driver-configuration.nix':

       … in the argument of the not operator
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/lib/modules.nix:1245:31:
         1244|           addErrorContext "while evaluating definitions from `${d.file}':" (
         1245|             !(isAttrs d.value && d.value ? _type)
             |                               ^
         1246|           )

       … in the left operand of the AND (&&) operator
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/lib/modules.nix:1245:31:
         1244|           addErrorContext "while evaluating definitions from `${d.file}':" (
         1245|             !(isAttrs d.value && d.value ? _type)
             |                               ^
         1246|           )

       … while calling the 'isAttrs' builtin
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/lib/modules.nix:1245:15:
         1244|           addErrorContext "while evaluating definitions from `${d.file}':" (
         1245|             !(isAttrs d.value && d.value ? _type)
             |               ^
         1246|           )

       … while evaluating the attribute 'value'
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/lib/modules.nix:846:21:
          845|             inherit (module) file;
          846|             inherit value;
             |                     ^
          847|           }) module.config

       … from call site
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/nixos/lib/testing/driver-configuration.nix:78:21:
           77|       global_timeout = config.globalTimeout;
           78|       test_script = pkgs.writeText "test-script" config.testScriptString;
             |                     ^
           79|       enable_ssh_backdoor = config.sshBackdoor.enable;

       … while calling anonymous lambda
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/lib/modules.nix:722:15:
          721|       extraArgs = mapAttrs (
          722|         name: _:
             |               ^
          723|         addErrorContext (context name) (

       … while evaluating the module argument `pkgs' in "/nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/nixos/lib/testing/driver-configuration.nix":

       … noting that argument `pkgs` is not externally provided, so querying `_module.args` instead, requiring `config`

       … from call site
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/lib/modules.nix:726:13:
          725|             "noting that argument `${name}` is not externally provided, so querying `_module.args` instead, requiring `config`"
          726|             config._module.args.${name}
             |             ^
          727|           )

       … while calling anonymous lambda
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/lib/types.nix:883:18:
          882|             value = mapAttrs (
          883|               n: v:
             |                  ^
          884|               if lazy then

       … while evaluating the attribute 'optionalValue.value'
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/lib/modules.nix:1327:5:
         1326|
         1327|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |     ^
         1328|   };

       … while evaluating a branch condition
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/lib/modules.nix:1327:21:
         1326|
         1327|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |                     ^
         1328|   };

       … while evaluating a branch condition
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/lib/modules.nix:1238:7:
         1237|       # above are lazy and thus never forced on this branch.
         1238|       if
             |       ^
         1239|         length defs == 1

       … in the right operand of the AND (&&) operator
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/lib/modules.nix:1240:9:
         1239|         length defs == 1
         1240|         && (
             |         ^
         1241|           let

       … while evaluating definitions from `/nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/nixos/lib/testing/pkgs.nix':

       … in the argument of the not operator
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/lib/modules.nix:1245:31:
         1244|           addErrorContext "while evaluating definitions from `${d.file}':" (
         1245|             !(isAttrs d.value && d.value ? _type)
             |                               ^
         1246|           )

       … in the left operand of the AND (&&) operator
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/lib/modules.nix:1245:31:
         1244|           addErrorContext "while evaluating definitions from `${d.file}':" (
         1245|             !(isAttrs d.value && d.value ? _type)
             |                               ^
         1246|           )

       … while calling the 'isAttrs' builtin
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/lib/modules.nix:1245:15:
         1244|           addErrorContext "while evaluating definitions from `${d.file}':" (
         1245|             !(isAttrs d.value && d.value ? _type)
             |               ^
         1246|           )

       … while evaluating the attribute 'value'
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/lib/types.nix:823:11:
          822|           inherit (def) file;
          823|           value = v;
             |           ^
          824|         }) def.value

       … while calling the 'warn' builtin
         at /nix/store/1ykqq7fz3xw642jgc6ng4qy8v66sp2k6-source/nixos/lib/testing/pkgs.nix:12:7:
           11|       # TODO: deprecate it everywhere; not just on darwin. Throw on darwin?
           12|       lib.warnIf hostPkgs.stdenv.hostPlatform.isDarwin
             |       ^
           13|         "Do not use the `pkgs` module argument in tests you want to run on darwin. It is ambiguous, and many tests are broken because of it. If you need to use a package on the VM host, use `hostPkgs`. Otherwise, use `config.node.pkgs`, or `config.nodes.<name>.nixpkgs.pkgs`."

       error: aborting to reveal stack trace of warning, as abort-on-warn is set
```
