From: "MDM23" <MDM23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealist: 3.2.4 -> 3.5.3
Date: Mon, 01 Sep 2025 11:56:43 +0000
Message-ID: <432234.rc2313754494@nixpkgs.nixlore.dev>
In-Reply-To: <432234.r3173356371@nixpkgs.nixlore.dev>
References: <432234@nixpkgs.nixlore.dev> <432234.r3173356371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432234#discussion_r2313754494
X-GitHub-Login: MDM23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
> @@ -46,28 +46,48 @@ let
>            }
>          );
>      };
> -
>  in
> -stdenv.mkDerivation (finalAttrs: {
> +stdenv.mkDerivation (finalAttrs: rec {

Please avoid using `rec`. I guess you added it to be able to use `node_modules` within `nativeBuildInputs` below? It would be better to write `finalAttrs.node_modules`, but it seems unnecessary to put it into `nativeBuildInputs` in the first place.
