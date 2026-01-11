From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: find required deps for a parser
Date: Sun, 11 Jan 2026 13:56:35 +0000
Message-ID: <478853.rc2679564651@nixpkgs.nixlore.dev>
In-Reply-To: <478853.rc2679558537@nixpkgs.nixlore.dev>
References: <478853@nixpkgs.nixlore.dev> <478853.rc2679558537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478853#discussion_r2679564651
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

> Ideally, we should only add parsers to `passthru.requires`

Why? The original issue was about dependency on a query (there is no ecma parser)

> Also, instead of running `grammarToPlugin` again, we can just use `grammarPlugins`, which is defined above.

`grammarPlugins` only has selected grammars, so if the user only wants the typescript grammar, `grammarPlugins` won't have anything else except typescript
