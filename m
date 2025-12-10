From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: intersect given and available `meta.platforms`
Date: Wed, 10 Dec 2025 16:36:25 +0000
Message-ID: <457308.rc2607394791@nixpkgs.nixlore.dev>
In-Reply-To: <457308.rc2484771371@nixpkgs.nixlore.dev>
References: <457308@nixpkgs.nixlore.dev> <457308.rc2484771371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457308#discussion_r2607394791
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -406,10 +406,9 @@ lib.extendMkDerivation {
> [...]
>  
> -      meta = {
> +      meta = meta // {
>          # Add default meta information.
> -        platforms = go.meta.platforms or lib.platforms.all;
> -      }
> -      // meta;
> +        platforms = lib.intersectLists meta.platforms or lib.platforms.all go.meta.platforms;

That is go.meta.platforms.

```suggestion
        platforms = lib.intersectLists (meta.platforms or lib.platforms.all) go.meta.platforms;
```
