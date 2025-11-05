From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {cudaPackages.nccl, onnxruntime}: remove reference to nvcc in binary
Date: Wed, 05 Nov 2025 13:16:18 +0000
Message-ID: <457803.rc2494439053@nixpkgs.nixlore.dev>
In-Reply-To: <457803.rc2494350551@nixpkgs.nixlore.dev>
References: <457803@nixpkgs.nixlore.dev> <457803.rc2494350551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457803#discussion_r2494439053
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
> @@ -318,6 +321,12 @@ effectiveStdenv.mkDerivation rec {
>        ../include/onnxruntime/core/session/onnxruntime_*.h
>    '';
>  
> +  # See comments in `cudaPackages.nccl`
> +  postFixup = lib.optionalString cudaSupport ''
> +    remove-references-to -t "${lib.getBin cuda_nvcc}" ''${!outputLib}/lib/libonnxruntime_providers_cuda.so
> +  '';
> +  disallowedRequisites = [ (lib.getBin cuda_nvcc) ];

@matdibu no, the irony is that evaluating `disallowedRequisites` without wegank's fix would require `allowUnfree`
