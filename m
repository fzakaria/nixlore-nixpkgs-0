From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Replace "// optionalAttrs" with nullable attr name
Date: Wed, 06 Aug 2025 18:12:54 +0000
Message-ID: <430969.rc2257926682@nixpkgs.nixlore.dev>
In-Reply-To: <430969.patch.1d4489dc3265@nixpkgs.nixlore.dev>
References: <430969@nixpkgs.nixlore.dev> <430969.patch.1d4489dc3265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430969#discussion_r2257926682
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -478,8 +476,8 @@ let
>  
>          derivationArg =
>            removeAttrs attrs removedOrReplacedAttrNames
> -          // (optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
> -            name =
> +          // {
> +            ${if (attrs ? name || (attrs ? pname && attrs ? version)) then "name" else null} =

I wonder if there's value to extracting the various boolean checks like `attrs ? name` and `attrs ? version` into the let block?
