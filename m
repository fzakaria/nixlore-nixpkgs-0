From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Module system types.attrTag implement declaration info in options
Date: Sat, 13 Jun 2026 19:57:00 +0000
Message-ID: <531031.rc3408528081@nixpkgs.nixlore.dev>
In-Reply-To: <531031.patch.495906d50abd@nixpkgs.nixlore.dev>
References: <531031@nixpkgs.nixlore.dev> <531031.patch.495906d50abd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531031#discussion_r3408528081
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1140,6 +1140,28 @@ rec {
> [...]
> +        if tagsWithSubModules == { } then null else [ tagsWithSubModules ];
> +      substSubModules =
> +        allWrappedModules:
> +        let
> +          tagsWithNewTypes = zipAttrsWith (tag: mods: tags.${tag}.type.substSubModules (lib.flatten mods)) (
> +            concatMap (
> +              { _file, imports }:
> +              map (mapAttrs (tag: mods: (map (lib.setDefaultModuleLocation _file) mods))) imports

Same nit (`inherit (lib.modules) setDefaultModuleLocation`). Also, we can partially-apply the mapping function:

```suggestion
              map (mapAttrs (_: map (setDefaultModuleLocation _file))) imports
```
