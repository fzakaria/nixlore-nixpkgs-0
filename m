From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: fix argument list too long errors
Date: Tue, 11 Aug 2026 16:11:02 +0000
Message-ID: <548791.rc3759682286@nixpkgs.nixlore.dev>
In-Reply-To: <548791.rc3707017020@nixpkgs.nixlore.dev>
References: <548791@nixpkgs.nixlore.dev> <548791.rc3707017020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548791#discussion_r3759682286
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/gcc-collect-no-env-var.patch b/pkgs/development/compilers/gcc/patches/gcc-collect-no-env-var.patch

If I switch it out to use `fetchpatch` instead then I get, which seems to be some sort of bootstrapping issue (?):

Details
```
error:
       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       … while evaluating strict
         at «internal»:1:552:
       … while calling the 'derivationStrict' builtin
         at «internal»:1:208:
       … while evaluating derivation 'gcc-wrapper-15.3.0'
         whose name attribute is located at /home/teo/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11
         at /home/teo/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11:
          650|         derivationArg = removeAttrs attrs removedOrReplacedAttrNames // {
          651|           ${if (attrs ? name || (attrs ? pname && attrs ? version)) then "name" else null} =
             |           ^
          652|             let

       … while evaluating attribute 'bintools' of derivation 'gcc-wrapper-15.3.0'

       … while calling the 'getAttr' builtin
         at «internal»:1:500:
       … while evaluating the second argument passed to builtins.getAttr

       … while calling the 'derivationStrict' builtin
         at «internal»:1:208:
       … while evaluating derivation 'binutils-wrapper-2.46'
         whose name attribute is located at /home/teo/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11
         at /home/teo/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11:
          650|         derivationArg = removeAttrs attrs removedOrReplacedAttrNames // {
          651|           ${if (attrs ? name || (attrs ? pname && attrs ? version)) then "name" else null} =
             |           ^
          652|             let

       … while evaluating attribute 'bintools_bin' of derivation 'binutils-wrapper-2.46'

       … while calling the 'getAttr' builtin
         at «internal»:1:500:
       … while evaluating the second argument passed to builtins.getAttr

       … while calling the 'derivationStrict' builtin
         at «internal»:1:208:
       … while evaluating derivation 'binutils-2.46'
         whose name attribute is located at /home/teo/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11
         at /home/teo/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11:
          650|         derivationArg = removeAttrs attrs removedOrReplacedAttrNames // {
          651|           ${if (attrs ? name || (attrs ? pname && attrs ? version)) then "name" else null} =
             |           ^
          652|             let

       … while evaluating attribute 'buildInputs' of derivation 'binutils-2.46'
         at /home/teo/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:722:11:
          721|           depsHostHost = hostHostOutputs;
          722|           buildInputs = hostTargetOutputs;
             |           ^
          723|           depsTargetTarget = targetTargetOutputs;

       … while calling the 'getAttr' builtin
         at «internal»:1:500:
       … while evaluating the second argument passed to builtins.getAttr

       … while calling the 'derivationStrict' builtin
         at «internal»:1:208:
       … while evaluating derivation 'zlib-1.3.2'
         whose name attribute is located at /home/teo/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11
         at /home/teo/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11:
          650|         derivationArg = removeAttrs attrs removedOrReplacedAttrNames // {
          651|           ${if (attrs ? name || (attrs ? pname && attrs ? version)) then "name" else null} =
             |           ^
          652|             let

       … while evaluating attribute 'stdenv' of derivation 'zlib-1.3.2'
         at /home/teo/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:704:19:
          703|             );
          704|           inherit stdenv;
             |                   ^
          705|

       … while calling the 'getAttr' builtin
         at «internal»:1:500:
       … while evaluating the second argument passed to builtins.getAttr

       … while calling the 'derivationStrict' builtin
         at «internal»:1:208:
       … while evaluating derivation 'bootstrap-stage3-stdenv-linux'
         whose name attribute is located at /home/teo/git/nixpkgs/pkgs/stdenv/generic/default.nix:122:15
         at /home/teo/git/nixpkgs/pkgs/stdenv/generic/default.nix:122:15:
          121|       ${if config.contentAddressedByDefault then "outputHashMode" else null} = "recursive";
          122|       inherit name pname version;
             |               ^
          123|       inherit disallowedRequisites;

       … while evaluating attribute 'defaultNativeBuildInputs' of derivation 'bootstrap-stage3-stdenv-linux'
         at /home/teo/git/nixpkgs/pkgs/stdenv/generic/default.nix:168:9:
          167|         shell
          168|         defaultNativeBuildInputs
             |         ^
          169|         defaultBuildInputs

       … while calling the 'getAttr' builtin
         at «internal»:1:500:
       … while evaluating the second argument passed to builtins.getAttr

       … while calling the 'derivationStrict' builtin
         at «internal»:1:208:
       … while evaluating derivation 'patchelf-0.15.2'
         whose name attribute is located at /home/teo/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11
         at /home/teo/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11:
          650|         derivationArg = removeAttrs attrs removedOrReplacedAttrNames // {
          651|           ${if (attrs ? name || (attrs ? pname && attrs ? version)) then "name" else null} =
             |           ^
          652|             let

       … while evaluating attribute 'stdenv' of derivation 'patchelf-0.15.2'
         at /home/teo/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:704:19:
          703|             );
          704|           inherit stdenv;
             |                   ^
          705|

       … while calling the 'getAttr' builtin
         at «internal»:1:500:
       … while evaluating the second argument passed to builtins.getAttr

       … while calling the 'derivationStrict' builtin
         at «internal»:1:208:
       … while evaluating derivation 'bootstrap-stage2-stdenv-linux'
         whose name attribute is located at /home/teo/git/nixpkgs/pkgs/stdenv/generic/default.nix:122:15
         at /home/teo/git/nixpkgs/pkgs/stdenv/generic/default.nix:122:15:
          121|       ${if config.contentAddressedByDefault then "outputHashMode" else null} = "recursive";
          122|       inherit name pname version;
             |               ^
          123|       inherit disallowedRequisites;

       … while evaluating attribute 'defaultNativeBuildInputs' of derivation 'bootstrap-stage2-stdenv-linux'
         at /home/teo/git/nixpkgs/pkgs/stdenv/generic/default.nix:168:9:
          167|         shell
          168|         defaultNativeBuildInputs
             |         ^
          169|         defaultBuildInputs

       … while calling the 'getAttr' builtin
         at «internal»:1:500:
       … while evaluating the second argument passed to builtins.getAttr

       … while calling the 'derivationStrict' builtin
         at «internal»:1:208:
       … while evaluating derivation 'bootstrap-stage2-gcc-wrapper-15.3.0'
         whose name attribute is located at /home/teo/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11
         at /home/teo/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11:
          650|         derivationArg = removeAttrs attrs removedOrReplacedAttrNames // {
          651|           ${if (attrs ? name || (attrs ? pname && attrs ? version)) then "name" else null} =
             |           ^
          652|             let

       … while evaluating attribute 'cc' of derivation 'bootstrap-stage2-gcc-wrapper-15.3.0'

       … while calling the 'getAttr' builtin
         at «internal»:1:500:
       … while evaluating the second argument passed to builtins.getAttr

       … while calling the 'derivationStrict' builtin
         at «internal»:1:208:
       … while evaluating derivation 'xgcc-15.3.0'
         whose name attribute is located at /home/teo/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11
         at /home/teo/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11:
          650|         derivationArg = removeAttrs attrs removedOrReplacedAttrNames // {
          651|           ${if (attrs ? name || (attrs ? pname && attrs ? version)) then "name" else null} =
             |           ^
          652|             let

       … while evaluating attribute 'patches' of derivation 'xgcc-15.3.0'
         at /home/teo/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:743:19:
          742|
          743|           inherit patches;
             |                   ^
          744|

       … from call site
         at /home/teo/git/nixpkgs/pkgs/development/compilers/gcc/default.nix:107:13:
          106|
          107|   patches = callFile ./patches { };
             |             ^
          108|

       … while calling anonymous lambda
         at /home/teo/git/nixpkgs/lib/customisation.nix:308:19:
          307|     in
          308|     autoArgs: fn: args:
             |                   ^
          309|     let

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/teo/git/nixpkgs/lib/customisation.nix:323:7:
          322|     if unpassedArgs == { } || all (value: value) (attrValues unpassedArgs) then
          323|       makeOverridable f allArgs
             |       ^
          324|     else

       … from call site
         at /home/teo/git/nixpkgs/lib/trivial.nix:1183:7:
         1182|     g: {
         1183|       __functor = self: g;
             |       ^
         1184|       __functionArgs = fArgs;

       … while calling 'f''
         at /home/teo/git/nixpkgs/lib/customisation.nix:159:9:
          158|       f' =
          159|         origArgs:
             |         ^
          160|         let

       … while calling the 'isAttrs' builtin
         at /home/teo/git/nixpkgs/lib/customisation.nix:175:12:
          174|         in
          175|         if isAttrs result then
             |            ^
          176|           result

       … from call site
         at /home/teo/git/nixpkgs/lib/customisation.nix:161:20:
          160|         let
          161|           result = f origArgs;
             |                    ^
          162|

       … while calling anonymous lambda
         at /home/teo/git/nixpkgs/pkgs/development/compilers/gcc/patches/default.nix:1:1:
            1| {
             | ^
            2|   lib,

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/teo/git/nixpkgs/pkgs/development/compilers/gcc/patches/default.nix:110:5:
          109| # Don't pass entire command line via env var. Fixes: https://github.com/NixOS/nixpkgs/issues/41340
          110| ++ (fetchpatch {
             |     ^
          111|   name = "collect-gcc-no-env-var.patch";

       … from call site
         at /home/teo/git/nixpkgs/lib/trivial.nix:1083:5:
         1082|     # TODO: Should we add call-time "type" checking like built in?
         1083|     __functor = self: f;
             |     ^
         1084|     __functionArgs = args;

       … while calling anonymous lambda
         at /home/teo/git/nixpkgs/pkgs/build-support/fetchpatch/default.nix:13:1:
           12|
           13| {
             | ^
           14|   relative ? null,

       … from call site
         at /home/teo/git/nixpkgs/pkgs/build-support/fetchpatch/default.nix:44:3:
           43| else
           44|   fetchurl (
             |   ^
           45|     {

       error: function 'anonymous lambda' called with unexpected arguments 'nativeBuildInputs' and 'postFetch'
       at /home/teo/git/nixpkgs/pkgs/build-support/fetchurl/boot.nix:34:1:
           33| in
           34| {
             | ^
           35|   url ? head urls,

       note: trace involved the following derivations:
       derivation 'gcc-wrapper-15.3.0'
       derivation 'binutils-wrapper-2.46'
       derivation 'binutils-2.46'
       derivation 'zlib-1.3.2'
       derivation 'bootstrap-stage3-stdenv-linux'
       derivation 'patchelf-0.15.2'
       derivation 'bootstrap-stage2-stdenv-linux'
       derivation 'bootstrap-stage2-gcc-wrapper-15.3.0'
       derivation 'xgcc-15.3.0'
```
