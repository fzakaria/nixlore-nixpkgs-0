From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {cudaPackages.nccl, onnxruntime}: remove reference to nvcc in binary
Date: Tue, 04 Nov 2025 14:11:57 +0000
Message-ID: <457803.rc2490682609@nixpkgs.nixlore.dev>
In-Reply-To: <457803.patch.1eb39d0ea75b@nixpkgs.nixlore.dev>
References: <457803@nixpkgs.nixlore.dev> <457803.patch.1eb39d0ea75b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457803#discussion_r2490682609
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
> @@ -318,6 +320,16 @@ effectiveStdenv.mkDerivation rec {
>        ../include/onnxruntime/core/session/onnxruntime_*.h
>    '';
>  
> +  # Since CUDA 12.8, the cuda_nvcc path leaks in the libonnxruntime_providers_cuda.so's `.nv_fatbin` section:
> +  # &devrt -L /nix/store/ygd3s9zm1pf77n3q3ac63v58www5scbc-...nvcc-.../bin/...
> +  # This string makes cuda_nvcc a runtime dependency of onnxruntime.
> +  # PR #457424 (https://github.com/NixOS/nixpkgs/commit/e617b8c8a53049ec10773bde26a22cce56410757)

Nooo I meant the 12.4->12.8 PR. Basically, the discussion and the result of bisection. The propagatedBuildInputs issue is probably irrelevant to the reader of onnxruntime, we just happened to mix them up
