From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Wed, 17 Dec 2025 21:13:44 +0000
Message-ID: <470883.rc2628670848@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2628550051@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2628550051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2628670848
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

> > My suggestion would be to have withX build a single derivation that symlinks all the individual queries and parsers (so they're in a single parsers or queries directory, respectively, from nvim's point of view).
> 
> Someone already tried to do that, but it broke a lot of things, so it is not really possible

What broke? nvim-treesitter installs parsers and queries like that, so I see no reason why it shouldn't be possible.

See also [my comment about nvim-treesitter planning to install queries that are bundled with parsers](https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2628563001). We cannot assume that nvim-treesitter will be the source of all queries in the future.
