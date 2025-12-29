From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Mon, 29 Dec 2025 21:11:42 +0000
Message-ID: <470883.rc2651782461@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2644986136@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2644986136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2651782461
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -47,38 +70,54 @@ let
> [...]
> +      selectedGrammars = f (tree-sitter.builtGrammars // builtGrammars);
> +
> +      grammarPlugins = map grammarToPlugin selectedGrammars;
> +
> +      queryPlugins = lib.pipe selectedGrammars [
> +        (map (g: g.passthru.associatedQuery or null))
> +        (builtins.filter (q: q != null))
> +      ];

> Also, a plugin may depend on a parser, but not nvim-treesitter, so only installing nvim-treesitter-parsers.xyz makes sense.

Plugins that depend on tree-sitter parsers typically don't depend on the queries provided by nvim-treesitter. They provide [their own queries](https://github.com/andymass/vim-matchup/blob/1c276e12b49a83c1bdca74351187b8adea5da4b9/after/queries).

kulala.nvim was the only exception I have come across, and that's not a hard dependency.
I personally think it would be better for plugins to be explicit about depending on nvim-treesitter queries.
