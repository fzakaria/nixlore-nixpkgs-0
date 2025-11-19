From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.markdoc-nvim: init at 2025-11-14
Date: Wed, 19 Nov 2025 16:49:09 +0000
Message-ID: <462682.rc2542825493@nixpkgs.nixlore.dev>
In-Reply-To: <462682.rc2542209319@nixpkgs.nixlore.dev>
References: <462682@nixpkgs.nixlore.dev> <462682.rc2542209319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462682#discussion_r2542825493
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1848,6 +1848,16 @@ assertNoAdditions {
> [...]
>  
> +  markdoc-nvim = super.markdoc-nvim.overrideAttrs {
> +    dependencies = with self; [
> +      (nvim-treesitter.withPlugins (p: [
> +        p.markdown
> +        p.markdown_inline
> +        p.html
> +      ]))

the goal certainly should be to install grammars along the plugin. Imo nixpkgs could provide some robustness that is certainly lacking in the neovim + treesitter area (running tests etc). This being said, I dont know how mutiple nvim-treesitter.withPlugins interact with eachother, and the state of neovim + treesitter from nixpkgs as I myself seldomly use treesitter so I am interested of what actual users of these plugins have to say.
