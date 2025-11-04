From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {cudaPackages.nccl, onnxruntime}: remove reference to nvcc in binary
Date: Tue, 04 Nov 2025 14:21:39 +0000
Message-ID: <457803.rc2490721500@nixpkgs.nixlore.dev>
In-Reply-To: <457803.rc2487919334@nixpkgs.nixlore.dev>
References: <457803@nixpkgs.nixlore.dev> <457803.rc2487919334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457803#discussion_r2490721500
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
> @@ -318,6 +320,13 @@ effectiveStdenv.mkDerivation rec {
> [...]
>    '';
>  
> +  # Since CUDA 12.8, the cuda_nvcc path leaks in the libonnxruntime_providers_cuda.so's `.nv_fatbin` section:
> +  # &devrt -L /nix/store/ygd3s9zm1pf77n3q3ac63v58www5scbc-...nvcc-.../bin/...
> +  # This string makes cuda_nvcc a runtime dependency of onnxruntime.
> +  postFixup = lib.optionalString cudaSupport ''
> +    remove-references-to -t "${cudaPackages.cuda_nvcc}" $out/lib/libonnxruntime_providers_cuda.so
> +  '';

> Is it possible it's a result of my making NVCC a single output? As

Considered in the other thread, inclined to reject because the outputs were `[ "out" "static" ]`, no `dev` and no `include`
