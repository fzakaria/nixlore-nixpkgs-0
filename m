From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix build with llvm 22 for several packages
Date: Sat, 09 May 2026 17:35:47 +0000
Message-ID: <494634.rc3213530838@nixpkgs.nixlore.dev>
In-Reply-To: <494634.patch.1b539713f395@nixpkgs.nixlore.dev>
References: <494634@nixpkgs.nixlore.dev> <494634.patch.1b539713f395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494634#discussion_r3213530838
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gb/gbenchmark/package.nix b/pkgs/by-name/gb/gbenchmark/package.nix
> @@ -39,7 +39,9 @@ stdenv.mkDerivation (finalAttrs: {
>    #
>    # This might be a problem with our Clang, as it does not reproduce
>    # with Xcode, but we just work around it by silencing the warning.
> -  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-c++17-attribute-extensions";
> +  env.NIX_CFLAGS_COMPILE =
> +    "-Wno-error=c2y-extensions"
> +    + lib.optionalString stdenv.cc.isClang "-Wno-c++17-attribute-extensions";

Same as the fontforge one
