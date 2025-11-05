From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Wed, 05 Nov 2025 22:53:32 +0000
Message-ID: <437723.c3493948379@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#issuecomment-3493948379
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect 71228337e5da42af00d5fda8f991a79ff9e46261 caused this minor eval of an obscure attribute:

```
$ nix-instantiate -A cudaPackages.tests.onnx-tensorrt.long
error:
       … while calling the 'abort' builtin
         at /home/slyfox/dev/git/nixpkgs-master/lib/customisation.nix:323:7:
          322|     else
          323|       abort "lib.customisation.callPackageWith: ${error}";
             |       ^
          324|

       error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "onnx-tensorrt" at /home/slyfox/dev/git/nixpkgs-master/pkgs/development/cuda-modules/packages/tests/onnx-tensorrt/long.nix:4'
```
