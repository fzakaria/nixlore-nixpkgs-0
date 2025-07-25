From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openmpi: build on platform without ucx
Date: Fri, 25 Jul 2025 09:49:32 +0000
Message-ID: <427890.rc2230670860@nixpkgs.nixlore.dev>
In-Reply-To: <427890.patch.41d9acc3f742@nixpkgs.nixlore.dev>
References: <427890@nixpkgs.nixlore.dev> <427890.patch.41d9acc3f742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427890#discussion_r2230670860
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uc/ucx/package.nix b/pkgs/by-name/uc/ucx/package.nix
> @@ -103,11 +103,12 @@ stdenv'.mkDerivation (finalAttrs: {
> [...]
>      description = "Unified Communication X library";
>      homepage = "https://www.openucx.org";
> -    license = licenses.bsd3;
> -    platforms = platforms.linux;
> -    maintainers = [ maintainers.markuskowa ];
> +    license = lib.licenses.bsd3;
> +    platforms = lib.platforms.linux;
> +    badPlatforms = lib.platforms.loongarch64;

Is there anything wort commenting here?
