From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: intersect given and available `meta.platforms`
Date: Wed, 10 Dec 2025 17:28:11 +0000
Message-ID: <457308.rc2607576896@nixpkgs.nixlore.dev>
In-Reply-To: <457308.rc2484771371@nixpkgs.nixlore.dev>
References: <457308@nixpkgs.nixlore.dev> <457308.rc2484771371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457308#discussion_r2607576896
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

neither presence nor absence will fail: attr selection [has precedence](https://nix.dev/manual/nix/2.32/language/operators.html) over function application anyway

and Rust has it like that too: https://github.com/NixOS/nixpkgs/blob/558250507ecca4df5b6dddd71512c33c78eb3b29/pkgs/build-support/rust/build-rust-package/default.nix#L178
