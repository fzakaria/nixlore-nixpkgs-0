From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: add syclSupport; llama-cpp-sycl: init at 0.6.0
Date: Sat, 17 Oct 2026 15:37:10 +0000
Message-ID: <575183.rc4303277695@nixpkgs.nixlore.dev>
In-Reply-To: <575183.patch.c051189c09c7@nixpkgs.nixlore.dev>
References: <575183@nixpkgs.nixlore.dev> <575183.patch.c051189c09c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575183#discussion_r4303277695
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -215,7 +239,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>      installShellCompletion --cmd llama-server --bash <($out/bin/llama-server --completion-bash)
>    '';
> 
> -  doCheck = true;
> +  # The SYCL backend exits when it finds no device, and the sandbox has no GPU.
> +  doCheck = !syclSupport;

It seems like a bug in the backend?.. They [have](https://github.com/ggml-org/llama.cpp/blob/d81235049384534c167caea52b85a694f6103d14/ggml/src/ggml-sycl/ggml-sycl.cpp#L156-L173) some logic to gracefully handle missing devices but evidently it's not enough / too late.

For metal below, we handle this situation with `export GGML_METAL_DEVICES=0`. I wonder if the code upstream could be tweaked for similar behavior. Thoughts?
