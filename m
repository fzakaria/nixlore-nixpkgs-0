From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: find required deps for a parser
Date: Sun, 11 Jan 2026 14:30:06 +0000
Message-ID: <478853.rc2679620832@nixpkgs.nixlore.dev>
In-Reply-To: <478853.rc2679558537@nixpkgs.nixlore.dev>
References: <478853@nixpkgs.nixlore.dev> <478853.rc2679558537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478853#discussion_r2679620832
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

> Queries are not installed automatically if you don't use `withPlugins`, this PR touches only `withPlugins`. So using `nvim-treesitter-parsers.typescript` won't install typescript or ecma queries.

Yes, but this shouldn't be like that, we should add these as direct dependencies of each parser/query. Since our idea is to deprecate `withPlugins` and we also want to install required parsers/queries when installing `nvim-treesitter.parsers.<language>` or `nvim-treesitter.queries.<language>`, even when having `withPlugins` around.
