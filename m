From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Mon, 29 Dec 2025 21:54:36 +0000
Message-ID: <470883.rc2651836860@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2644986136@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2644986136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2651836860
X-GitHub-Login: PerchunPak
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

> Plugins that depend on tree-sitter parsers typically don't depend on the queries provided by nvim-treesitter. They provide their own queries.

I've checked every plugin that uses `nvim-treesitter-parsers`

- `haskell-scope-highlighting-nvim` provides `scope_highlighting.scm`
- `hurl-nvim` does not provide any queries
- `markdoc-nvim` does not provide any queries
- `neotest-gtest` does not provide any queries
- `nvim-nu` provides some queries
- `nvim-test` does not provide any queries

As you can see, most of them do not provide queries. Also, I think you said a parser without queries doesn't really make sense?
