From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Wed, 24 Dec 2025 08:45:32 +0000
Message-ID: <470883.rc2645154966@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2644956692@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2644956692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2645154966
X-GitHub-Login: mrcjkb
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

> Currently, this will definitely lead to duplicate grammars 

Is this an actual problem?
Neovim will just pick up the first grammar it finds on the runtimepath.

I also think doing it in the wrapper is probably better, but I'm not sure if it should block this PR.
