From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Replace "// optionalAttrs" with nullable attr name
Date: Thu, 07 Aug 2025 15:24:40 +0000
Message-ID: <430969.rc2260669420@nixpkgs.nixlore.dev>
In-Reply-To: <430969.rc2257926682@nixpkgs.nixlore.dev>
References: <430969@nixpkgs.nixlore.dev> <430969.rc2257926682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430969#discussion_r2260669420
X-GitHub-Login: YorikSar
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

We have only a couple duplications here, so the benefit might be too small for the cost of another binding.
