From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Module system types.attrTag implement declaration info in options
Date: Sat, 13 Jun 2026 19:54:47 +0000
Message-ID: <531031.rc3408525457@nixpkgs.nixlore.dev>
In-Reply-To: <531031.patch.495906d50abd@nixpkgs.nixlore.dev>
References: <531031@nixpkgs.nixlore.dev> <531031.patch.495906d50abd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531031#discussion_r3408525457
X-GitHub-Login: MattSturgeon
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

Nit: functions in `lib` should inherit functions from lib at the top of the file (i.e. `inherit (lib.lists) flatten`). This has a performance impact, which is important for nixpkgs-lib (but less important elsewhere).

You'll see large existing inherits at the top of the file.
