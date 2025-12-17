From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Wed, 17 Dec 2025 13:33:41 +0000
Message-ID: <470883.rc2627094094@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2626652540@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2626652540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2627094094
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -47,38 +63,49 @@ let
> [...]
> +      selectedGrammars = f (tree-sitter.builtGrammars // builtGrammars);
> +
> +      grammarPlugins = map grammarToPlugin selectedGrammars;
> +
> +      queryPlugins = lib.pipe selectedGrammars [
> +        (map (g: g.passthru.associatedQuery or null))
> +        (builtins.filter (q: q != null))
> +      ];

[nvim-treesitter already ships with some queries](https://github.com/nvim-treesitter/nvim-treesitter/tree/main/runtime/queries) and it [does not install queries from the grammar repo](https://github.com/nvim-treesitter/nvim-treesitter/blob/4fc09bee78e91bf4ba471cdab4bf9dfa37fde51c/lua/nvim-treesitter/install.lua#L411), unless it is explicitly specified (there are no grammars with queries installation enabled by default (search [here](https://github.com/nvim-treesitter/nvim-treesitter/blob/4fc09bee78e91bf4ba471cdab4bf9dfa37fde51c/lua/nvim-treesitter/parsers.lua#L69) for word `queries`))
