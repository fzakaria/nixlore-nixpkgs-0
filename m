From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SML/NJ 2026.1
Date: Thu, 21 May 2026 20:42:04 +0000
Message-ID: <514732.rc3284208584@nixpkgs.nixlore.dev>
In-Reply-To: <514732.rc3284124585@nixpkgs.nixlore.dev>
References: <514732@nixpkgs.nixlore.dev> <514732.rc3284124585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514732#discussion_r3284208584
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/smlnj/llvm.nix b/pkgs/development/compilers/smlnj/llvm.nix
> @@ -0,0 +1,50 @@
> [...]
> +}:
> +let
> +  targets =
> +    lib.optional stdenv.targetPlatform.isx86_64 "X86"
> +    ++ lib.optional stdenv.targetPlatform.isAarch64 "AArch64";
> +in
> +stdenv.mkDerivation {
> +  pname = "smlnj-llvm-21.1";

I think it makes sense to include the whole name, since the git repo *is* [smlnj/smlnj-llvm-21.1](https://github.com/smlnj/smlnj-llvm-21.1/). Maybe the period should be an underscore or hyphen though; not sure.
