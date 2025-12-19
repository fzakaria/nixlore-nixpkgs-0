From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Fri, 19 Dec 2025 11:31:31 +0000
Message-ID: <472119.rc2634801493@nixpkgs.nixlore.dev>
In-Reply-To: <472119.rc2632551235@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev> <472119.rc2632551235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#discussion_r2634801493
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -3994,7 +3999,7 @@ assertNoAdditions {
>  
>    vim-illuminate = super.vim-illuminate.overrideAttrs {
>      # Optional treesitter integration
> -    checkInputs = [ self.nvim-treesitter ];
> +    checkInputs = [ self.nvim-treesitter-legacy ];

For this one, perhaps it's best just to remove the nvim-treesitter dependency?
The lsp and regex providers work without tree-sitter and the tree-sitter provider [fails silently](https://github.com/RRethy/vim-illuminate/blob/0d1e93684da00ab7c057410fecfc24f434698898/lua/illuminate/providers/treesitter.lua#L10) if requiring the nvim-treesitter module fails.

If the plugin gets updated to work with Neovim's built-in tree-sitter API, the tree-sitter provider will work again, without us having to do anything here.

I'd say the tree-sitter provider not working until the plugin gets updated is a good trade-off for not pulling in a dependency that could potentially break nvim-treesitter in subtle ways.
