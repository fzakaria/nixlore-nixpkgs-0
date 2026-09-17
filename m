From: "b1tflyyyy" <b1tflyyyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/command-not-found: crashes with missing programs.sqlite on flake-based setups
Date: Thu, 17 Sep 2026 16:57:02 +0000
Message-ID: <564286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564286
X-GitHub-Login: b1tflyyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Setting programs.command-not-found.enable = true; in a flake-based configuration breaks Nix evaluation.



### Steps to reproduce

1. Use a flake-based NixOS setup.
2. Add programs.command-not-found.enable = true.
3. Run nh os switch .

### Expected behaviour

~~The evaluation should not crash.~~
A clean assertion error instead of an unhandled path evaluation crash.

### Screenshots

_No response_

### Relevant log output

```console
mrmyxa@trueswag ~/n/nixos (main) [1]> nh os switch . --show-trace
> Building NixOS configuration
warning: Git tree '/home/mrmyxa/nixos-config' is dirty
error:
       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/attrsets.nix:1724:17:
         1723|         zipAttrsWith (
         1724|           name: values:
             |                 ^
         1725|           let

       … while calling the 'head' builtin
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/attrsets.nix:1729:13:
         1728|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1729|             head values
             |             ^
         1730|           else

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:283:38:
          282|             let
          283|               recurse = mapAttrs (n: v: if isOption v then v.value else recurse v);
             |                                      ^
          284|             in

       … while evaluating the attribute 'value'
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1181:7:
         1180|     // {
         1181|       value = addErrorContext "while evaluating the option `${showOption loc}':" (
             |       ^
         1182|         # Apply the 'apply' function to the merged value. This allows options to

       … while evaluating the option `system.build.toplevel':

       … while evaluating the attribute 'mergedValue'
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1276:5:
         1275|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1276|     mergedValue =
             |     ^
         1277|       if isDefined then

       … while evaluating a branch condition
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1277:7:
         1276|     mergedValue =
         1277|       if isDefined then
             |       ^
         1278|         if type.merge ? v2 then

       … while evaluating a branch condition
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1231:7:
         1230|       # original singleton straight to the type merge.
         1231|       if
             |       ^
         1232|         length defs == 1

       … in the right operand of the AND (&&) operator
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1233:9:
         1232|         length defs == 1
         1233|         && addErrorContext "while evaluating definitions from `${(head defs).file}':" (
             |         ^
         1234|           !(head defs).value ? _type

       … while evaluating definitions from `/nix/store/bgxq0a75z1gzy3x90x0bp6bx2ayigj1j-source/nixos/modules/system/activation/top-level.nix':

       … in the argument of the not operator
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1234:12:
         1233|         && addErrorContext "while evaluating definitions from `${(head defs).file}':" (
         1234|           !(head defs).value ? _type
             |            ^
         1235|         )

       … while evaluating the attribute 'value'
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:866:21:
          865|             inherit (module) file;
          866|             inherit value;
             |                     ^
          867|           }) module.config

       … from call site
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/nixos/modules/system/activation/top-level.nix:78:26:
           77|   # Handle assertions and warnings
           78|   baseSystemAssertWarn = lib.asserts.checkAssertWarn config.assertions config.warnings baseSystem;
             |                          ^
           79|

       … while calling 'checkAssertWarn'
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/asserts.nix:196:27:
          195|   checkAssertWarn =
          196|     assertions: warnings: val:
             |                           ^
          197|     let

       … from call site
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/asserts.nix:203:7:
          202|     else
          203|       showWarnings warnings val;
             |       ^
          204|

       … while calling 'showWarnings'
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/trivial.nix:1051:28:
         1050|
         1051|   showWarnings = warnings: res: foldr warn res warnings;
             |                            ^
         1052|

       … from call site
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/trivial.nix:1051:33:
         1050|
         1051|   showWarnings = warnings: res: foldr warn res warnings;
             |                                 ^
         1052|

       … while calling 'foldr'
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/lists.nix:138:14:
          137|   foldr =
          138|     op: nul: list:
             |              ^
          139|     let

       … from call site
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/lists.nix:143:5:
          142|     in
          143|     fold' 0;
             |     ^
          144|

       … while calling 'fold''
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/lists.nix:141:15:
          140|       len = length list;
          141|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));
             |               ^
          142|     in

       … while evaluating a branch condition
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/lists.nix:141:18:
          140|       len = length list;
          141|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));
             |                  ^
          142|     in

       … while calling the 'length' builtin
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/lists.nix:140:13:
          139|     let
          140|       len = length list;
             |             ^
          141|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));

       … from call site
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/nixos/modules/system/activation/top-level.nix:78:72:
           77|   # Handle assertions and warnings
           78|   baseSystemAssertWarn = lib.asserts.checkAssertWarn config.assertions config.warnings baseSystem;
             |                                                                        ^
           79|

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:283:38:
          282|             let
          283|               recurse = mapAttrs (n: v: if isOption v then v.value else recurse v);
             |                                      ^
          284|             in

       … while evaluating the attribute 'value'
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1181:7:
         1180|     // {
         1181|       value = addErrorContext "while evaluating the option `${showOption loc}':" (
             |       ^
         1182|         # Apply the 'apply' function to the merged value. This allows options to

       … while evaluating the option `warnings':

       … while evaluating the attribute 'mergedValue'
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1276:5:
         1275|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1276|     mergedValue =
             |     ^
         1277|       if isDefined then

       … while evaluating a branch condition
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1277:7:
         1276|     mergedValue =
         1277|       if isDefined then
             |       ^
         1278|         if type.merge ? v2 then

       … while evaluating the attribute 'values'
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1270:11:
         1269|         {
         1270|           values = defsSorted;
             |           ^
         1271|           inherit (defsFiltered) highestPrio;

       … while evaluating a branch condition
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1264:13:
         1263|             # Avoid sorting if we don't have to.
         1264|             if any (def: def.value._type or "" == "order") defsFiltered.values then
             |             ^
         1265|               sortProperties defsFiltered.values

       … while calling the 'any' builtin
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1264:16:
         1263|             # Avoid sorting if we don't have to.
         1264|             if any (def: def.value._type or "" == "order") defsFiltered.values then
             |                ^
         1265|               sortProperties defsFiltered.values

       … from call site
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1259:26:
         1258|           # Process mkOverride properties.
         1259|           defsFiltered = filterOverrides' defsNormalized;
             |                          ^
         1260|

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1460:5:
         1459|     in
         1460|     defs:
             |     ^
         1461|     # Optimize for the singleton case, equivalent to the `else` clause.

       … while evaluating a branch condition
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1462:5:
         1461|     # Optimize for the singleton case, equivalent to the `else` clause.
         1462|     if length defs == 1 then
             |     ^
         1463|       {

       … while calling the 'length' builtin
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1462:8:
         1461|     # Optimize for the singleton case, equivalent to the `else` clause.
         1462|     if length defs == 1 then
             |        ^
         1463|       {

       … while calling the 'concatMap' builtin
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1244:28:
         1243|           # Process mkMerge and mkIf properties.
         1244|           defsNormalized = concatMap (
             |                            ^
         1245|             m:

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1245:13:
         1244|           defsNormalized = concatMap (
         1245|             m:
             |             ^
         1246|             map (

       … while calling the 'map' builtin
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1246:13:
         1245|             m:
         1246|             map (
             |             ^
         1247|               value:

       … while evaluating definitions from `/nix/store/bgxq0a75z1gzy3x90x0bp6bx2ayigj1j-source/nixos/modules/system/boot/systemd.nix':

       … from call site
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1255:82:
         1254|                 }
         1255|             ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                  ^
         1256|           ) defs;

       … while calling 'dischargeProperties'
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1411:5:
         1410|   dischargeProperties =
         1411|     def:
             |     ^
         1412|     if def ? _type then

       … while evaluating a branch condition
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1412:5:
         1411|     def:
         1412|     if def ? _type then
             |     ^
         1413|       if def._type == "if" then

       … while evaluating the attribute 'value'
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:866:21:
          865|             inherit (module) file;
          866|             inherit value;
             |                     ^
          867|           }) module.config

       … while calling the 'concatLists' builtin
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/nixos/modules/system/boot/systemd.nix:547:7:
          546|       in
          547|       concatLists (
             |       ^
          548|         mapAttrsToList (

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/nixos/modules/system/boot/systemd.nix:549:17:
          548|         mapAttrsToList (
          549|           name: service:
             |                 ^
          550|           let

       … while calling the 'concatLists' builtin
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/nixos/modules/system/boot/systemd.nix:555:11:
          554|           in
          555|           concatLists [
             |           ^
          556|             (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))

       … from call site
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/nixos/modules/system/boot/systemd.nix:556:14:
          555|           concatLists [
          556|             (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))
             |              ^
          557|               "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'"

       … while calling 'optional'
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/lists.nix:805:20:
          804|   */
          805|   optional = cond: elem: if cond then [ elem ] else [ ];
             |                    ^
          806|

       … while evaluating a branch condition
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/lists.nix:805:26:
          804|   */
          805|   optional = cond: elem: if cond then [ elem ] else [ ];
             |                          ^
          806|

       … in the left operand of the AND (&&) operator
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/nixos/modules/system/boot/systemd.nix:556:42:
          555|           concatLists [
          556|             (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))
             |                                          ^
          557|               "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'"

       … from call site
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/nixos/modules/system/boot/systemd.nix:551:20:
          550|           let
          551|             type = service.serviceConfig.Type or "";
             |                    ^
          552|             restart = service.serviceConfig.Restart or "no";

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:283:38:
          282|             let
          283|               recurse = mapAttrs (n: v: if isOption v then v.value else recurse v);
             |                                      ^
          284|             in

       … while evaluating the attribute 'value'
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1181:7:
         1180|     // {
         1181|       value = addErrorContext "while evaluating the option `${showOption loc}':" (
             |       ^
         1182|         # Apply the 'apply' function to the merged value. This allows options to

       … while evaluating the option `systemd.services.mandb.serviceConfig':

       (15 duplicate frames omitted)

       … while evaluating a branch condition
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1414:9:
         1413|       if def._type == "if" then
         1414|         if isBool def.condition then
             |         ^
         1415|           if def.condition then dischargeProperties def.content else [ ]

       … while calling the 'isBool' builtin
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1414:12:
         1413|       if def._type == "if" then
         1414|         if isBool def.condition then
             |            ^
         1415|           if def.condition then dischargeProperties def.content else [ ]

       … while evaluating the attribute 'condition'
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1581:13:
         1580|     _type = "if";
         1581|     inherit condition content;
             |             ^
         1582|   };

       … while evaluating the attribute 'condition'
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1581:13:
         1580|     _type = "if";
         1581|     inherit condition content;
             |             ^
         1582|   };

       … from call site
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/nixos/lib/systemd-unit-options.nix:497:16:
          496|         })
          497|         (mkIf (config.script != "") rec {
             |                ^
          498|           jobScripts = makeJobScript {

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:283:38:
          282|             let
          283|               recurse = mapAttrs (n: v: if isOption v then v.value else recurse v);
             |                                      ^
          284|             in

       … while evaluating the attribute 'value'
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1181:7:
         1180|     // {
         1181|       value = addErrorContext "while evaluating the option `${showOption loc}':" (
             |       ^
         1182|         # Apply the 'apply' function to the merged value. This allows options to

       … while evaluating the option `systemd.services.mandb.script':

       (12 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/bgxq0a75z1gzy3x90x0bp6bx2ayigj1j-source/nixos/modules/misc/man-db.nix':

       … from call site
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1255:82:
         1254|                 }
         1255|             ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                  ^
         1256|           ) defs;

       … while calling 'dischargeProperties'
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1411:5:
         1410|   dischargeProperties =
         1411|     def:
             |     ^
         1412|     if def ? _type then

       … while evaluating a branch condition
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:1412:5:
         1411|     def:
         1412|     if def ? _type then
             |     ^
         1413|       if def._type == "if" then

       … while evaluating the attribute 'value'
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/modules.nix:866:21:
          865|             inherit (module) file;
          866|             inherit value;
             |                     ^
          867|           }) module.config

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

       … while evaluating derivation 'man-paths'
         whose name attribute is located at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'chosenOutputs' of derivation 'man-paths'
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/pkgs/build-support/buildenv/default.nix:113:9:
          112|
          113|         chosenOutputs = map (drv: {
             |         ^
          114|           paths =

       … while calling the 'map' builtin
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/pkgs/build-support/buildenv/default.nix:113:25:
          112|
          113|         chosenOutputs = map (drv: {
             |                         ^
          114|           paths =

       … while evaluating the attribute 'passthru.paths'
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/pkgs/build-support/buildenv/default.nix:151:19:
          150|           # The `paths` attribute is referenced and overridden from passthru
          151|           inherit paths;
             |                   ^
          152|         }

       … while calling the 'filter' builtin
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/nixos/modules/misc/man-db.nix:36:19:
           35|           name = "man-paths";
           36|           paths = lib.subtractLists cfg.skipPackages config.environment.systemPackages;
             |                   ^
           37|           pathsToLink = [ "/share/man" ];

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/lists.nix:2091:30:
         2090|   */
         2091|   subtractLists = e: filter (x: !(elem x e));
             |                              ^
         2092|

       … in the argument of the not operator
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/lists.nix:2091:35:
         2090|   */
         2091|   subtractLists = e: filter (x: !(elem x e));
             |                                   ^
         2092|

       … while calling the 'elem' builtin
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/lists.nix:2091:35:
         2090|   */
         2091|   subtractLists = e: filter (x: !(elem x e));
             |                                   ^
         2092|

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

       … while evaluating derivation 'command-not-found'
         whose name attribute is located at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'buildPhase' of derivation 'command-not-found'
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/pkgs/build-support/replace-vars/replace-vars-with.nix:87:5:
           86|
           87|     buildPhase = ''
             |     ^
           88|       runHook preBuild

       … while calling the 'concatStringsSep' builtin
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/pkgs/build-support/replace-vars/replace-vars-with.nix:96:37:
           95|
           96|       substitute "$src" "$target" ${lib.concatStringsSep " " substitutions}
             |                                     ^
           97|

       … from call site
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/pkgs/build-support/replace-vars/replace-vars-with.nix:64:6:
           63|     (lib.escapeShellArg "@${name}@")
           64|     (lib.escapeShellArg (lib.defaultTo "@${name}@" value))
             |      ^
           65|   ];

       … while calling 'escapeShellArg'
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/strings.nix:1220:5:
         1219|   escapeShellArg =
         1220|     arg:
             |     ^
         1221|     let

       … while evaluating a branch condition
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/strings.nix:1231:5:
         1230|     in
         1231|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |     ^
         1232|       "'${replaceString "'" "'\\''" string}'"

       … while calling the 'match' builtin
         at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/strings.nix:1231:8:
         1230|     in
         1231|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |        ^
         1232|       "'${replaceString "'" "'\\''" string}'"

       … while evaluating the second argument passed to builtins.match

       error: path '«github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/programs.sqlite' does not exist
┏━ 1 Errors:
 ⋮
┃            63|     (lib.escapeShellArg "@${name}@")
┃            64|     (lib.escapeShellArg (lib.defaultTo "@${name}@" value))
┃              |      ^
┃            65|   ];
┃
┃        … while calling 'escapeShellArg'
┃          at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/strings.nix:1…
┃          1219|   escapeShellArg =
┃          1220|     arg:
┃              |     ^
┃          1221|     let
┃
┃        … while evaluating a branch condition
┃          at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/strings.nix:1…
┃          1230|     in
┃          1231|     if match "[[:alnum:],._+:@%/-]+" string == null then
┃              |     ^
┃          1232|       "'${replaceString "'" "'\\''" string}'"
┃
┃        … while calling the 'match' builtin
┃          at «github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/lib/strings.nix:1…
┃          1230|     in
┃          1231|     if match "[[:alnum:],._+:@%/-]+" string == null then
┃              |        ^
┃          1232|       "'${replaceString "'" "'\\''" string}'"
┃
┃        … while evaluating the second argument passed to builtins.match
┃
┃        error: path '«github:NixOS/nixpkgs/b1b875982b17dabde9b4a37f3e229e74913e6db3?narHash=sha256-zVxLZiSnmaaPLwnhj7pwmqe3axBg/C6nG5JZsJMh2g4%3D»/programs.…
┣━━━
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 18:47:55 after 14s
Error:
   0: Failed to build configuration
   1: Command exited with status ExitStatus(Exited(1))

Location:
   crates/nh-core/src/command.rs:1044
```

### Additional context

_No response_

### System metadata

mrmyxa@trueswag ~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.6, NixOS, 26.11 (Zokor), 26.11.20260916.b1b8759`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/bgxq0a75z1gzy3x90x0bp6bx2ayigj1j-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564286
