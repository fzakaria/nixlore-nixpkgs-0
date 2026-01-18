From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: add parser and query dependencies
Date: Sun, 18 Jan 2026 16:13:18 +0000
Message-ID: <480516.rc2702536441@nixpkgs.nixlore.dev>
In-Reply-To: <480516.rc2702407527@nixpkgs.nixlore.dev>
References: <480516@nixpkgs.nixlore.dev> <480516.rc2702407527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480516#discussion_r2702536441
X-GitHub-Login: HeitorAugustoLN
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

Done!
