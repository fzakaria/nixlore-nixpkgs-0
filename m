From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Thu, 18 Dec 2025 10:30:14 +0000
Message-ID: <470883.rc2630467160@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2628550051@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2628550051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2630467160
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -15,30 +14,53 @@ self: super:
>  let
>    inherit (neovimUtils) grammarToPlugin;
>  
> -  overrides = prev: {
> +  buildQueries =

> > What broke?
> 
> [Everything.](https://github.com/NixOS/nixpkgs/pull/341079)

The PR doesn't really say what exactly broke. It just says "a lot of weird regressions".
The issue #341442 that it closes appears to be a problem that is caused by plugins depending on nvim-treesitter without any grammars - which is a non-issue with nvim-treesitter `main`.

Regarding https://github.com/NixOS/nixpkgs/pull/319233#issuecomment-2339271761 and figsoda's reasoning to split grammars into separate plugins: It's the same non-issue:

> this pr makes it work normally by making nvim-treesitter depend on separate derivations of the grammars, this will also allow other plugins to depend on specific nvim-treesitter plugins without clashing

Since the `main` branch, plugins shouldn't depend on nvim-treesitter, as nvim-treesitter no longer provides a module API for plugins to depend on.
If a plugin depends on a tree-sitter parser `foo`, it should depend on `nvim-treesitter.parsers.foo` directly, not on `nvim-treesitter.withPlugins (ps: [ps.foo])`.

Regardless of whether or not some of us can reproduce it, it's clear from your initial comment that having lots of parsers + queries on the runtimepath *can* lead to long startup times.
So we should address that.

I recommend that we try the collated grammar/queries derivation approach, and we can test it to see if we run into any other regressions.
We could potentially also add a check to the vim plugins to ensure none of them depend on nvim-treesitter directly.
