From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] cudaPackages: various component updates
Date: Thu, 08 Oct 2026 21:43:38 +0000
Message-ID: <570160.rc4224441112@nixpkgs.nixlore.dev>
In-Reply-To: <570160.patch.79c9525c3b9b@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev> <570160.patch.79c9525c3b9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160#discussion_r4224441112
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cudnn.nix b/pkgs/development/cuda-modules/packages/cudnn.nix
> @@ -43,6 +43,9 @@ buildRedist (
>        ${lib.getExe patchelf} ''${!outputLib:?}/lib/libcudnn_ops_infer.so --add-needed libcublas.so --add-needed libcublasLt.so
>      '';
>  
> +    # libcudnn_engines_runtime_compiled links directly against the driver library, which is provided at runtime.
> +    autoPatchelfIgnoreMissingDeps = [ "libcuda.so.1" ];

lololol
