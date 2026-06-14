From: "d18g" <d18g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Module system types.attrTag implement declaration info in options
Date: Sun, 14 Jun 2026 06:39:17 +0000
Message-ID: <531031.rc3409128714@nixpkgs.nixlore.dev>
In-Reply-To: <531031.rc3408525457@nixpkgs.nixlore.dev>
References: <531031@nixpkgs.nixlore.dev> <531031.rc3408525457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531031#discussion_r3409128714
X-GitHub-Login: d18g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1140,6 +1140,28 @@ rec {
> [...]
> +            mapAttrs (_: opt: opt.type.getSubModules) tags
> +          );
> +        in
> +        if tagsWithSubModules == { } then null else [ tagsWithSubModules ];
> +      substSubModules =
> +        allWrappedModules:
> +        let
> +          tagsWithNewTypes = zipAttrsWith (tag: mods: tags.${tag}.type.substSubModules (lib.flatten mods)) (

Thank you for explaining the rational. Fixed.
