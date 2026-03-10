From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm/libunwind: support building for WASM targets
Date: Tue, 10 Mar 2026 14:49:30 +0000
Message-ID: <498496.rc2912331478@nixpkgs.nixlore.dev>
In-Reply-To: <498496.patch.a5e869659855@nixpkgs.nixlore.dev>
References: <498496@nixpkgs.nixlore.dev> <498496.patch.a5e869659855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498496#discussion_r2912331478
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
> @@ -55,8 +56,33 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "LIBUNWIND_ENABLE_SHARED" enableShared)
>      (lib.cmakeFeature "LLVM_ENABLE_RUNTIMES" "libunwind")
>    ]
> +  ++ lib.optionals stdenv.hostPlatform.isWasm [
> +    # Required otherwise CMake fails to determine platform
> +    (lib.cmakeBool "UNIX" true)

Has this been reported upstream?
