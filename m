From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Wed, 24 Dec 2025 06:54:53 +0000
Message-ID: <470883.rc2644956692@nixpkgs.nixlore.dev>
In-Reply-To: <470883.patch.71f1b82b973b@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.patch.71f1b82b973b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2644956692
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -47,38 +70,54 @@ let
> [...]
> +    in
>      self.nvim-treesitter.overrideAttrs {
> -      passthru.dependencies = map grammarToPlugin (f (tree-sitter.builtGrammars // builtGrammars));
> +      passthru.dependencies = [
> +        (symlinkJoin {
> +          name = "nvim-treesitter-grammars";
> +          paths = grammarPlugins ++ queryPlugins;
> +        })

This symlinks all grammars into one derivation; even if now nvim-treesitter supports this, it must be done in the wrapper, and not `withPlugins`. Currently, this will definitely lead to duplicate grammars when a plugin depends on `nvim-treesitter-parsers` and user uses `nvim-treesitter.withAllGrammars`.

I understand that you made this change to resolve my issue with degraded performance. However, if we merge a parser and its queries into a single derivation, we won't need to use `symlinkJoin`, as it will mirror the behavior before this PR. And symlinking all grammars in the wrapper is definitely outside of scope for this PR.
