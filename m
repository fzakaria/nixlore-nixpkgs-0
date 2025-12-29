From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Mon, 29 Dec 2025 10:49:21 +0000
Message-ID: <470883.rc2650703059@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2644956692@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2644956692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2650703059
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

I guess we can leave this as is for now, but if we encounter any problems, we have to revert these few lines
