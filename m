From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix build with llvm 22 for several packages
Date: Sat, 09 May 2026 17:35:33 +0000
Message-ID: <494634.rc3213530145@nixpkgs.nixlore.dev>
In-Reply-To: <494634.patch.e48514a021aa@nixpkgs.nixlore.dev>
References: <494634@nixpkgs.nixlore.dev> <494634.patch.e48514a021aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494634#discussion_r3213530145
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fontforge/package.nix b/pkgs/by-name/fo/fontforge/package.nix
> @@ -82,7 +82,9 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    # do not use x87's 80-bit arithmetic, rounding errors result in very different font binaries
> -  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isi686 "-msse2 -mfpmath=sse";
> +  env.NIX_CFLAGS_COMPILE =
> +    "-Wno-error=incompatible-pointer-types"
> +    + lib.optionalString stdenv.hostPlatform.isi686 "-msse2 -mfpmath=sse";

Wouldn't this cause the string to be `-Wno-error=incompatible-pointer-types-msse2 -mfpmath=sse` (without the space between `-types` and `-msse2`?
