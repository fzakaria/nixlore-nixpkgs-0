From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: don't clobber clang build with unwrapped compiler
Date: Sat, 04 Jul 2026 16:46:04 +0000
Message-ID: <537844.rc3523529434@nixpkgs.nixlore.dev>
In-Reply-To: <537844.patch.154f4693b955@nixpkgs.nixlore.dev>
References: <537844@nixpkgs.nixlore.dev> <537844.patch.154f4693b955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537844#discussion_r3523529434
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -802,6 +802,10 @@ stdenv.mkDerivation (
>        "--cc=${stdenv.cc.targetPrefix}clang"
>        "--cxx=${stdenv.cc.targetPrefix}clang++"
>      ]
> +    ++ optionals withCudaLLVM [
> +      # Unwrapped compiler because it will be retargeted and used freestanding with --cuda-device-only.
> +      "--nvcc=${clang.cc}/bin/clang"

```suggestion
      "--nvcc=${lib.getExe buildPackages.clang.cc}"
```
