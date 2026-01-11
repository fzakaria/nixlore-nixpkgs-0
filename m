From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: find required deps for a parser
Date: Sun, 11 Jan 2026 14:22:50 +0000
Message-ID: <478853.rc2679608006@nixpkgs.nixlore.dev>
In-Reply-To: <478853.rc2679558537@nixpkgs.nixlore.dev>
References: <478853@nixpkgs.nixlore.dev> <478853.rc2679558537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478853#discussion_r2679608006
X-GitHub-Login: PerchunPak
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

> Because we don't want queries to be installed when installing parsers (outside withPlugins).

Queries are not installed automatically if you don't use `withPlugins`, this PR touches only `withPlugins`. So using `nvim-treesitter-parsers.typescript` won't install typescript or ecma queries
