From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] cudaPackages_{11,12_0,12_1,12_2,12_3,12_4,12_5}: drop
Date: Thu, 21 Aug 2025 17:12:14 +0000
Message-ID: <434827.c3211453579@nixpkgs.nixlore.dev>
In-Reply-To: <434827@nixpkgs.nixlore.dev>
References: <434827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434827#issuecomment-3211453579
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While trying to run `nixpkgs-review` with a local evaluation (otherwise certain packages are marked as broken and shouldn't be):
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
         whose name attribute is located at /home/connor/.cache/nixpkgs-review/pr-434827-5/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'PROTOBUF_INCLUDE_PATH' of derivation 'tensorflow-gpu-2.13.0'
         at /home/connor/.cache/nixpkgs-review/pr-434827-5/nixpkgs/pkgs/development/python-modules/tensorflow/default.nix:401:5:
          400|     # to `/usr/include/...` which results in build failures.
          401|     PROTOBUF_INCLUDE_PATH = "${protobuf-core}/include";
             |     ^
          402|

       error: attribute 'protobufTF' missing
       at /home/connor/.cache/nixpkgs-review/pr-434827-5/nixpkgs/pkgs/top-level/python-packages.nix:17923:23:
        17922|       #cudaPackages = compat.cudaPackagesTF;
        17923|       protobuf-core = compat.protobufTF;
             |                       ^
        17924|       protobuf-python = compat.protobuf-pythonTF;
```
Any ideas?
