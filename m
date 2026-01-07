From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter-legacy: use parsers from main branch
Date: Wed, 07 Jan 2026 09:10:33 +0000
Message-ID: <477675.rc2667625671@nixpkgs.nixlore.dev>
In-Reply-To: <477675.patch.5401813d6a23@nixpkgs.nixlore.dev>
References: <477675@nixpkgs.nixlore.dev> <477675.patch.5401813d6a23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477675#discussion_r2667625671
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter-legacy/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter-legacy/overrides.nix
> @@ -1,67 +1,18 @@
> [...]
>    withPlugins =
>      f:
> +    let
> +      from-main = self.nvim-treesitter.withPlugins f;
> +    in
>      self.nvim-treesitter-legacy.overrideAttrs {
> -      passthru.dependencies = map grammarToPlugin (f (tree-sitter.builtGrammars // builtGrammars));
> +      passthru = { inherit (from-main) dependencies; };

That's the only way I can think of, to get grammars and queries, without duplicating code
