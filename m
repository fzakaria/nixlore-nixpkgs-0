From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fetch{url,zip,git}: restructure with `lib.extendMkDerivation`
Date: Thu, 30 Oct 2025 19:21:14 +0000
Message-ID: <455994.c3469703588@nixpkgs.nixlore.dev>
In-Reply-To: <455994@nixpkgs.nixlore.dev>
References: <455994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455994#issuecomment-3469703588
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to mention the error I received and will try out the things you suggested.

```
       … while evaluating derivation 'zstd-1.5.7'
         whose name attribute is located at /home/sandro/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'src' of derivation 'zstd-1.5.7'
         at /home/sandro/src/nixpkgs/pkgs/tools/compression/zstd/default.nix:34:3:
           33|
           34|   src = fetchFromGitHub {
             |   ^
           35|     owner = "facebook";

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/sandro/src/nixpkgs/pkgs/tools/compression/zstd/default.nix:34:9:
           33|
           34|   src = fetchFromGitHub {
             |         ^
           35|     owner = "facebook";

       … from call site
         at /home/sandro/src/nixpkgs/lib/trivial.nix:1009:5:
         1008|     # TODO: Should we add call-time "type" checking like built in?
         1009|     __functor = self: f;
             |     ^
         1010|     __functionArgs = args;

       … while calling anonymous lambda
         at /home/sandro/src/nixpkgs/lib/customisation.nix:161:7:
          160|     mirrorArgs (
          161|       origArgs:
             |       ^
          162|       let

       … while evaluating a branch condition
         at /home/sandro/src/nixpkgs/lib/customisation.nix:182:7:
          181|       in
          182|       if isAttrs result then
             |       ^
          183|         result

       … while calling the 'isAttrs' builtin
         at /home/sandro/src/nixpkgs/lib/customisation.nix:182:10:
          181|       in
          182|       if isAttrs result then
             |          ^
          183|         result

       … from call site
         at /home/sandro/src/nixpkgs/lib/customisation.nix:163:18:
          162|       let
          163|         result = f origArgs;
             |                  ^
          164|

       … while calling anonymous lambda
         at /home/sandro/src/nixpkgs/pkgs/build-support/fetchgithub/default.nix:9:3:
            8| lib.makeOverridable (
            9|   {
             |   ^
           10|     owner,

       … in the left operand of the update (//) operator
         at /home/sandro/src/nixpkgs/pkgs/build-support/fetchgithub/default.nix:164:3:
          163|
          164|   fetcher fetcherArgs
             |   ^
          165|   // {

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/sandro/src/nixpkgs/pkgs/build-support/fetchgithub/default.nix:164:3:
          163|
          164|   fetcher fetcherArgs
             |   ^
          165|   // {

       … from call site
         at /home/sandro/src/nixpkgs/lib/trivial.nix:1009:5:
         1008|     # TODO: Should we add call-time "type" checking like built in?
         1009|     __functor = self: f;
             |     ^
         1010|     __functionArgs = args;

       … while calling anonymous lambda
         at /home/sandro/src/nixpkgs/lib/customisation.nix:846:9:
          845|       (
          846|         fpargs:
             |         ^
          847|         transformDrv (

       … from call site
         at /home/sandro/src/nixpkgs/lib/customisation.nix:847:9:
          846|         fpargs:
          847|         transformDrv (
             |         ^
          848|           constructDrv (extendsWithExclusion excludeDrvArgNames extendDrvArgs (toFunction fpargs))

       … while calling 'id'
         at /home/sandro/src/nixpkgs/lib/trivial.nix:40:8:
           39|   */
           40|   id = x: x;
             |        ^
           41|

       … from call site
         at /home/sandro/src/nixpkgs/lib/customisation.nix:848:11:
          847|         transformDrv (
          848|           constructDrv (extendsWithExclusion excludeDrvArgNames extendDrvArgs (toFunction fpargs))
             |           ^
          849|         )

       … while calling 'fetchurl'
         at /home/sandro/src/nixpkgs/pkgs/build-support/prefer-remote-fetch/default.nix:25:14:
           24|   fetchsvn = args: super.fetchsvn ({ preferLocalBuild = false; } // args);
           25|   fetchurl = args: super.fetchurl ({ preferLocalBuild = false; } // args);
             |              ^
           26|   mkNugetSource = args: super.mkNugetSource ({ preferLocalBuild = false; } // args);

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/sandro/src/nixpkgs/pkgs/build-support/prefer-remote-fetch/default.nix:25:20:
           24|   fetchsvn = args: super.fetchsvn ({ preferLocalBuild = false; } // args);
           25|   fetchurl = args: super.fetchurl ({ preferLocalBuild = false; } // args);
             |                    ^
           26|   mkNugetSource = args: super.mkNugetSource ({ preferLocalBuild = false; } // args);

       … from call site
         at /home/sandro/src/nixpkgs/lib/trivial.nix:1009:5:
         1008|     # TODO: Should we add call-time "type" checking like built in?
         1009|     __functor = self: f;
             |     ^
         1010|     __functionArgs = args;

       … while calling anonymous lambda
         at /home/sandro/src/nixpkgs/lib/customisation.nix:846:9:
          845|       (
          846|         fpargs:
             |         ^
          847|         transformDrv (

       … from call site
         at /home/sandro/src/nixpkgs/lib/customisation.nix:847:9:
          846|         fpargs:
          847|         transformDrv (
             |         ^
          848|           constructDrv (extendsWithExclusion excludeDrvArgNames extendDrvArgs (toFunction fpargs))

       … while calling 'id'
         at /home/sandro/src/nixpkgs/lib/trivial.nix:40:8:
           39|   */
           40|   id = x: x;
             |        ^
           41|

       … from call site
         at /home/sandro/src/nixpkgs/lib/customisation.nix:848:11:
          847|         transformDrv (
          848|           constructDrv (extendsWithExclusion excludeDrvArgNames extendDrvArgs (toFunction fpargs))
             |           ^
          849|         )

       … while calling 'mkDerivation'
         at /home/sandro/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:66:18:
           65|   */
           66|   mkDerivation = fnOrAttrs: makeDerivationExtensible (toFunction fnOrAttrs);
             |                  ^
           67|

       … from call site
         at /home/sandro/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:66:29:
           65|   */
           66|   mkDerivation = fnOrAttrs: makeDerivationExtensible (toFunction fnOrAttrs);
             |                             ^
           67|

       … while calling 'makeDerivationExtensible'
         at /home/sandro/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:77:5:
           76|   makeDerivationExtensible =
           77|     rattrs:
             |     ^
           78|     let

       … from call site
         at /home/sandro/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:138:22:
          137|
          138|       finalPackage = mkDerivationSimple overrideAttrs args;
             |                      ^
          139|

       … from call site
         at /home/sandro/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:84:14:
           83|       # An infinite recursion here can be caused by having the attribute names of expression `e` in `.overrideAttrs(finalAttrs: previousAttrs: e)` depend on `finalAttrs`. Only the attribute values of `e` can depend on `finalAttrs`.
           84|       args = rattrs (args // { inherit finalPackage overrideAttrs; });
             |              ^
           85|       #              ^^^^

       … while calling 'extendsWithExclusion'
         at /home/sandro/src/nixpkgs/lib/customisation.nix:830:30:
          829|       extendsWithExclusion =
          830|         excludedNames: g: f: final:
             |                              ^
          831|         let

       … in the right operand of the update (//) operator
         at /home/sandro/src/nixpkgs/lib/customisation.nix:834:47:
          833|         in
          834|         removeAttrs previous excludedNames // g final previous;
             |                                               ^
          835|     in

       … from call site
         at /home/sandro/src/nixpkgs/lib/customisation.nix:834:47:
          833|         in
          834|         removeAttrs previous excludedNames // g final previous;
             |                                               ^
          835|     in

       … from call site
         at /home/sandro/src/nixpkgs/lib/customisation.nix:848:80:
          847|         transformDrv (
          848|           constructDrv (extendsWithExclusion excludeDrvArgNames extendDrvArgs (toFunction fpargs))
             |                                                                                ^
          849|         )

       … while calling 'toFunction'
         at /home/sandro/src/nixpkgs/lib/trivial.nix:1120:16:
         1119|   */
         1120|   toFunction = v: if isFunction v then v else k: v;
             |                ^
         1121|

       … while evaluating a branch condition
         at /home/sandro/src/nixpkgs/lib/trivial.nix:1120:19:
         1119|   */
         1120|   toFunction = v: if isFunction v then v else k: v;
             |                   ^
         1121|

       … from call site
         at /home/sandro/src/nixpkgs/lib/trivial.nix:1120:22:
         1119|   */
         1120|   toFunction = v: if isFunction v then v else k: v;
             |                      ^
         1121|

       … while calling 'isFunction'
         at /home/sandro/src/nixpkgs/lib/trivial.nix:1043:16:
         1042|   */
         1043|   isFunction = f: builtins.isFunction f || (f ? __functor && isFunction (f.__functor f));
             |                ^
         1044|

       … in the left operand of the OR (||) operator
         at /home/sandro/src/nixpkgs/lib/trivial.nix:1043:41:
         1042|   */
         1043|   isFunction = f: builtins.isFunction f || (f ? __functor && isFunction (f.__functor f));
             |                                         ^
         1044|

       … while calling the 'isFunction' builtin
         at /home/sandro/src/nixpkgs/lib/trivial.nix:1043:19:
         1042|   */
         1043|   isFunction = f: builtins.isFunction f || (f ? __functor && isFunction (f.__functor f));
             |                   ^
         1044|

       … in the right operand of the update (//) operator
         at /home/sandro/src/nixpkgs/pkgs/build-support/prefer-remote-fetch/default.nix:25:69:
           24|   fetchsvn = args: super.fetchsvn ({ preferLocalBuild = false; } // args);
           25|   fetchurl = args: super.fetchurl ({ preferLocalBuild = false; } // args);
             |                                                                     ^
           26|   mkNugetSource = args: super.mkNugetSource ({ preferLocalBuild = false; } // args);

       error: expected a set but found a function: «lambda extendsWithExclusion @ /home/sandro/src/nixpkgs/lib/customisation.nix:830:30»
```
