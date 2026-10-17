From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: add syclSupport; llama-cpp-sycl: init at 0.6.0
Date: Sat, 17 Oct 2026 15:57:51 +0000
Message-ID: <575183.rc4303356676@nixpkgs.nixlore.dev>
In-Reply-To: <575183.patch.c051189c09c7@nixpkgs.nixlore.dev>
References: <575183@nixpkgs.nixlore.dev> <575183.patch.c051189c09c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575183#discussion_r4303356676
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -57,7 +62,14 @@ let
>    # It's necessary to consistently use backendStdenv when building with CUDA support,
>    # otherwise we get libstdc++ errors downstream.
>    # cuda imposes an upper bound on the gcc version
> -  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
> +  effectiveStdenv =
> +    if cudaSupport then

Is there a world where `config.cudaSupport = true` but we still want to build `llama-cpp-sycl`? If so, this may not work since CUDA stdenv will get precedence.
