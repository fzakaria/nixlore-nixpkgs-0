From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.24.0 -> 0.30.4
Date: Fri, 05 Jun 2026 10:59:16 +0000
Message-ID: <527892.rc3362183748@nixpkgs.nixlore.dev>
In-Reply-To: <527892.patch.6432d78bff4d@nixpkgs.nixlore.dev>
References: <527892@nixpkgs.nixlore.dev> <527892.patch.6432d78bff4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527892#discussion_r3362183748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -236,20 +255,75 @@ goBuild (finalAttrs: {
> [...]
>        rocmTargets = builtins.concatStringsSep ";" rocmGpuTargets;
>  
> +      # Since 0.30, Ollama splits the llama.cpp build into per-accelerator
> +      # "runners" gated by OLLAMA_LLAMA_BACKENDS. Without setting it the
> +      # build silently produces only the CPU runner — ollama-cuda would
> +      # ship without `libggml-cuda.so` and fall back to CPU at runtime.
> +      # The accepted values map to cmake/local.cmake's elseif chain
> +      # (cuda_v12 / cuda_v13 / rocm_v7_1 / rocm_v7_2 / vulkan / cuda_jetpack*).

cuda_jetpack is not supported by us here.
