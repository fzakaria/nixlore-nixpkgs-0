From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: MinGW cross-compiler with useLLVM = true
Date: Fri, 03 Apr 2026 18:29:59 +0000
Message-ID: <506348.c4184664543@nixpkgs.nixlore.dev>
In-Reply-To: <506348@nixpkgs.nixlore.dev>
References: <506348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506348#issuecomment-4184664543
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After investigating more we need to add windows.pthreads to buildInputs, but when I try to do that it causes in a infinite recurrsion. Probably unrelated to the pthreads issue.
```
warning: ignoring the client-specified setting 'auto-optimise-store', because it is a restricted setting and you are not a trusted user
error:
       … while evaluating the attribute 'clang'
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/pkgs/development/compilers/llvm/common/default.nix:211:7:
          210|       # pick clang appropriate for package set we are targeting
          211|       clang =
             |       ^
          212|         if stdenv.targetPlatform.libc == null then

       … while evaluating the attribute 'clangUseLLVM'
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/pkgs/development/compilers/llvm/common/default.nix:289:7:
          288|
          289|       clangUseLLVM = wrapCCWith rec {
             |       ^
          290|         cc = self.clang-unwrapped;

       … from call site
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/pkgs/development/compilers/llvm/common/default.nix:289:22:
          288|
          289|       clangUseLLVM = wrapCCWith rec {
             |                      ^
          290|         cc = self.clang-unwrapped;

       … while calling 'wrapCCWith'
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/pkgs/top-level/all-packages.nix:4761:5:
         4760|   wrapCCWith =
         4761|     {
             |     ^
         4762|       cc,

       … from call site
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/pkgs/top-level/all-packages.nix:4783:5:
         4782|     }@extraArgs:
         4783|     callPackage ../build-support/cc-wrapper (
             |     ^
         4784|       let

       … while calling 'callPackageWith'
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/lib/customisation.nix:275:19:
          274|   callPackageWith =
          275|     autoArgs: fn: args:
             |                   ^
          276|     let

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/lib/customisation.nix:333:7:
          332|     if missingArgs == { } then
          333|       makeOverridable f allArgs
             |       ^
          334|     # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … from call site
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/lib/trivial.nix:1081:5:
         1080|     # TODO: Should we add call-time "type" checking like built in?
         1081|     __functor = self: f;
             |     ^
         1082|     __functionArgs = args;

       … while calling anonymous lambda
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/lib/customisation.nix:177:7:
          176|     decorate (
          177|       origArgs:
             |       ^
          178|       let

       … while evaluating a branch condition
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/lib/customisation.nix:198:7:
          197|       in
          198|       if isAttrs result then
             |       ^
          199|         result

       … while calling the 'isAttrs' builtin
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/lib/customisation.nix:198:10:
          197|       in
          198|       if isAttrs result then
             |          ^
          199|         result

       … from call site
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/lib/customisation.nix:179:18:
          178|       let
          179|         result = f origArgs;
             |                  ^
          180|

       … while calling anonymous lambda
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/pkgs/build-support/cc-wrapper/default.nix:8:1:
            7|
            8| {
             | ^
            9|   name ? "",

       … in the condition of the assert statement
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/pkgs/build-support/cc-wrapper/default.nix:394:1:
          393| # Ensure bintools matches
          394| assert libc_bin == bintools.libc_bin;
             | ^
          395| assert libc_dev == bintools.libc_dev;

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

       … while evaluating derivation 'mingw-w64-i686-w64-mingw32-13.0.0'
         whose name attribute is located at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:536:13

       … while evaluating attribute 'buildInputs' of derivation 'mingw-w64-i686-w64-mingw32-13.0.0'
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:588:13:
          587|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          588|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          589|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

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
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:536:13:
          535|           // {
          536|             ${if (attrs ? name || (attrs ? pname && attrs ? version)) then "name" else null} =
             |             ^
          537|               let

       … while evaluating the `name` attribute passed to builtins.derivationStrict

       … from call site
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:552:15:
          551|               in
          552|               lib.strings.sanitizeDerivationName (
             |               ^
          553|                 if attrs ? name then

       … while calling anonymous lambda
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/lib/strings.nix:2902:5:
         2901|     in
         2902|     string:
             |     ^
         2903|     # First detect the common case of already valid strings, to speed those up

       … while evaluating a branch condition
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/lib/strings.nix:2904:5:
         2903|     # First detect the common case of already valid strings, to speed those up
         2904|     if stringLength string <= 207 && okRegex string != null then
             |     ^
         2905|       unsafeDiscardStringContext string

       … in the left operand of the AND (&&) operator
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/lib/strings.nix:2904:35:
         2903|     # First detect the common case of already valid strings, to speed those up
         2904|     if stringLength string <= 207 && okRegex string != null then
             |                                   ^
         2905|       unsafeDiscardStringContext string

       … in the argument of the not operator
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/lib/strings.nix:2904:28:
         2903|     # First detect the common case of already valid strings, to speed those up
         2904|     if stringLength string <= 207 && okRegex string != null then
             |                            ^
         2905|       unsafeDiscardStringContext string

       … while calling the 'lessThan' builtin
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/lib/strings.nix:2904:28:
         2903|     # First detect the common case of already valid strings, to speed those up
         2904|     if stringLength string <= 207 && okRegex string != null then
             |                            ^
         2905|       unsafeDiscardStringContext string

       … while calling the 'stringLength' builtin
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/lib/strings.nix:2904:8:
         2903|     # First detect the common case of already valid strings, to speed those up
         2904|     if stringLength string <= 207 && okRegex string != null then
             |        ^
         2905|       unsafeDiscardStringContext string

       … from call site
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:543:30:
          542|                 # hash can't be the same. See #32986.
          543|                 hostSuffix = optionalString (!dontAddHostSuffix) stdenvHostSuffix;
             |                              ^
          544|

       … while calling 'optionalString'
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/lib/strings.nix:767:26:
          766|   */
          767|   optionalString = cond: string: if cond then string else "";
             |                          ^
          768|

       … while evaluating a branch condition
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/lib/strings.nix:767:34:
          766|   */
          767|   optionalString = cond: string: if cond then string else "";
             |                                  ^
          768|

       … in the argument of the not operator
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:543:47:
          542|                 # hash can't be the same. See #32986.
          543|                 hostSuffix = optionalString (!dontAddHostSuffix) stdenvHostSuffix;
             |                                               ^
          544|

       … in the right operand of the OR (||) operator
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:416:66:
          415|         ) == 0;
          416|       dontAddHostSuffix = attrs ? outputHash && !noNonNativeDeps || !stdenvHasCC;
             |                                                                  ^
          417|

       … in the argument of the not operator
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:416:70:
          415|         ) == 0;
          416|       dontAddHostSuffix = attrs ? outputHash && !noNonNativeDeps || !stdenvHasCC;
             |                                                                      ^
          417|

       … while evaluating the attribute 'hasCC'
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/pkgs/stdenv/generic/default.nix:211:18:
          210|
          211|       inherit cc hasCC;
             |                  ^
          212|

       … while evaluating the attribute 'llvmPackages.clangNoLibcxx'
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/pkgs/development/compilers/llvm/common/default.nix:409:7:
          408|       clangNoLibc = self.clangNoLibcWithBasicRt;
          409|       clangNoLibcxx = self.clangWithLibcAndBasicRt;
             |       ^
          410|

       … while evaluating the attribute 'clangWithLibcAndBasicRt'
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/pkgs/development/compilers/llvm/common/default.nix:358:7:
          357|
          358|       clangWithLibcAndBasicRt = wrapCCWith rec {
             |       ^
          359|         cc = self.clang-unwrapped;

       … from call site
         at /Users/eveeifyeve/github/eveeifyeve/nixpkgs/pkgs/development/compilers/llvm/common/default.nix:358:33:
          357|
          358|       clangWithLibcAndBasicRt = wrapCCWith rec {
             |                                 ^
          359|         cc = self.clang-unwrapped;

       (11 duplicate frames omitted)

       error: infinite recursion encountered
```
