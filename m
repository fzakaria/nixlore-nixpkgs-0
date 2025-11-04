From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {cudaPackages.nccl, onnxruntime}: remove reference to nvcc in binary
Date: Tue, 04 Nov 2025 14:17:47 +0000
Message-ID: <457803.rc2490707049@nixpkgs.nixlore.dev>
In-Reply-To: <457803.patch.1eb39d0ea75b@nixpkgs.nixlore.dev>
References: <457803@nixpkgs.nixlore.dev> <457803.patch.1eb39d0ea75b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457803#discussion_r2490707049
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
> @@ -318,6 +320,16 @@ effectiveStdenv.mkDerivation rec {
> [...]
> +  # Since CUDA 12.8, the cuda_nvcc path leaks in the libonnxruntime_providers_cuda.so's `.nv_fatbin` section:
> +  # &devrt -L /nix/store/ygd3s9zm1pf77n3q3ac63v58www5scbc-...nvcc-.../bin/...
> +  # This string makes cuda_nvcc a runtime dependency of onnxruntime.
> +  # PR #457424 (https://github.com/NixOS/nixpkgs/commit/e617b8c8a53049ec10773bde26a22cce56410757)
> +  # fixed over-propagation of cudaPackages.cuda_nvcc, but this is necessary to effectively prevent
> +  # nccl's runtime dependency on nvcc.
> +  postFixup = lib.optionalString cudaSupport ''
> +    remove-references-to -t "${cudaPackages.cuda_nvcc}" ''${!outputLib}/lib/libonnxruntime_providers_cuda.so

Ok since I'm complaining about the comment anyway, here's 1 more: let's `disallowRequisites` so that next time we notice the error before it reaches `firefox`, and we don't have to run an entire investigation to decide whether the reference is legitimate
