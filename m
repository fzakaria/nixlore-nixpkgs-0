From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SML/NJ 2026.1
Date: Sun, 19 Jul 2026 18:57:06 +0000
Message-ID: <514732.rc3611155543@nixpkgs.nixlore.dev>
In-Reply-To: <514732.rc3284124585@nixpkgs.nixlore.dev>
References: <514732@nixpkgs.nixlore.dev> <514732.rc3284124585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514732#discussion_r3611155543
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

The LLVM derivation is fully custom and isn't useful outside of SML/NJ, so tracking the SML/NJ version makes the most sense. Perhaps I could just make the pname `smlnj-llvm` to avoid confusion?
