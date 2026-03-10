From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm/libunwind: support building for WASM targets
Date: Tue, 10 Mar 2026 14:49:25 +0000
Message-ID: <498496.rc2912330922@nixpkgs.nixlore.dev>
In-Reply-To: <498496.patch.a5e869659855@nixpkgs.nixlore.dev>
References: <498496@nixpkgs.nixlore.dev> <498496.patch.a5e869659855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498496#discussion_r2912330922
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
> @@ -55,8 +56,33 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # Required otherwise CMake fails to determine platform
> +    (lib.cmakeBool "UNIX" true)
> +  ]
>    ++ devExtraCmakeFlags;
>  
> +  env = lib.optionalAttrs stdenv.hostPlatform.isWasm {
> +    # New EH model is needed for Unwind-wasm.c
> +    NIX_CFLAGS_COMPILE = "-fwasm-exceptions -mllvm -wasm-use-legacy-eh=false";

Is there really no better way to set this than going behind the back of the build system?
