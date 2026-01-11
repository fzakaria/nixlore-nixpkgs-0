From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: find required deps for a parser
Date: Sun, 11 Jan 2026 14:18:39 +0000
Message-ID: <478853.rc2679600114@nixpkgs.nixlore.dev>
In-Reply-To: <478853.rc2679558537@nixpkgs.nixlore.dev>
References: <478853@nixpkgs.nixlore.dev> <478853.rc2679558537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478853#discussion_r2679600114
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -87,6 +87,20 @@ let
> [...]
> +          name:
> +          if lib.hasAttr name builtGrammars then
> +            # in upstream, grammars and queries are in a single table,
> +            # so `requires` field points to either parsers or queries
> +            grammarToPlugin builtGrammars.${name}
> +          else
> +            queries.${name}
> +        ))

> grammarPlugins only has selected grammars, so if the user only wants the typescript grammar, grammarPlugins won't have anything else except typescript

That's true, but we can still access the original `grammarPlugins`, which contains everything, by renaming it to something like `selectedGrammarPlugins`.

> Why? The original issue was about dependency on a query (there is no ecma parser)

Because we don't want queries to be installed when installing parsers (outside `withPlugins`). The idea is that we can install `ecma` queries or whatever other queries, when installing other queries from `nvim-treesitter`. For example, the `typescript` parser wouldn't install `ecma`, but the `typescript` queries would.
