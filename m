From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] cudaPackages_{11,12_0,12_1,12_2,12_3,12_4,12_5}: drop
Date: Thu, 21 Aug 2025 20:32:40 +0000
Message-ID: <434827.c3211991796@nixpkgs.nixlore.dev>
In-Reply-To: <434827@nixpkgs.nixlore.dev>
References: <434827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434827#issuecomment-3211991796
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I'm running into this error:
```console
error:
       … while querying the derivation named 'tensorflow-gpu-2.13.0'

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

       … while evaluating derivation 'tensorflow-gpu-2.13.0'
         whose name attribute is located at /home/connor/.cache/nixpkgs-review/pr-434827-7/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'TF_CUDA_PATHS' of derivation 'tensorflow-gpu-2.13.0'
         at /home/connor/.cache/nixpkgs-review/pr-434827-7/nixpkgs/pkgs/development/python-modules/tensorflow/default.nix:415:5:
          414|     TF_NEED_CUDA = tfFeature cudaSupport;
          415|     TF_CUDA_PATHS = lib.optionalString cudaSupport "${cudatoolkitDevMerged},${cudnnMerged},${lib.getLib nccl}";
             |     ^
          416|     TF_CUDA_COMPUTE_CAPABILITIES = lib.concatStringsSep "," cudaCapabilities;

       … from call site
         at /home/connor/.cache/nixpkgs-review/pr-434827-7/nixpkgs/pkgs/development/python-modules/tensorflow/default.nix:415:21:
          414|     TF_NEED_CUDA = tfFeature cudaSupport;
          415|     TF_CUDA_PATHS = lib.optionalString cudaSupport "${cudatoolkitDevMerged},${cudnnMerged},${lib.getLib nccl}";
             |                     ^
          416|     TF_CUDA_COMPUTE_CAPABILITIES = lib.concatStringsSep "," cudaCapabilities;

       … while calling 'optionalString'
         at /home/connor/.cache/nixpkgs-review/pr-434827-7/nixpkgs/lib/strings.nix:736:26:
          735|   */
          736|   optionalString = cond: string: if cond then string else "";
             |                          ^
          737|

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

       … while evaluating derivation 'cudnn-merged'
         whose name attribute is located at /home/connor/.cache/nixpkgs-review/pr-434827-7/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'paths' of derivation 'cudnn-merged'
         at /home/connor/.cache/nixpkgs-review/pr-434827-7/nixpkgs/pkgs/build-support/trivial-builders/default.nix:618:11:
          617|           inherit preferLocalBuild allowSubstitutes;
          618|           paths = mapPaths (path: "${path}${stripPrefix}") paths;
             |           ^
          619|           passAsFile = [ "paths" ];

       … while calling anonymous lambda
         at /home/connor/.cache/nixpkgs-review/pr-434827-7/nixpkgs/pkgs/build-support/trivial-builders/default.nix:600:11:
          599|         map (
          600|           path:
             |           ^
          601|           if path == null then

       … while evaluating a branch condition
         at /home/connor/.cache/nixpkgs-review/pr-434827-7/nixpkgs/pkgs/build-support/trivial-builders/default.nix:601:11:
          600|           path:
          601|           if path == null then
             |           ^
          602|             null

       … from call site
         at /home/connor/.cache/nixpkgs-review/pr-434827-7/nixpkgs/pkgs/development/python-modules/tensorflow/default.nix:119:8:
          118|     paths = [
          119|       (lib.getDev cudaPackages.${cudnnAttribute})
             |        ^
          120|       (lib.getLib cudaPackages.${cudnnAttribute})

       … while calling 'getOutput'
         at /home/connor/.cache/nixpkgs-review/pr-434827-7/nixpkgs/lib/attrsets.nix:1755:13:
         1754|   getOutput =
         1755|     output: pkg:
             |             ^
         1756|     if !pkg ? outputSpecified || !pkg.outputSpecified then pkg.${output} or pkg.out or pkg else pkg;

       … while evaluating a branch condition
         at /home/connor/.cache/nixpkgs-review/pr-434827-7/nixpkgs/lib/attrsets.nix:1756:5:
         1755|     output: pkg:
         1756|     if !pkg ? outputSpecified || !pkg.outputSpecified then pkg.${output} or pkg.out or pkg else pkg;
             |     ^
         1757|

       … in the left operand of the OR (||) operator
         at /home/connor/.cache/nixpkgs-review/pr-434827-7/nixpkgs/lib/attrsets.nix:1756:31:
         1755|     output: pkg:
         1756|     if !pkg ? outputSpecified || !pkg.outputSpecified then pkg.${output} or pkg.out or pkg else pkg;
             |                               ^
         1757|

       … in the argument of the not operator
         at /home/connor/.cache/nixpkgs-review/pr-434827-7/nixpkgs/lib/attrsets.nix:1756:9:
         1755|     output: pkg:
         1756|     if !pkg ? outputSpecified || !pkg.outputSpecified then pkg.${output} or pkg.out or pkg else pkg;
             |         ^
         1757|

       error: attribute 'cudnn_8_6' missing
       at /home/connor/.cache/nixpkgs-review/pr-434827-7/nixpkgs/pkgs/development/python-modules/tensorflow/default.nix:119:19:
          118|     paths = [
          119|       (lib.getDev cudaPackages.${cudnnAttribute})
             |                   ^
          120|       (lib.getLib cudaPackages.${cudnnAttribute})
       Did you mean one of cudnn_8_9, cudnn_9_7 or cudnn_9_8?
```
