From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm/libunwind: support building for WASM targets
Date: Tue, 10 Mar 2026 14:43:04 +0000
Message-ID: <498496.rc2912283857@nixpkgs.nixlore.dev>
In-Reply-To: <498496.patch.a5e869659855@nixpkgs.nixlore.dev>
References: <498496@nixpkgs.nixlore.dev> <498496.patch.a5e869659855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498496#discussion_r2912283857
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
> @@ -55,8 +56,33 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    NIX_CFLAGS_COMPILE = "-fwasm-exceptions -mllvm -wasm-use-legacy-eh=false";
> +  };
> +
> +  # https://github.com/llvm/llvm-project/pull/168449
> +  prePatch = lib.optionalString stdenv.hostPlatform.isWasm ''
> +    chmod -R +w ../libunwind/src
> +  '';
> +  patches = lib.optionals stdenv.hostPlatform.isWasm [

The PR is not merged, let's vendor it. Also, please add an extra line between the new attributes you've added.
