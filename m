From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.mkPackageVariants: init; openssl: migrate to mkPackageVariants
Date: Thu, 05 Mar 2026 13:53:32 +0000
Message-ID: <496617.rc2890133921@nixpkgs.nixlore.dev>
In-Reply-To: <496617.rc2886788641@nixpkgs.nixlore.dev>
References: <496617@nixpkgs.nixlore.dev> <496617.rc2886788641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496617#discussion_r2890133921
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

While writing down the new version of my [RFC 197](https://github.com/NixOS/rfcs/pull/197) I thought we could maybe make all versioned packages package sets like we currently do for nix with `nixVersions`.
If we do that it would be consistent to also have versioned package sets be in a package-set-set like currently for `ocamlPackages` with `ocaml-ng` and `lixPackages` with `lixPackageSets`.
