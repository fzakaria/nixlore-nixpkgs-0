From: "dvorak0" <dvorak0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Sun, 05 Oct 2025 00:06:25 +0000
Message-ID: <431371.c3368617022@nixpkgs.nixlore.dev>
In-Reply-To: <431371@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#issuecomment-3368617022
X-GitHub-Login: dvorak0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, just checked: I cherry-picked the commit to my branch (https://github.com/dvorak0/nixpkgs/tree/nixos-24.05-dingtalk) it's still not working.

It's probably because I'm still on NixOS 24.04. The following log is for your reference:

```
❯ home-manager switch --show-trace
Home Manager not found at ….
trace: warning: `overrideScope'` (from `lib.makeScope`) has been renamed to `overrideScope`.
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'home-manager-generation'
         whose name attribute is located at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/pkgs/stdenv/generic/make-derivation.nix:333:7

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-generation'

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/pkgs/build-support/trivial-builders/default.nix:68:16:

           67|         enableParallelBuilding = true;
           68|         inherit buildCommand name;
             |                ^
           69|         passAsFile = [ "buildCommand" ]

       … while evaluating derivation 'activation-script'
         whose name attribute is located at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/pkgs/stdenv/generic/make-derivation.nix:333:7

       … while evaluating attribute 'text' of derivation 'activation-script'

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/pkgs/build-support/trivial-builders/default.nix:103:16:

          102|       ({
          103|         inherit text executable checkPhase allowSubstitutes preferLocalBuild;
             |                ^
          104|         passAsFile = [ "text" ]

       … while calling 'mkCmd'

         at /home/dvorak/.nix-defexpr/channels/home-manager/modules/home-environment.nix:666:17:

          665|       let
          666|         mkCmd = res: ''
             |                 ^
          667|             _iNote "Activating %s" "${res.name}"

       … while calling anonymous lambda

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/lib/attrsets.nix:1205:18:

         1204|         mapAttrs
         1205|           (name: value:
             |                  ^
         1206|             if isAttrs value && cond value

       … from call site

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/lib/attrsets.nix:1208:18:

         1207|             then recurse (path ++ [ name ]) value
         1208|             else f (path ++ [ name ]) value);
             |                  ^
         1209|     in

       … while calling anonymous lambda

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/lib/modules.nix:242:72:

          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the option `home.activation.installPackages.data':

       … while calling anonymous lambda

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/lib/modules.nix:824:28:

          823|         # Process mkMerge and mkIf properties.
          824|         defs' = concatMap (m:
             |                            ^
          825|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/home/dvorak/.nix-defexpr/channels/home-manager/modules/home-environment.nix':

       … from call site

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/lib/modules.nix:825:137:

          824|         defs' = concatMap (m:
          825|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          826|         ) defs;

       … while calling 'dischargeProperties'

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/lib/modules.nix:896:25:

          895|   */
          896|   dischargeProperties = def:
             |                         ^
          897|     if def._type or "" == "merge" then

       … while evaluating derivation 'home-manager-path'
         whose name attribute is located at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/pkgs/stdenv/generic/make-derivation.nix:333:7

       … while evaluating attribute 'passAsFile' of derivation 'home-manager-path'

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/pkgs/build-support/trivial-builders/default.nix:69:9:

           68|         inherit buildCommand name;
           69|         passAsFile = [ "buildCommand" ]
             |         ^
           70|           ++ (derivationArgs.passAsFile or [ ]);

       … while calling anonymous lambda

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/lib/attrsets.nix:1205:18:

         1204|         mapAttrs
         1205|           (name: value:
             |                  ^
         1206|             if isAttrs value && cond value

       … from call site

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/lib/attrsets.nix:1208:18:

         1207|             then recurse (path ++ [ name ]) value
         1208|             else f (path ++ [ name ]) value);
             |                  ^
         1209|     in

       … while calling anonymous lambda

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/lib/modules.nix:242:72:

          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the option `home.packages':

       … from call site

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/lib/modules.nix:846:59:

          845|       if isDefined then
          846|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |                                                           ^
          847|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … while calling 'merge'

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/lib/types.nix:552:20:

          551|       check = isList;
          552|       merge = loc: defs:
             |                    ^
          553|         map (x: x.value) (filter (x: x ? value) (concatLists (imap1 (n: def:

       … while calling anonymous lambda

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/lib/types.nix:553:35:

          552|       merge = loc: defs:
          553|         map (x: x.value) (filter (x: x ? value) (concatLists (imap1 (n: def:
             |                                   ^
          554|           imap1 (m: def':

       … while calling anonymous lambda

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/lib/lists.nix:334:29:

          333|   */
          334|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                             ^
          335|

       … from call site

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/lib/lists.nix:334:32:

          333|   */
          334|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                ^
          335|

       … while calling anonymous lambda

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/lib/types.nix:554:21:

          553|         map (x: x.value) (filter (x: x ? value) (concatLists (imap1 (n: def:
          554|           imap1 (m: def':
             |                     ^
          555|             (mergeDefinitions

       … while calling anonymous lambda

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/lib/modules.nix:824:28:

          823|         # Process mkMerge and mkIf properties.
          824|         defs' = concatMap (m:
             |                            ^
          825|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/home/dvorak/.config/home-manager/home.nix':

       … from call site

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/lib/modules.nix:825:137:

          824|         defs' = concatMap (m:
          825|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          826|         ) defs;

       … while calling 'dischargeProperties'

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/lib/modules.nix:896:25:

          895|   */
          896|   dischargeProperties = def:
             |                         ^
          897|     if def._type or "" == "merge" then

       … while calling '_internalCallByNamePackageFile'

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/pkgs/top-level/by-name-overlay.nix:56:36:

           55|   # Because at that point the code in ./stage.nix can be changed to not allow definitions in `all-packages.nix` to override ones from `pkgs/by-name` anymore and throw an error if that happens instead.
           56|   _internalCallByNamePackageFile = file: self.callPackage file { };
             |                                    ^
           57| }

       … from call site

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/pkgs/top-level/by-name-overlay.nix:56:42:

           55|   # Because at that point the code in ./stage.nix can be changed to not allow definitions in `all-packages.nix` to override ones from `pkgs/by-name` anymore and throw an error if that happens instead.
           56|   _internalCallByNamePackageFile = file: self.callPackage file { };
             |                                          ^
           57| }

       … while calling 'callPackageWith'

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/lib/customisation.nix:212:35:

          211|   */
          212|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          213|     let

       … from call site

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/lib/trivial.nix:895:7:

          894|     { # TODO: Should we add call-time "type" checking like built in?
          895|       __functor = self: f;
             |       ^
          896|       __functionArgs = args;

       … while calling anonymous lambda

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/lib/customisation.nix:136:17:

          135|     in
          136|     mirrorArgs (origArgs:
             |                 ^
          137|     let

       … from call site

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/lib/customisation.nix:138:16:

          137|     let
          138|       result = f origArgs;
             |                ^
          139|

       … while calling anonymous lambda

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/pkgs/by-name/di/dingtalk/package.nix:1:1:

            1| {
             | ^
            2|   callPackage,

       … from call site

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/pkgs/by-name/di/dingtalk/package.nix:17:1:

           16| in
           17| callPackage (if stdenv.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix) {
             | ^
           18|   inherit pname;

       … while calling 'callPackageWith'

         at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/lib/customisation.nix:212:35:

          211|   */
          212|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          213|     let

       error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "libgbm" at /nix/store/v2jc6vsxgih1w4zr24cld5gi54ymf94c-nixos-24.05-dingtalk.tar.gz/nixos/pkgs/by-name/di/dingtalk/linux.nix:22, did you mean "libXpm", "libabw" or "libaom"?'
```
