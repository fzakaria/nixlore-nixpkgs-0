From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv.mkDerivation: add attributePositionInformation
Date: Wed, 20 May 2026 15:33:01 +0000
Message-ID: <522257.rc3275189326@nixpkgs.nixlore.dev>
In-Reply-To: <522257.patch.bef416a1b6ae@nixpkgs.nixlore.dev>
References: <522257@nixpkgs.nixlore.dev> <522257.patch.bef416a1b6ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522257#discussion_r3275189326
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -1038,6 +1038,22 @@ let
> [...]
> +            process =
> +              a:
> +              builtins.mapAttrs (
> +                name: value:
> +                {
> +                  __pos = builtins.unsafeGetAttrPos name a;
> +                }
> +                // lib.optionalAttrs (lib.isAttrs value) (value.attributePositionInformation or (process value))

Shouldn't use `lib.` in this file, instead inherit all symbols individually at the top
