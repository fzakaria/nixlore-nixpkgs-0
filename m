From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: use default configure script on windows
Date: Wed, 06 Aug 2025 23:52:57 +0000
Message-ID: <428871.rc2258557771@nixpkgs.nixlore.dev>
In-Reply-To: <428871.rc2258539205@nixpkgs.nixlore.dev>
References: <428871@nixpkgs.nixlore.dev> <428871.rc2258539205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428871#discussion_r2258557771
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -43,6 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
>        hash = "sha256-mpOyt9/ax3zrpaVYpYDnRmfdb+3kWFuR7vtg8Dty3yM=";
>      };
>  
> +  patches = [
> +    ./mingw-shared.patch
> +  ];
> +

That has been suggested before on other cross build package fixes and was found to still cause rebuilds. I believe this is because previously it was null and the conditional will return an empty array when false. If there was already a list of patches, gating it like that would prevent rebuilds but when adding a new `patches` field it doesn't seem to have any beneficial effect, sadly.
