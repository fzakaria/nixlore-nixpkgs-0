From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.mkPackageVariants: init; openssl: migrate to mkPackageVariants
Date: Thu, 05 Mar 2026 00:52:36 +0000
Message-ID: <496617.rc2886930272@nixpkgs.nixlore.dev>
In-Reply-To: <496617.rc2886788641@nixpkgs.nixlore.dev>
References: <496617@nixpkgs.nixlore.dev> <496617.rc2886788641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496617#discussion_r2886930272
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -1047,4 +1047,248 @@ rec {
> [...]
> +        pkg.overrideAttrs (o: {
> +          passthru =
> +            o.passthru or { }
> +            // mkVariantPassthru variantArgs
> +            // {
> +              inherit variantArgs;
> +            };
> +        });

Yeah, derivations inside derivations are a non‐starter without several changes outside of Nixpkgs. `nix search` and `nix-env` can’t handle them either; it’s baked into the codebase.
