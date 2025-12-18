From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Thu, 18 Dec 2025 18:09:54 +0000
Message-ID: <472119.rc2632070689@nixpkgs.nixlore.dev>
In-Reply-To: <472119.patch.1ba246a93fa6@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev> <472119.patch.1ba246a93fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#discussion_r2632070689
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter-legacy/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter-legacy/overrides.nix
> @@ -0,0 +1,180 @@
> [...]
> +      withPlugins
> +      withAllGrammars
> +      ;
> +
> +    grammarPlugins = lib.mapAttrs (_: grammarToPlugin) generatedDerivations;
> +    parsers = lib.recurseIntoAttrs vimPlugins.nvim-treesitter.grammarPlugins;
> +
> +    tests = {

I don't see a benefit in copying tests over for the old plugin that is no longer maintained.
