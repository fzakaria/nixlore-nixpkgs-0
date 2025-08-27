From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox/thunderbird: Not present in cuda nix-community caches
Date: Wed, 27 Aug 2025 21:40:05 +0000
Message-ID: <437672.c3229831243@nixpkgs.nixlore.dev>
In-Reply-To: <437672@nixpkgs.nixlore.dev>
References: <437672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437672#issuecomment-3229831243
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To elaborate on winterqt's response: nix-community is a downstream project, and it just happens to consume our pkgs/top-level/release-cuda.nix. Feel free to open a PR extending the list...

Cheers

On 27 August 2025 21:04:29 UTC, hatch01 ***@***.***> wrote:
>hatch01 created an issue (NixOS/nixpkgs#437672)
>
>### Nixpkgs version
>
>- Unstable (25.11)
>
>### Describe the bug
>
>Since the merge of PR #436667 , Mozilla stuff depends on onnxruntime which itself when  `nixpkgs.config.cudaSupport = true;` depend on cudnn which is a CUDA package with an unfree license and makes it not built by official nixpkgs hydra.
>Maybe the best thing would be to add these packages in  `pkgs/top-level/release-cuda.nix` :
>```
>thunderbird
>thunderbird-unwrapped
>firefox
>firefox-unwrapped
>onnxruntime
>```
>
>However, I think building Firefox and Thunderbird is a huge CPU usage, so I don't know if it's ok for the nix-community hydra.
>
>
>### Steps to reproduce
>
>set `nixpkgs.config.cudaSupport = true;`
>Add Firefox to system config.
>
>### Expected behaviour
>
>Get firefox and thunderbird cached at least by : https://nix-community.cachix.org
>
>### Screenshots
>
>_No response_
>
>### Relevant log output
>
>```console
>$ nixos-rebuild boot --flake . --show-trace
>error:
>       … while calling anonymous lambda
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/attrsets.nix:1539:14:
>         1538|         zipAttrsWith (
>         1539|           n: values:
>             |              ^
>         1540|           let
>
>       … while calling the 'head' builtin
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/attrsets.nix:1544:13:
>         1543|           if length values == 1 || pred here (elemAt values 1) (head values) then
>         1544|             head values
>             |             ^
>         1545|           else
>
>       … while calling anonymous lambda
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/attrsets.nix:1192:17:
>         1191|         mapAttrs (
>         1192|           name: value:
>             |                 ^
>         1193|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/attrsets.nix:1193:85:
>         1192|           name: value:
>         1193|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
>             |                                                                                     ^
>         1194|         );
>
>       … while calling anonymous lambda
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:275:71:
>          274|           # For definitions that have an associated option
>          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
>             |                                                                       ^
>          276|
>
>       … while evaluating the attribute 'value'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1118:7:
>         1117|     // {
>         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
>             |       ^
>         1119|       inherit (res.defsFinal') highestPrio;
>
>       … while evaluating the option `system.build.toplevel':
>
>       … while evaluating the attribute 'mergedValue'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1165:5:
>         1164|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
>         1165|     mergedValue =
>             |     ^
>         1166|       if isDefined then
>
>       … while evaluating a branch condition
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1166:7:
>         1165|     mergedValue =
>         1166|       if isDefined then
>             |       ^
>         1167|         if all (def: type.check def.value) defsFinal then
>
>       … while evaluating the attribute 'values'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1159:9:
>         1158|       {
>         1159|         values = defs''';
>             |         ^
>         1160|         inherit (defs'') highestPrio;
>
>       … while evaluating a branch condition
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1153:11:
>         1152|           # Avoid sorting if we don't have to.
>         1153|           if any (def: def.value._type or "" == "order") defs''.values then
>             |           ^
>         1154|             sortProperties defs''.values
>
>       … while calling the 'any' builtin
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1153:14:
>         1152|           # Avoid sorting if we don't have to.
>         1153|           if any (def: def.value._type or "" == "order") defs''.values then
>             |              ^
>         1154|             sortProperties defs''.values
>
>       … while evaluating the attribute 'values'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1286:7:
>         1285|     {
>         1286|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
>             |       ^
>         1287|       inherit highestPrio;
>
>       … while calling the 'concatMap' builtin
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1286:16:
>         1285|     {
>         1286|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
>             |                ^
>         1287|       inherit highestPrio;
>
>       … while calling the 'concatMap' builtin
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1133:17:
>         1132|         # Process mkMerge and mkIf properties.
>         1133|         defs' = concatMap (
>             |                 ^
>         1134|           m:
>
>       … while calling anonymous lambda
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1134:11:
>         1133|         defs' = concatMap (
>         1134|           m:
>             |           ^
>         1135|           map (
>
>       … while calling the 'map' builtin
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1135:11:
>         1134|           m:
>         1135|           map (
>             |           ^
>         1136|             value:
>
>       … while evaluating definitions from `/nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/nixos/modules/system/activation/top-level.nix':
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1144:80:
>         1143|               }
>         1144|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
>             |                                                                                ^
>         1145|         ) defs;
>
>       … while calling 'dischargeProperties'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1237:5:
>         1236|   dischargeProperties =
>         1237|     def:
>             |     ^
>         1238|     if def._type or "" == "merge" then
>
>       … while evaluating a branch condition
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1238:5:
>         1237|     def:
>         1238|     if def._type or "" == "merge" then
>             |     ^
>         1239|       concatMap dischargeProperties def.contents
>
>       … while evaluating the attribute 'value'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:805:21:
>          804|             inherit (module) file;
>          805|             inherit value;
>             |                     ^
>          806|           }) module.config
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/nixos/modules/system/activation/top-level.nix:80:26:
>           79|   # Handle assertions and warnings
>           80|   baseSystemAssertWarn = lib.asserts.checkAssertWarn config.assertions config.warnings baseSystem;
>             |                          ^
>           81|
>
>       … while calling 'checkAssertWarn'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/asserts.nix:193:27:
>          192|   checkAssertWarn =
>          193|     assertions: warnings: val:
>             |                           ^
>          194|     let
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/asserts.nix:200:7:
>          199|     else
>          200|       showWarnings warnings val;
>             |       ^
>          201|
>
>       … while calling 'showWarnings'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/trivial.nix:962:28:
>          961|
>          962|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
>             |                            ^
>          963|
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/trivial.nix:962:33:
>          961|
>          962|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
>             |                                 ^
>          963|
>
>       … while calling 'foldr'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/lists.nix:139:14:
>          138|   foldr =
>          139|     op: nul: list:
>             |              ^
>          140|     let
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/lists.nix:144:5:
>          143|     in
>          144|     fold' 0;
>             |     ^
>          145|
>
>       … while calling 'fold''
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/lists.nix:142:15:
>          141|       len = length list;
>          142|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));
>             |               ^
>          143|     in
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/lists.nix:142:44:
>          141|       len = length list;
>          142|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));
>             |                                            ^
>          143|     in
>
>       … while calling anonymous lambda
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/trivial.nix:962:47:
>          961|
>          962|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
>             |                                               ^
>          963|
>
>       … while calling the 'warn' builtin
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/trivial.nix:962:50:
>          961|
>          962|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
>             |                                                  ^
>          963|
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/lists.nix:142:64:
>          141|       len = length list;
>          142|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));
>             |                                                                ^
>          143|     in
>
>       … while calling 'fold''
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/lists.nix:142:15:
>          141|       len = length list;
>          142|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));
>             |               ^
>          143|     in
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/nixos/modules/system/activation/top-level.nix:62:16:
>           61|   # makes it bootable. See `activatable-system.nix`.
>           62|   baseSystem = pkgs.stdenvNoCC.mkDerivation (
>             |                ^
>           63|     {
>
>       … while calling 'mkDerivation'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/stdenv/generic/make-derivation.nix:66:18:
>           65|   */
>           66|   mkDerivation = fnOrAttrs: makeDerivationExtensible (toFunction fnOrAttrs);
>             |                  ^
>           67|
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/stdenv/generic/make-derivation.nix:66:29:
>           65|   */
>           66|   mkDerivation = fnOrAttrs: makeDerivationExtensible (toFunction fnOrAttrs);
>             |                             ^
>           67|
>
>       … while calling 'makeDerivationExtensible'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/stdenv/generic/make-derivation.nix:77:5:
>           76|   makeDerivationExtensible =
>           77|     rattrs:
>             |     ^
>           78|     let
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/stdenv/generic/make-derivation.nix:134:22:
>          133|
>          134|       finalPackage = mkDerivationSimple overrideAttrs args;
>             |                      ^
>          135|
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/stdenv/generic/make-derivation.nix:66:55:
>           65|   */
>           66|   mkDerivation = fnOrAttrs: makeDerivationExtensible (toFunction fnOrAttrs);
>             |                                                       ^
>           67|
>
>       … while calling 'toFunction'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/trivial.nix:1100:16:
>         1099|   */
>         1100|   toFunction = v: if isFunction v then v else k: v;
>             |                ^
>         1101|
>
>       … while evaluating a branch condition
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/trivial.nix:1100:19:
>         1099|   */
>         1100|   toFunction = v: if isFunction v then v else k: v;
>             |                   ^
>         1101|
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/trivial.nix:1100:22:
>         1099|   */
>         1100|   toFunction = v: if isFunction v then v else k: v;
>             |                      ^
>         1101|
>
>       … while calling 'isFunction'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/trivial.nix:1023:16:
>         1022|   */
>         1023|   isFunction = f: builtins.isFunction f || (f ? __functor && isFunction (f.__functor f));
>             |                ^
>         1024|
>
>       … in the left operand of the OR (||) operator
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/trivial.nix:1023:41:
>         1022|   */
>         1023|   isFunction = f: builtins.isFunction f || (f ? __functor && isFunction (f.__functor f));
>             |                                         ^
>         1024|
>
>       … while calling the 'isFunction' builtin
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/trivial.nix:1023:19:
>         1022|   */
>         1023|   isFunction = f: builtins.isFunction f || (f ? __functor && isFunction (f.__functor f));
>             |                   ^
>         1024|
>
>       … in the right operand of the update (//) operator
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/nixos/modules/system/activation/top-level.nix:76:5:
>           75|     }
>           76|     // config.system.systemBuilderArgs
>             |     ^
>           77|   );
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/nixos/modules/system/activation/top-level.nix:76:8:
>           75|     }
>           76|     // config.system.systemBuilderArgs
>             |        ^
>           77|   );
>
>       … while calling anonymous lambda
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/attrsets.nix:1192:17:
>         1191|         mapAttrs (
>         1192|           name: value:
>             |                 ^
>         1193|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/attrsets.nix:1193:85:
>         1192|           name: value:
>         1193|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
>             |                                                                                     ^
>         1194|         );
>
>       … while calling anonymous lambda
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:275:71:
>          274|           # For definitions that have an associated option
>          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
>             |                                                                       ^
>          276|
>
>       … while evaluating the attribute 'value'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1118:7:
>         1117|     // {
>         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
>             |       ^
>         1119|       inherit (res.defsFinal') highestPrio;
>
>       … while evaluating the option `system.systemBuilderArgs':
>
>       … while evaluating the attribute 'mergedValue'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1165:5:
>         1164|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
>         1165|     mergedValue =
>             |     ^
>         1166|       if isDefined then
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1168:11:
>         1167|         if all (def: type.check def.value) defsFinal then
>         1168|           type.merge loc defsFinal
>             |           ^
>         1169|         else
>
>       … while calling anonymous lambda
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/types.nix:831:22:
>          830|                 # Non-lazy merge Function
>          831|                 loc: defs:
>             |                      ^
>          832|                 mapAttrs (n: v: v.value) (
>
>       … while calling the 'mapAttrs' builtin
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/types.nix:832:17:
>          831|                 loc: defs:
>          832|                 mapAttrs (n: v: v.value) (
>             |                 ^
>          833|                   filterAttrs (n: v: v ? value) (
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/types.nix:833:19:
>          832|                 mapAttrs (n: v: v.value) (
>          833|                   filterAttrs (n: v: v ? value) (
>             |                   ^
>          834|                     zipAttrsWith (name: defs: (mergeDefinitions (loc ++ [ name ]) elemType (defs)).optionalValue)
>
>       … while calling 'filterAttrs'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/attrsets.nix:667:23:
>          666|   */
>          667|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
>             |                       ^
>          668|
>
>       … while calling the 'removeAttrs' builtin
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/attrsets.nix:667:28:
>          666|   */
>          667|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
>             |                            ^
>          668|
>
>       … while calling the 'filter' builtin
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/attrsets.nix:667:45:
>          666|   */
>          667|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
>             |                                             ^
>          668|
>
>       … while calling anonymous lambda
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/attrsets.nix:667:53:
>          666|   */
>          667|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
>             |                                                     ^
>          668|
>
>       … in the argument of the not operator
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/attrsets.nix:667:60:
>          666|   */
>          667|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
>             |                                                            ^
>          668|
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/attrsets.nix:667:60:
>          666|   */
>          667|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
>             |                                                            ^
>          668|
>
>       … while calling anonymous lambda
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/types.nix:833:35:
>          832|                 mapAttrs (n: v: v.value) (
>          833|                   filterAttrs (n: v: v ? value) (
>             |                                   ^
>          834|                     zipAttrsWith (name: defs: (mergeDefinitions (loc ++ [ name ]) elemType (defs)).optionalValue)
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/attrsets.nix:667:70:
>          666|   */
>          667|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
>             |                                                                      ^
>          668|
>
>       … while calling anonymous lambda
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/types.nix:834:41:
>          833|                   filterAttrs (n: v: v ? value) (
>          834|                     zipAttrsWith (name: defs: (mergeDefinitions (loc ++ [ name ]) elemType (defs)).optionalValue)
>             |                                         ^
>          835|                       # Push down position info.
>
>       … while evaluating the attribute 'optionalValue'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1182:5:
>         1181|
>         1182|     optionalValue = if isDefined then { value = mergedValue; } else { };
>             |     ^
>         1183|   };
>
>       … while evaluating a branch condition
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1182:21:
>         1181|
>         1182|     optionalValue = if isDefined then { value = mergedValue; } else { };
>             |                     ^
>         1183|   };
>
>       (8 duplicate frames omitted)
>
>       … while evaluating definitions from `/nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/nixos/modules/system/activation/activatable-system.nix':
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1144:80:
>         1143|               }
>         1144|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
>             |                                                                                ^
>         1145|         ) defs;
>
>       … while calling 'dischargeProperties'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1237:5:
>         1236|   dischargeProperties =
>         1237|     def:
>             |     ^
>         1238|     if def._type or "" == "merge" then
>
>       … while evaluating a branch condition
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1238:5:
>         1237|     def:
>         1238|     if def._type or "" == "merge" then
>             |     ^
>         1239|       concatMap dischargeProperties def.contents
>
>       … while evaluating the attribute 'value'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/types.nix:774:15:
>          773|               inherit (def) file;
>          774|               value = v;
>             |               ^
>          775|             }) def.value
>
>       … while evaluating the attribute 'system.activationScripts.script'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/nixos/modules/system/activation/activation-script.nix:172:11:
>          171|         // {
>          172|           script = systemActivationScript set false;
>             |           ^
>          173|         };
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/nixos/modules/system/activation/activation-script.nix:172:20:
>          171|         // {
>          172|           script = systemActivationScript set false;
>             |                    ^
>          173|         };
>
>       … while calling 'systemActivationScript'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/nixos/modules/system/activation/activation-script.nix:30:10:
>           29|   systemActivationScript =
>           30|     set: onlyDry:
>             |          ^
>           31|     let
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/nixos/modules/system/activation/activation-script.nix:71:9:
>           70|
>           71|       ${textClosureMap id (withDrySnippets) (attrNames withDrySnippets)}
>             |         ^
>           72|
>
>       … while calling 'textClosureMap'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/strings-with-deps.nix:168:20:
>          167|   textClosureMap =
>          168|     f: predefined: names:
>             |                    ^
>          169|     concatStringsSep "\n" (map f (textClosureList predefined names));
>
>       … while calling the 'concatStringsSep' builtin
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/strings-with-deps.nix:169:5:
>          168|     f: predefined: names:
>          169|     concatStringsSep "\n" (map f (textClosureList predefined names));
>             |     ^
>          170|
>
>       … while calling 'id'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/trivial.nix:40:8:
>           39|   */
>           40|   id = x: x;
>             |        ^
>           41|
>
>       … while evaluating the attribute 'text'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/nixos/modules/system/activation/activation-script.nix:17:7:
>           16|     // {
>           17|       text = ''
>             |       ^
>           18|         #### Activation script snippet ${a}:
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/nixos/modules/system/activation/activation-script.nix:20:11:
>           19|         _localstatus=0
>           20|         ${v.text}
>             |           ^
>           21|
>
>       … while calling anonymous lambda
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/attrsets.nix:1192:17:
>         1191|         mapAttrs (
>         1192|           name: value:
>             |                 ^
>         1193|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/attrsets.nix:1193:85:
>         1192|           name: value:
>         1193|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
>             |                                                                                     ^
>         1194|         );
>
>       … while calling anonymous lambda
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:275:71:
>          274|           # For definitions that have an associated option
>          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
>             |                                                                       ^
>          276|
>
>       … while evaluating the attribute 'value'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1118:7:
>         1117|     // {
>         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
>             |       ^
>         1119|       inherit (res.defsFinal') highestPrio;
>
>       … while evaluating the option `system.activationScripts.etc.text':
>
>       (10 duplicate frames omitted)
>
>       … while evaluating definitions from `/nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/nixos/modules/system/etc/etc-activation.nix':
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1144:80:
>         1143|               }
>         1144|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
>             |                                                                                ^
>         1145|         ) defs;
>
>       … while calling 'dischargeProperties'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1237:5:
>         1236|   dischargeProperties =
>         1237|     def:
>             |     ^
>         1238|     if def._type or "" == "merge" then
>
>       … while evaluating a branch condition
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1238:5:
>         1237|     def:
>         1238|     if def._type or "" == "merge" then
>             |     ^
>         1239|       concatMap dischargeProperties def.contents
>
>       … while evaluating the attribute 'value'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:805:21:
>          804|             inherit (module) file;
>          805|             inherit value;
>             |                     ^
>          806|           }) module.config
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/nixos/modules/system/etc/etc-activation.nix:19:9:
>           18|         "specialfs"
>           19|       ] config.system.build.etcActivationCommands;
>             |         ^
>           20|     }
>
>       … while calling anonymous lambda
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/attrsets.nix:1539:14:
>         1538|         zipAttrsWith (
>         1539|           n: values:
>             |              ^
>         1540|           let
>
>       … while calling the 'head' builtin
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/attrsets.nix:1544:13:
>         1543|           if length values == 1 || pred here (elemAt values 1) (head values) then
>         1544|             head values
>             |             ^
>         1545|           else
>
>       … while calling anonymous lambda
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/types.nix:818:27:
>          817|                   (
>          818|                     name: defs:
>             |                           ^
>          819|                     let
>
>       … while evaluating the attribute 'optionalValue.value'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1182:5:
>         1181|
>         1182|     optionalValue = if isDefined then { value = mergedValue; } else { };
>             |     ^
>         1183|   };
>
>       (9 duplicate frames omitted)
>
>       … while evaluating definitions from `/nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/nixos/modules/system/etc/etc.nix':
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1144:80:
>         1143|               }
>         1144|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
>             |                                                                                ^
>         1145|         ) defs;
>
>       … while calling 'dischargeProperties'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1237:5:
>         1236|   dischargeProperties =
>         1237|     def:
>             |     ^
>         1238|     if def._type or "" == "merge" then
>
>       … while evaluating a branch condition
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1238:5:
>         1237|     def:
>         1238|     if def._type or "" == "merge" then
>             |     ^
>         1239|       concatMap dischargeProperties def.contents
>
>       … while evaluating the attribute 'value'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/types.nix:774:15:
>          773|               inherit (def) file;
>          774|               value = v;
>             |               ^
>          775|             }) def.value
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/attrsets.nix:293:73:
>          292|       len = length attrPath;
>          293|       atDepth = n: if n == len then value else { ${elemAt attrPath n} = atDepth (n + 1); };
>             |                                                                         ^
>          294|     in
>
>       … while calling 'atDepth'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/attrsets.nix:293:17:
>          292|       len = length attrPath;
>          293|       atDepth = n: if n == len then value else { ${elemAt attrPath n} = atDepth (n + 1); };
>             |                 ^
>          294|     in
>
>       … while evaluating the attribute 'value'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:805:21:
>          804|             inherit (module) file;
>          805|             inherit value;
>             |                     ^
>          806|           }) module.config
>
>       … while calling the 'getAttr' builtin
>         at <nix/derivation-internal.nix>:50:17:
>           49|     value = commonAttrs // {
>           50|       outPath = builtins.getAttr outputName strict;
>             |                 ^
>           51|       drvPath = strict.drvPath;
>
>       … while calling the 'derivationStrict' builtin
>         at <nix/derivation-internal.nix>:37:12:
>           36|
>           37|   strict = derivationStrict drvAttrs;
>             |            ^
>           38|
>
>       … while evaluating derivation 'etc'
>         whose name attribute is located at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/stdenv/generic/make-derivation.nix:480:13
>
>       … while evaluating attribute 'buildCommand' of derivation 'etc'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/build-support/trivial-builders/default.nix:80:17:
>           79|         enableParallelBuilding = true;
>           80|         inherit buildCommand name;
>             |                 ^
>           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/nixos/modules/system/etc/etc.nix:56:11:
>           55|         mkdir -p "$out/etc"
>           56|         ${lib.concatMapStringsSep "\n" (
>             |           ^
>           57|           etcEntry:
>
>       … while calling 'concatMapStringsSep'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/strings.nix:231:13:
>          230|   concatMapStringsSep =
>          231|     sep: f: list:
>             |             ^
>          232|     concatStringsSep sep (map f list);
>
>       … while calling the 'concatStringsSep' builtin
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/strings.nix:232:5:
>          231|     sep: f: list:
>          232|     concatStringsSep sep (map f list);
>             |     ^
>          233|
>
>       … while calling anonymous lambda
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/nixos/modules/system/etc/etc.nix:57:11:
>           56|         ${lib.concatMapStringsSep "\n" (
>           57|           etcEntry:
>             |           ^
>           58|           lib.escapeShellArgs [
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/nixos/modules/system/etc/etc.nix:58:11:
>           57|           etcEntry:
>           58|           lib.escapeShellArgs [
>             |           ^
>           59|             "makeEtcEntry"
>
>       … while calling 'concatMapStringsSep'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/strings.nix:231:13:
>          230|   concatMapStringsSep =
>          231|     sep: f: list:
>             |             ^
>          232|     concatStringsSep sep (map f list);
>
>       … while calling the 'concatStringsSep' builtin
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/strings.nix:232:5:
>          231|     sep: f: list:
>          232|     concatStringsSep sep (map f list);
>             |     ^
>          233|
>
>       … while calling 'escapeShellArg'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/strings.nix:1171:5:
>         1170|   escapeShellArg =
>         1171|     arg:
>             |     ^
>         1172|     let
>
>       … while evaluating a branch condition
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/strings.nix:1175:5:
>         1174|     in
>         1175|     if match "[[:alnum:],._+:@%/-]+" string == null then
>             |     ^
>         1176|       "'${replaceString "'" "'\\''" string}'"
>
>       … while calling the 'match' builtin
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/strings.nix:1175:8:
>         1174|     in
>         1175|     if match "[[:alnum:],._+:@%/-]+" string == null then
>             |        ^
>         1176|       "'${replaceString "'" "'\\''" string}'"
>
>       … while evaluating the second argument passed to builtins.match
>
>       … while calling the 'toString' builtin
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/strings.nix:1173:16:
>         1172|     let
>         1173|       string = toString arg;
>             |                ^
>         1174|     in
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/nixos/modules/system/etc/etc.nix:61:16:
>           60|             # Force local source paths to be added to the store
>           61|             "${etcEntry.source}"
>             |                ^
>           62|             etcEntry.target
>
>       … while calling anonymous lambda
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/attrsets.nix:1192:17:
>         1191|         mapAttrs (
>         1192|           name: value:
>             |                 ^
>         1193|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/attrsets.nix:1193:85:
>         1192|           name: value:
>         1193|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
>             |                                                                                     ^
>         1194|         );
>
>       … while calling anonymous lambda
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:275:71:
>          274|           # For definitions that have an associated option
>          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
>             |                                                                       ^
>          276|
>
>       … while evaluating the attribute 'value'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1118:7:
>         1117|     // {
>         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
>             |       ^
>         1119|       inherit (res.defsFinal') highestPrio;
>
>       … while evaluating the option `environment.etc.dbus-1.source':
>
>       … while evaluating the attribute 'mergedValue'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1165:5:
>         1164|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
>         1165|     mergedValue =
>             |     ^
>         1166|       if isDefined then
>
>       … while evaluating a branch condition
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1167:9:
>         1166|       if isDefined then
>         1167|         if all (def: type.check def.value) defsFinal then
>             |         ^
>         1168|           type.merge loc defsFinal
>
>       … while calling the 'all' builtin
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1167:12:
>         1166|       if isDefined then
>         1167|         if all (def: type.check def.value) defsFinal then
>             |            ^
>         1168|           type.merge loc defsFinal
>
>       … while calling anonymous lambda
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1167:17:
>         1166|       if isDefined then
>         1167|         if all (def: type.check def.value) defsFinal then
>             |                 ^
>         1168|           type.merge loc defsFinal
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1167:22:
>         1166|       if isDefined then
>         1167|         if all (def: type.check def.value) defsFinal then
>             |                      ^
>         1168|           type.merge loc defsFinal
>
>       … while calling 'check'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/types.nix:679:15:
>          678|             check =
>          679|               x:
>             |               ^
>          680|               let
>
>       … in the right operand of the AND (&&) operator
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/types.nix:696:15:
>          695|               && (inStore == null || inStore == isInStore)
>          696|               && (absolute == null || absolute == isAbsolute);
>             |               ^
>          697|           };
>
>       … in the right operand of the OR (||) operator
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/types.nix:696:36:
>          695|               && (inStore == null || inStore == isInStore)
>          696|               && (absolute == null || absolute == isAbsolute);
>             |                                    ^
>          697|           };
>
>       … while calling the 'substring' builtin
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/types.nix:689:30:
>          688|                 );
>          689|                 isAbsolute = builtins.substring 0 1 (toString x) == "/";
>             |                              ^
>          690|                 isExpectedType = (
>
>       … while calling the 'toString' builtin
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/types.nix:689:54:
>          688|                 );
>          689|                 isAbsolute = builtins.substring 0 1 (toString x) == "/";
>             |                                                      ^
>          690|                 isExpectedType = (
>
>       … while calling the 'getAttr' builtin
>         at <nix/derivation-internal.nix>:50:17:
>           49|     value = commonAttrs // {
>           50|       outPath = builtins.getAttr outputName strict;
>             |                 ^
>           51|       drvPath = strict.drvPath;
>
>       … while calling the 'derivationStrict' builtin
>         at <nix/derivation-internal.nix>:37:12:
>           36|
>           37|   strict = derivationStrict drvAttrs;
>             |            ^
>           38|
>
>       … while evaluating derivation 'dbus-1'
>         whose name attribute is located at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/stdenv/generic/make-derivation.nix:480:13
>
>       … while evaluating attribute 'serviceDirectories' of derivation 'dbus-1'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/development/libraries/dbus/make-dbus-conf.nix:19:13:
>           18|   {
>           19|     inherit serviceDirectories suidHelper apparmor;
>             |             ^
>           20|     preferLocalBuild = true;
>
>       … while calling anonymous lambda
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/types.nix:710:18:
>          709|             loc: defs:
>          710|             map (x: x.value) (
>             |                  ^
>          711|               filter (x: x ? value) (
>
>       … while evaluating the attribute 'value'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/modules.nix:1182:41:
>         1181|
>         1182|     optionalValue = if isDefined then { value = mergedValue; } else { };
>             |                                         ^
>         1183|   };
>
>       (11 duplicate frames omitted)
>
>       … while evaluating derivation 'system-path'
>         whose name attribute is located at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/stdenv/generic/make-derivation.nix:480:13
>
>       … while evaluating attribute 'passAsFile' of derivation 'system-path'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/build-support/trivial-builders/default.nix:81:9:
>           80|         inherit buildCommand name;
>           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);
>             |         ^
>           82|       }
>
>       … while evaluating the attribute 'passAsFile'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/build-support/buildenv/default.nix:113:9:
>          112|         # XXX: The size is somewhat arbitrary
>          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
>             |         ^
>          114|       }
>
>       … while evaluating a branch condition
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/build-support/buildenv/default.nix:113:22:
>          112|         # XXX: The size is somewhat arbitrary
>          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
>             |                      ^
>          114|       }
>
>       … in the argument of the not operator
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/build-support/buildenv/default.nix:113:52:
>          112|         # XXX: The size is somewhat arbitrary
>          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
>             |                                                    ^
>          114|       }
>
>       … while calling the 'lessThan' builtin
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/build-support/buildenv/default.nix:113:52:
>          112|         # XXX: The size is somewhat arbitrary
>          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
>             |                                                    ^
>          114|       }
>
>       … while calling the 'stringLength' builtin
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/build-support/buildenv/default.nix:113:25:
>          112|         # XXX: The size is somewhat arbitrary
>          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
>             |                         ^
>          114|       }
>
>       … while calling the 'toJSON' builtin
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/build-support/buildenv/default.nix:108:16:
>          107|           ;
>          108|         pkgs = builtins.toJSON chosenOutputs;
>             |                ^
>          109|         extraPathsFrom = lib.optional includeClosures (writeClosure pathsForClosure);
>
>       … while evaluating list element at index 175
>
>       … while evaluating attribute 'paths'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/build-support/buildenv/default.nix:68:7:
>           67|     chosenOutputs = map (drv: {
>           68|       paths =
>             |       ^
>           69|         # First add the usual output(s): respect if user has chosen explicitly,
>
>       … while evaluating list element at index 0
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/build-support/buildenv/default.nix:68:7:
>           67|     chosenOutputs = map (drv: {
>           68|       paths =
>             |       ^
>           69|         # First add the usual output(s): respect if user has chosen explicitly,
>
>       … while calling the 'getAttr' builtin
>         at <nix/derivation-internal.nix>:50:17:
>           49|     value = commonAttrs // {
>           50|       outPath = builtins.getAttr outputName strict;
>             |                 ^
>           51|       drvPath = strict.drvPath;
>
>       … while calling the 'derivationStrict' builtin
>         at <nix/derivation-internal.nix>:37:12:
>           36|
>           37|   strict = derivationStrict drvAttrs;
>             |            ^
>           38|
>
>       … while evaluating derivation 'firefox-142.0'
>         whose name attribute is located at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/stdenv/generic/make-derivation.nix:480:13
>
>       … while evaluating attribute 'buildCommand' of derivation 'firefox-142.0'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/applications/networking/browsers/firefox/wrapper.nix:357:7:
>          356|
>          357|       buildCommand =
>             |       ^
>          358|         let
>
>       … while calling the 'getAttr' builtin
>         at <nix/derivation-internal.nix>:50:17:
>           49|     value = commonAttrs // {
>           50|       outPath = builtins.getAttr outputName strict;
>             |                 ^
>           51|       drvPath = strict.drvPath;
>
>       … while calling the 'derivationStrict' builtin
>         at <nix/derivation-internal.nix>:37:12:
>           36|
>           37|   strict = derivationStrict drvAttrs;
>             |            ^
>           38|
>
>       … while evaluating derivation 'firefox-unwrapped-142.0'
>         whose name attribute is located at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/stdenv/generic/make-derivation.nix:480:13
>
>       … while evaluating attribute 'configureFlags' of derivation 'firefox-unwrapped-142.0'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/stdenv/generic/make-derivation.nix:545:13:
>          544|             # This parameter is sometimes a string, sometimes null, and sometimes a list, yuck
>          545|             configureFlags =
>             |             ^
>          546|               configureFlags
>
>       … while calling the 'getAttr' builtin
>         at <nix/derivation-internal.nix>:50:17:
>           49|     value = commonAttrs // {
>           50|       outPath = builtins.getAttr outputName strict;
>             |                 ^
>           51|       drvPath = strict.drvPath;
>
>       … while calling the 'derivationStrict' builtin
>         at <nix/derivation-internal.nix>:37:12:
>           36|
>           37|   strict = derivationStrict drvAttrs;
>             |            ^
>           38|
>
>       … while evaluating derivation 'onnxruntime-1.22.0'
>         whose name attribute is located at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/stdenv/generic/make-derivation.nix:480:13
>
>       … while evaluating attribute 'buildInputs' of derivation 'onnxruntime-1.22.0'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/stdenv/generic/make-derivation.nix:534:13:
>          533|             depsHostHost = elemAt (elemAt dependencies 1) 0;
>          534|             buildInputs = elemAt (elemAt dependencies 1) 1;
>             |             ^
>          535|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;
>
>       … in the condition of the assert statement
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/lib/customisation.nix:392:15:
>          391|             outPath =
>          392|               assert condition;
>             |               ^
>          393|               drv.${outputName}.outPath;
>
>       … while evaluating the attribute 'handled'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/stdenv/generic/check-meta.nix:651:9:
>          650|         # or, alternatively, just output a warning message.
>          651|         handled = (
>             |         ^
>          652|           if valid == "yes" then
>
>       … from call site
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/stdenv/generic/check-meta.nix:655:14:
>          654|           else if valid == "no" then
>          655|             (handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; })
>             |              ^
>          656|           else if valid == "warn" then
>
>       … while calling 'handleEvalIssue'
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/stdenv/generic/check-meta.nix:300:5:
>          299|     { meta, attrs }:
>          300|     {
>             |     ^
>          301|       reason,
>
>       … while calling the 'throw' builtin
>         at /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/stdenv/generic/check-meta.nix:317:5:
>          316|     in
>          317|     handler msg;
>             |     ^
>          318|
>
>       error: Package ‘cudnn-9.11.0.98’ in /nix/store/9s49bx57wy09japnl90f6z8cawzqccq6-nixpkgs-20250827.8a6d542-patched/pkgs/development/cuda-modules/generic-builders/manifest.nix:323 has an unfree license (‘cuDNN EULA’), refusing to evaluate.
>```
>
>### Additional context
>
>_No response_
>
>### System metadata
>
> - system: `"x86_64-linux"`
> - host os: `Linux 6.16.3, NixOS, 25.11 (Xantusia), 25.11.20250827.8a6d542-patched`
> - multi-user?: `yes`
> - sandbox: `yes`
> - version: `nix-env (Nix) 2.28.4`
> - nixpkgs: `/nix/store/r33xw4w5nmpmfac4g47h1lmrcl4qlz7k-source`
>
>### Notify maintainers
>
>@samuela
>@knedlsepp
>@ConnorBaker
>@SomeoneSerge
>
>---
>
>**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)
>
>
>### I assert that this issue is relevant for Nixpkgs
>
>- [x] I assert that this is a bug and not a support request.
>- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
>- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
>
>### Is this issue important to you?
>
>Add a :+1: [reaction] to [issues you find important].
>
>[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
>[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc
>
>
