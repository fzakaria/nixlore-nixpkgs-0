From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Wed, 24 Dec 2025 12:29:31 +0000
Message-ID: <470883.rc2645600262@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2644956692@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2644956692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2645600262
X-GitHub-Login: HeitorAugustoLN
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

> I also think doing it in the wrapper is probably better, but I'm not sure if it should block this PR.

I plan to make it for the wrapper, just added in it in the `withPlugins` as a stand-in. As we have people that don't use the nixpkgs neovim wrapper, and we didn't deprecate `withPlugins` yet
