From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-06-27
Date: Wed, 08 Jul 2026 15:12:22 +0000
Message-ID: <535855.c4916280252@nixpkgs.nixlore.dev>
In-Reply-To: <535855@nixpkgs.nixlore.dev>
References: <535855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535855#issuecomment-4916280252
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please share an evaluation attempt with `--show-trace`.

```
❯ sudo nixos-rebuild --show-trace switch --flake .
[sudo] пароль для spiage: 
warning: Git tree '/home/spiage/repos/spiage/nixos-config' is dirty
error:
       … while calling the 'seq' builtin
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:401:18:
          400|         options = checked options;
          401|         config = checked (removeAttrs config [ "_module" ]);
             |                  ^
          402|         _module = checked (config._module);

       … while evaluating a branch condition
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:304:9:
          303|       checkUnmatched =
          304|         if config._module.check && config._module.freeformType == null && merged.unmatchedDefns != [ ] then
             |         ^
          305|           let

       … in the left operand of the AND (&&) operator
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:304:72:
          303|       checkUnmatched =
          304|         if config._module.check && config._module.freeformType == null && merged.unmatchedDefns != [ ] then
             |                                                                        ^
          305|           let

       … in the left operand of the AND (&&) operator
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:304:33:
          303|       checkUnmatched =
          304|         if config._module.check && config._module.freeformType == null && merged.unmatchedDefns != [ ] then
             |                                 ^
          305|           let

       … while evaluating a branch condition
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:295:9:
          294|         in
          295|         if declaredConfig._module.freeformType == null then
             |         ^
          296|           declaredConfig

       … from call site
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:282:28:
          281|           # For definitions that have an associated option
          282|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                            ^
          283|

       … while calling 'mapAttrsRecursiveCond'
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/attrsets.nix:1187:14:
         1186|   mapAttrsRecursiveCond =
         1187|     cond: f: set:
             |              ^
         1188|     let

       … while calling the 'mapAttrs' builtin
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/attrsets.nix:1196:5:
         1195|     in
         1196|     recurse [ ] set;
             |     ^
         1197|

       … while evaluating the attribute 'matchedOptions'
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:937:15:
          936|     {
          937|       inherit matchedOptions;
             |               ^
          938|

       … while calling the 'mapAttrs' builtin
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:927:24:
          926|
          927|       matchedOptions = mapAttrs (n: v: v.matchedOptions) resultsByName;
             |                        ^
          928|

       … while calling the 'mapAttrs' builtin
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:875:23:
          874|
          875|       resultsByName = mapAttrs (
             |                       ^
          876|         name: decls:

       … while calling the 'zipAttrsWith' builtin
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:791:21:
          790|       # an attrset 'name' => list of submodules that declare ‘name’.
          791|       declsByName = zipAttrs (
             |                     ^
          792|         map (

       … while calling the 'map' builtin
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:792:9:
          791|       declsByName = zipAttrs (
          792|         map (
             |         ^
          793|           module:

       … from call site
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:274:37:
          273|
          274|       merged = mergeModules prefix (reverseList (doCollect { }).modules);
             |                                     ^
          275|

       … while calling 'reverseList'
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/lists.nix:1126:5:
         1125|   reverseList =
         1126|     xs:
             |     ^
         1127|     let

       … while calling the 'genList' builtin
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/lists.nix:1131:5:
         1130|     in
         1131|     genList (n: elemAt xs (lastIndex - n)) (lastIndex + 1);
             |     ^
         1132|

       … while evaluating the second argument passed to builtins.genList

       … while calling the 'sub' builtin
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/lists.nix:1129:29:
         1128|       # subtract one to save an __sub call on every element
         1129|       lastIndex = length xs - 1;
             |                             ^
         1130|     in

       … while calling the 'length' builtin
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/lists.nix:1129:19:
         1128|       # subtract one to save an __sub call on every element
         1129|       lastIndex = length xs - 1;
             |                   ^
         1130|     in

       … while evaluating the attribute 'modules'
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:590:7:
          589|     modulesPath: initialModules: args: {
          590|       modules = filterModules modulesPath (collectStructuredModules unknownModule "" initialModules args);
             |       ^
          591|       # Intentionally not shared with `modules` above: this allows

       … from call site
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:590:17:
          589|     modulesPath: initialModules: args: {
          590|       modules = filterModules modulesPath (collectStructuredModules unknownModule "" initialModules args);
             |                 ^
          591|       # Intentionally not shared with `modules` above: this allows

       … while calling 'filterModules'
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:565:9:
          564|         modulesPath:
          565|         { disabled, modules }:
             |         ^
          566|         let

       … while calling the 'map' builtin
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:569:9:
          568|         in
          569|         map (attrs: attrs.module) (genericClosure {
             |         ^
          570|           startSet = keyFilter modules;

       … while calling the 'genericClosure' builtin
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:569:36:
          568|         in
          569|         map (attrs: attrs.module) (genericClosure {
             |                                    ^
          570|           startSet = keyFilter modules;

       … while calling the 'filter' builtin
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:570:22:
          569|         map (attrs: attrs.module) (genericClosure {
          570|           startSet = keyFilter modules;
             |                      ^
          571|           operator = attrs: keyFilter attrs.modules;

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:567:31:
          566|         let
          567|           keyFilter = filter (attrs: !isDisabled modulesPath disabled attrs);
             |                               ^
          568|         in

       … in the argument of the not operator
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:567:39:
          566|         let
          567|           keyFilter = filter (attrs: !isDisabled modulesPath disabled attrs);
             |                                       ^
          568|         in

       … from call site
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:567:39:
          566|         let
          567|           keyFilter = filter (attrs: !isDisabled modulesPath disabled attrs);
             |                                       ^
          568|         in

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:496:9:
          495|         in
          496|         structuredModule: elem structuredModule.key disabledKeys;
             |         ^
          497|

       … while calling the 'elem' builtin
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:496:27:
          495|         in
          496|         structuredModule: elem structuredModule.key disabledKeys;
             |                           ^
          497|

       … while calling the 'concatMap' builtin
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:494:26:
          493|
          494|           disabledKeys = concatMap ({ file, disabled }: map (moduleKey file) disabled) disabledList;
             |                          ^
          495|         in

       … while calling the 'concatLists' builtin
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:526:24:
          525|           collectResults = modules: {
          526|             disabled = concatLists (catAttrs "disabled" modules);
             |                        ^
          527|             inherit modules;

       … while evaluating the attribute 'disabled'
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:526:13:
          525|           collectResults = modules: {
          526|             disabled = concatLists (catAttrs "disabled" modules);
             |             ^
          527|             inherit modules;

       … while calling the 'concatLists' builtin
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:526:24:
          525|           collectResults = modules: {
          526|             disabled = concatLists (catAttrs "disabled" modules);
             |                        ^
          527|             inherit modules;

       … while evaluating the attribute 'disabled'
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:526:13:
          525|           collectResults = modules: {
          526|             disabled = concatLists (catAttrs "disabled" modules);
             |             ^
          527|             inherit modules;

       … while calling the 'concatLists' builtin
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:526:24:
          525|           collectResults = modules: {
          526|             disabled = concatLists (catAttrs "disabled" modules);
             |                        ^
          527|             inherit modules;

       … while evaluating a branch condition
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:544:19:
          543|                 (
          544|                   if module.disabledModules != [ ] then
             |                   ^
          545|                     [

       … from call site
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:535:24:
          534|             let
          535|               module = checkModule (loadModule args parentFile "${parentKey}:anon-${toString n}" x);
             |                        ^
          536|               collectedImports = collectStructuredModules module._file module.key module.imports args;

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:454:11:
          453|         if class != null then
          454|           m:
             |           ^
          455|           if m._class == null || m._class == class then

       … while evaluating a branch condition
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:455:11:
          454|           m:
          455|           if m._class == null || m._class == class then
             |           ^
          456|             m

       … in the left operand of the OR (||) operator
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:455:31:
          454|           m:
          455|           if m._class == null || m._class == class then
             |                               ^
          456|             m

       … from call site
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:535:37:
          534|             let
          535|               module = checkModule (loadModule args parentFile "${parentKey}:anon-${toString n}" x);
             |                                     ^
          536|               collectedImports = collectStructuredModules module._file module.key module.imports args;

       … while calling 'loadModule'
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:419:42:
          418|       loadModule =
          419|         args: fallbackFile: fallbackKey: m:
             |                                          ^
          420|         if isFunction m then

       … while evaluating a branch condition
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:420:9:
          419|         args: fallbackFile: fallbackKey: m:
          420|         if isFunction m then
             |         ^
          421|           unifyModuleSyntax fallbackFile fallbackKey (applyModuleArgs fallbackKey m args)

       … from call site
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/modules.nix:420:12:
          419|         args: fallbackFile: fallbackKey: m:
          420|         if isFunction m then
             |            ^
          421|           unifyModuleSyntax fallbackFile fallbackKey (applyModuleArgs fallbackKey m args)

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/trivial.nix:1131:5:
         1130|     in
         1131|     f: isFunction f || (f ? __functor && isFunction (f.__functor f));
             |     ^
         1132|

       … in the left operand of the OR (||) operator
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/trivial.nix:1131:21:
         1130|     in
         1131|     f: isFunction f || (f ? __functor && isFunction (f.__functor f));
             |                     ^
         1132|

       … while calling the 'isFunction' builtin
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/trivial.nix:1131:8:
         1130|     in
         1131|     f: isFunction f || (f ? __functor && isFunction (f.__functor f));
             |        ^
         1132|

       … while calling the 'elemAt' builtin
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/lists.nix:350:43:
          349|   */
          350|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                           ^
          351|

       … from call site
         at /home/spiage/repos/spiage/nixos-config/machines/a7.nix:20:5:
           19|     inputs.nixos-hardware.nixosModules.common-pc-ssd
           20|     inputs.vscode-server.nixosModules.default
             |     ^
           21|     ../profiles/boot/systemd-boot.nix

       … while calling anonymous lambda
         at «flakes-internal»/call-flake.nix:68:37:
           67|
           68|       inputs = mapAttrs (inputName: inputSpec: allNodes.${resolveInput inputSpec}.result) (
             |                                     ^
           69|         node.inputs or { }

       … while evaluating the attribute 'vscode-server.result'
         at «flakes-internal»/call-flake.nix:94:7:
           93|     {
           94|       result =
             |       ^
           95|         if node.flake or true then

       … in the left operand of the update (//) operator
         at «flakes-internal»/call-flake.nix:75:9:
           74|       result =
           75|         outputs
             |         ^
           76|         # We add the sourceInfo attribute for its metadata, as they are

       … from call site
         at «flakes-internal»/call-flake.nix:72:17:
           71|
           72|       outputs = flake.outputs (inputs // { self = result; });
             |                 ^
           73|

       … while calling 'outputs'
         at «github:nix-community/nixos-vscode-server/92ce71c3ba5a94f854e02d57b14af4997ab54ef0?narHash=sha256-yHmd2B13EtBUPLJ%2Bx0EaBwNkQr9LTne1arLVxT6hSnY%3D»/flake.nix:8:13:
            7|
            8|   outputs = {
             |             ^
            9|     self,

       … in the right operand of the update (//) operator

       … from call site
         at «github:nix-community/nixos-vscode-server/92ce71c3ba5a94f854e02d57b14af4997ab54ef0?narHash=sha256-yHmd2B13EtBUPLJ%2Bx0EaBwNkQr9LTne1arLVxT6hSnY%3D»/flake.nix:22:7:
           21|     in
           22|       eachSystem defaultSystems (system: let
             |       ^
           23|         pkgs = nixpkgs.legacyPackages.${system};

       … while calling 'eachSystem'
         at «github:numtide/flake-utils/cfacdce06f30d2b68473a46042957675eebb3401?narHash=sha256-H%2BRh19JDwRtpVPAWp64F%2BrlEtxUWBAQW28eAi3SRSzg%3D»/lib.nix:33:25:
           32|   #
           33|   eachSystem = systems: f:
             |                         ^
           34|     let

       … while calling the 'foldl'' builtin
         at «github:numtide/flake-utils/cfacdce06f30d2b68473a46042957675eebb3401?narHash=sha256-H%2BRh19JDwRtpVPAWp64F%2BrlEtxUWBAQW28eAi3SRSzg%3D»/lib.nix:80:5:
           79|     in
           80|     builtins.foldl' op { } systems
             |     ^
           81|   ;

       … while calling 'op'
         at «github:numtide/flake-utils/cfacdce06f30d2b68473a46042957675eebb3401?narHash=sha256-H%2BRh19JDwRtpVPAWp64F%2BrlEtxUWBAQW28eAi3SRSzg%3D»/lib.nix:61:19:
           60|       # Merge together the outputs for all systems.
           61|       op = attrs: system:
             |                   ^
           62|         let

       … while calling the 'foldl'' builtin
         at «github:numtide/flake-utils/cfacdce06f30d2b68473a46042957675eebb3401?narHash=sha256-H%2BRh19JDwRtpVPAWp64F%2BrlEtxUWBAQW28eAi3SRSzg%3D»/lib.nix:78:9:
           77|         in
           78|         builtins.foldl' op attrs (builtins.attrNames ret);
             |         ^
           79|     in

       … while calling the 'attrNames' builtin
         at «github:numtide/flake-utils/cfacdce06f30d2b68473a46042957675eebb3401?narHash=sha256-H%2BRh19JDwRtpVPAWp64F%2BrlEtxUWBAQW28eAi3SRSzg%3D»/lib.nix:78:35:
           77|         in
           78|         builtins.foldl' op attrs (builtins.attrNames ret);
             |                                   ^
           79|     in

       … from call site
         at «github:numtide/flake-utils/cfacdce06f30d2b68473a46042957675eebb3401?narHash=sha256-H%2BRh19JDwRtpVPAWp64F%2BrlEtxUWBAQW28eAi3SRSzg%3D»/lib.nix:63:17:
           62|         let
           63|           ret = f system;
             |                 ^
           64|           op = attrs: key:

       … while calling anonymous lambda
         at «github:nix-community/nixos-vscode-server/92ce71c3ba5a94f854e02d57b14af4997ab54ef0?narHash=sha256-yHmd2B13EtBUPLJ%2Bx0EaBwNkQr9LTne1arLVxT6hSnY%3D»/flake.nix:22:34:
           21|     in
           22|       eachSystem defaultSystems (system: let
             |                                  ^
           23|         pkgs = nixpkgs.legacyPackages.${system};

       … while evaluating the attribute 'legacyPackages.x86_64-darwin'
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/attrsets.nix:987:47:
          986|   */
          987|   nameValuePair = name: value: { inherit name value; };
             |                                               ^
          988|

       … from call site
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/attrsets.nix:1348:61:
         1347|   */
         1348|   genAttrs = names: f: genAttrs' names (n: nameValuePair n (f n));
             |                                                             ^
         1349|

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/flake.nix:232:11:
          231|         forAllSystems' (
          232|           system:
             |           ^
          233|           (import ./. {

       … from call site
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/flake.nix:233:12:
          232|           system:
          233|           (import ./. {
             |            ^
          234|             inherit system;

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/pkgs/top-level/impure.nix:12:1:
           11|
           12| {
             | ^
           13|   # We put legacy `system` into `localSystem`, if `localSystem` was not passed.

       … from call site
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/pkgs/top-level/impure.nix:55:1:
           54|
           55| import ./. (
             | ^
           56|   removeAttrs args [ "system" ]

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/pkgs/top-level/default.nix:21:1:
           20|
           21| {
             | ^
           22|   # The system packages will be built on. See the manual for the

       … from call site
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/pkgs/top-level/default.nix:108:6:
          107|   checked =
          108|     (throwIfNot (lib.isList overlays) "The overlays argument to nixpkgs must be a list.")
             |      ^
          109|       (throwIfNot (lib.all lib.isFunction overlays) "All overlays passed to nixpkgs must be functions.")

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/trivial.nix:982:40:
          981|   */
          982|   throwIfNot = cond: msg: if cond then x: x else throw msg;
             |                                        ^
          983|

       … from call site
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/pkgs/top-level/default.nix:113:9:
          112|       (
          113|         throwIf (
             |         ^
          114|           ((localSystem.isDarwin && localSystem.isx86) || (crossSystem.isDarwin && crossSystem.isx86))

       … while calling 'throwIf'
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/trivial.nix:1003:19:
         1002|   */
         1003|   throwIf = cond: msg: if cond then throw msg else x: x;
             |                   ^
         1004|

       … while calling the 'throw' builtin
         at «github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612?narHash=sha256-iffAls3iaNTyJC2faYcUXSI%2BGp02cDjYl%2BMygxKl2GI%3D»/lib/trivial.nix:1003:37:
         1002|   */
         1003|   throwIf = cond: msg: if cond then throw msg else x: x;
             |                                     ^
         1004|

       error: Nixpkgs 26.11 has dropped support for x86_64-darwin.

       The 26.05 stable branch still supports x86_64-darwin, and will
       receive security fixes until the end of 2026. If you use channels,
       you can switch to 26.05 as follows:

           $ sudo nix-channel --add https://nixos.org/channels/nixpkgs-26.05-darwin nixpkgs
           $ sudo nix-channel --update

       If this doesn’t work, you may need to run:

           # Lack of sudo is deliberate:
           $ nix-channel --remove nixpkgs

       If you use flakes, switch your flake input:

           inputs.nixpkgs = {
             url = "github:NixOS/nixpkgs/nixpkgs-26.05-darwin";
           };

       See the release notes for more information and alternatives:

         https://nixos.org/manual/nixpkgs/unstable/release-notes#x86_64-darwin-26.11
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."a7".config.system.build.nixos-rebuild' --show-trace --no-link' returned non-zero exit status 1.
```
