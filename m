From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lunasvg, plutosvg, plutovg: Add module testers and cmake config options
Date: Thu, 24 Jul 2025 18:01:37 +0000
Message-ID: <428096.rc2229195942@nixpkgs.nixlore.dev>
In-Reply-To: <428096.patch.6f6cc673b8d8@nixpkgs.nixlore.dev>
References: <428096@nixpkgs.nixlore.dev> <428096.patch.6f6cc673b8d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428096#discussion_r2229195942
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plutosvg/package.nix b/pkgs/by-name/pl/plutosvg/package.nix
> @@ -41,13 +43,27 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      validatePkgConfig
>    ];
> +
> +  buildInputs = lib.optional enable_freetype freetype;
> +
>    propagatedBuildInputs = [
>      plutovg
> +    freetype

This should be optional based on `enable_freetype`
