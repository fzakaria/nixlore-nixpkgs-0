From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cudnn: add missing nvrtc runtime dependency
Date: Wed, 17 Dec 2025 02:10:41 +0000
Message-ID: <471394.rc2625345962@nixpkgs.nixlore.dev>
In-Reply-To: <471394.patch.d893175673bf@nixpkgs.nixlore.dev>
References: <471394@nixpkgs.nixlore.dev> <471394.patch.d893175673bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471394#discussion_r2625345962
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cudnn.nix b/pkgs/development/cuda-modules/packages/cudnn.nix
> @@ -42,6 +43,13 @@ buildRedist (
>        ${lib.getExe patchelf} ''${!outputLib:?}/lib/libcudnn_ops_infer.so --add-needed libcublas.so --add-needed libcublasLt.so
>      '';
>  
> +    # CuDNN depends on libnvrtc.so at runtime via dlopen, as mentioned here in one small error description
> +    # https://docs.nvidia.com/deeplearning/cudnn/backend/latest/api/cudnn-graph-library.html
> +    patchelfFlagsArray = [
> +      "--set-rpath"
> +      "${lib.getLib cuda_nvrtc}/lib:\$ORIGIN"

Better use `appendRunpaths` (`--add-rpath`), which is more composable
