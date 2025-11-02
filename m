From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: intersect given and available `meta.platforms`
Date: Sun, 02 Nov 2025 11:39:25 +0000
Message-ID: <457308.rc2484771371@nixpkgs.nixlore.dev>
In-Reply-To: <457308.patch.e307c274222d@nixpkgs.nixlore.dev>
References: <457308@nixpkgs.nixlore.dev> <457308.patch.e307c274222d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457308#discussion_r2484771371
X-GitHub-Login: acid-bong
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

IMHO, Go should have a list of good and bad target platforms, like Rustc has
