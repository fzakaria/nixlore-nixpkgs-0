From: "yuri-becker" <yuri-becker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wayland & prismlauncher
Date: Sat, 25 Oct 2025 16:48:18 +0000
Message-ID: <455247.c3446894958@nixpkgs.nixlore.dev>
In-Reply-To: <455247@nixpkgs.nixlore.dev>
References: <455247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455247#issuecomment-3446894958
X-GitHub-Login: yuri-becker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also happens with packages that depend on qtbase-6.10.0, e.g. moonlight-qt through qt6.qtdeclarative

Logs...
```       … while evaluating attribute 'buildInputs' of derivation 'moonlight-qt-6.1.0'
         at /nix/store/yfzmnk75f009yb7b542kf4r7qaqq9kid-source/pkgs/stdenv/generic/make-derivation.nix:596:13:
          595|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          596|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          597|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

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

       … while evaluating derivation 'qtdeclarative-6.10.0'
         whose name attribute is located at /nix/store/yfzmnk75f009yb7b542kf4r7qaqq9kid-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'cmakeFlags' of derivation 'qtdeclarative-6.10.0'
         at /nix/store/yfzmnk75f009yb7b542kf4r7qaqq9kid-source/pkgs/stdenv/generic/make-derivation.nix:823:11:
          822|         // {
          823|           cmakeFlags = makeCMakeFlags attrs;
             |           ^
          824|           mesonFlags = makeMesonFlags attrs;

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

       … while evaluating derivation 'qtshadertools-6.10.0'
         whose name attribute is located at /nix/store/yfzmnk75f009yb7b542kf4r7qaqq9kid-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'propagatedBuildInputs' of derivation 'qtshadertools-6.10.0'
         at /nix/store/yfzmnk75f009yb7b542kf4r7qaqq9kid-source/pkgs/stdenv/generic/make-derivation.nix:603:13:
          602|             depsHostHostPropagated = elemAt (elemAt propagatedDependencies 1) 0;
          603|             propagatedBuildInputs = elemAt (elemAt propagatedDependencies 1) 1;
             |             ^
          604|             depsTargetTargetPropagated = elemAt (elemAt propagatedDependencies 2) 0;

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

       … while evaluating derivation 'qtbase-6.10.0'
         whose name attribute is located at /nix/store/yfzmnk75f009yb7b542kf4r7qaqq9kid-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'cmakeFlags' of derivation 'qtbase-6.10.0'
         at /nix/store/yfzmnk75f009yb7b542kf4r7qaqq9kid-source/pkgs/stdenv/generic/make-derivation.nix:823:11:
          822|         // {
          823|           cmakeFlags = makeCMakeFlags attrs;
             |           ^
          824|           mesonFlags = makeMesonFlags attrs;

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

       … while evaluating derivation 'qttranslations-6.10.0'
         whose name attribute is located at /nix/store/yfzmnk75f009yb7b542kf4r7qaqq9kid-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'nativeBuildInputs' of derivation 'qttranslations-6.10.0'
         at /nix/store/yfzmnk75f009yb7b542kf4r7qaqq9kid-source/pkgs/stdenv/generic/make-derivation.nix:593:13:
          592|             depsBuildBuild = elemAt (elemAt dependencies 0) 0;
          593|             nativeBuildInputs = elemAt (elemAt dependencies 0) 1;
             |             ^
          594|             depsBuildTarget = elemAt (elemAt dependencies 0) 2;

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

       … while evaluating derivation 'qttools-6.10.0'
         whose name attribute is located at /nix/store/yfzmnk75f009yb7b542kf4r7qaqq9kid-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'propagatedBuildInputs' of derivation 'qttools-6.10.0'
         at /nix/store/yfzmnk75f009yb7b542kf4r7qaqq9kid-source/pkgs/stdenv/generic/make-derivation.nix:603:13:
          602|             depsHostHostPropagated = elemAt (elemAt propagatedDependencies 1) 0;
          603|             propagatedBuildInputs = elemAt (elemAt propagatedDependencies 1) 1;
             |             ^
          604|             depsTargetTargetPropagated = elemAt (elemAt propagatedDependencies 2) 0;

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

       … while evaluating derivation 'qtbase-6.10.0'
         whose name attribute is located at /nix/store/yfzmnk75f009yb7b542kf4r7qaqq9kid-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'propagatedBuildInputs' of derivation 'qtbase-6.10.0'
         at /nix/store/yfzmnk75f009yb7b542kf4r7qaqq9kid-source/pkgs/stdenv/generic/make-derivation.nix:603:13:
          602|             depsHostHostPropagated = elemAt (elemAt propagatedDependencies 1) 0;
          603|             propagatedBuildInputs = elemAt (elemAt propagatedDependencies 1) 1;
             |             ^
          604|             depsTargetTargetPropagated = elemAt (elemAt propagatedDependencies 2) 0;

       … in the condition of the assert statement
         at /nix/store/yfzmnk75f009yb7b542kf4r7qaqq9kid-source/lib/customisation.nix:413:15:
          412|             outPath =
          413|               assert condition;
             |               ^
          414|               drv.${outputName}.outPath;

       … while evaluating the attribute 'handled'
         at /nix/store/yfzmnk75f009yb7b542kf4r7qaqq9kid-source/pkgs/stdenv/generic/check-meta.nix:749:9:
          748|         # or, alternatively, just output a warning message.
          749|         handled = (
             |         ^
          750|           if valid == "yes" then

       … from call site
         at /nix/store/yfzmnk75f009yb7b542kf4r7qaqq9kid-source/pkgs/stdenv/generic/check-meta.nix:753:14:
          752|           else if valid == "no" then
          753|             (handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; })
             |              ^
          754|           else if valid == "warn" then

       … while calling 'handleEvalIssue'
         at /nix/store/yfzmnk75f009yb7b542kf4r7qaqq9kid-source/pkgs/stdenv/generic/check-meta.nix:316:5:
          315|     { meta, attrs }:
          316|     {
             |     ^
          317|       reason,

       … while calling the 'throw' builtin
         at /nix/store/yfzmnk75f009yb7b542kf4r7qaqq9kid-source/pkgs/stdenv/generic/check-meta.nix:333:5:
          332|     in
          333|     handler msg;
             |     ^
          334|

       error: Package ‘wayland-1.24.0’ in /nix/store/yfzmnk75f009yb7b542kf4r7qaqq9kid-source/pkgs/development/libraries/wayland/default.nix:98 is marked as broken, refusing to evaluate.
```
