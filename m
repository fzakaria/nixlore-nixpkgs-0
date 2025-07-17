From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koboldcpp: 1.95.1 -> 1.96
Date: Thu, 17 Jul 2025 17:33:23 +0000
Message-ID: <426157.rc2213918727@nixpkgs.nixlore.dev>
In-Reply-To: <426157.patch.b5ba7396ade4@nixpkgs.nixlore.dev>
References: <426157@nixpkgs.nixlore.dev> <426157.patch.b5ba7396ade4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426157#discussion_r2213918727
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -88,6 +88,12 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>      (lib.optionals cublasSupport "CUDA_DOCKER_ARCH=${builtins.head cudaArches}")
>    ];
>  
> +  env = {
> +    # Fixes an issue where "fprintf" is being called with a format string that isn't a string literal
> +    NIX_CFLAGS_COMPILE = lib.optionalString vulkanSupport "-Wno-error=format-security";
> +    NIX_CXXFLAGS_COMPILE = lib.optionalString vulkanSupport "-Wno-error=format-security";
> +  };

This works, but I'm not sure if this is the "proper" way to do it, so please let me know if there's a better way
