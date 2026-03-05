From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.mkPackageVariants: init; openssl: migrate to mkPackageVariants
Date: Thu, 05 Mar 2026 00:01:23 +0000
Message-ID: <496617.rc2886788641@nixpkgs.nixlore.dev>
In-Reply-To: <496617.patch.48d87fd901cc@nixpkgs.nixlore.dev>
References: <496617@nixpkgs.nixlore.dev> <496617.patch.48d87fd901cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496617#discussion_r2886788641
X-GitHub-Login: quantenzitrone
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

How do we tell the nixpkgs search which attributes should be shown?
How do we tell hydra where all the package variants are located that need to be evaluated?

As far as I know this is currently done through `recurseForDerivations = true;`, so all attribute sets with that attribute are also searched for derivations.

This does not work for attributes in passthru. We can't search every package for derivations.
