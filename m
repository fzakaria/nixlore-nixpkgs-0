From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: add parser and query dependencies
Date: Sun, 18 Jan 2026 13:19:06 +0000
Message-ID: <480516.rc2702407527@nixpkgs.nixlore.dev>
In-Reply-To: <480516.patch.c9d3c1646321@nixpkgs.nixlore.dev>
References: <480516@nixpkgs.nixlore.dev> <480516.patch.c9d3c1646321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480516#discussion_r2702407527
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -86,11 +92,22 @@ let
>      let
>        selectedGrammars = f (tree-sitter.builtGrammars // builtGrammars);
>  
> -      grammarPlugins = map grammarToPlugin selectedGrammars;
> +      collectDeps =
> +        plugin:
> +        let
> +          deps = plugin.dependencies or [ ];

I still do not like the fact that this is needed. After https://github.com/NixOS/nixpkgs/pull/479049, the changes here can be limited to only adding support for dependencies in `buildQueries` (2 lines change, excluding tabulation). But I won't block this PR because of that, seeing that my PR doesn't get attention
