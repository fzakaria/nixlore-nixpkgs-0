From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {cudaPackages.nccl, onnxruntime}: remove reference to nvcc in binary
Date: Tue, 04 Nov 2025 00:13:28 +0000
Message-ID: <457803.rc2488220678@nixpkgs.nixlore.dev>
In-Reply-To: <457803.rc2487919334@nixpkgs.nixlore.dev>
References: <457803@nixpkgs.nixlore.dev> <457803.rc2487919334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457803#discussion_r2488220678
X-GitHub-Login: ConnorBaker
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

Any idea why NVCC is doing this now?
Is it possible it's a result of my making NVCC a single output? As in, whereas previously references were to a distinct `lib`, `include`, or `bin` output and Nix's closure scanning would keep those dependencies, but not the `dev` output which contained the setup hook?

EDIT: In particular, I'm concerned the dependency on NVCC is not some quirk of ONNX Runtime's build system or packaging, but rather an issue with the way NVCC is packaged or used in Nixpkgs, and that we'll see such a dependency on many pacakges built with NVCC. What are your thoughts?
