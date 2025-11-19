From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.markdoc-nvim: init at 2025-11-14
Date: Wed, 19 Nov 2025 14:39:29 +0000
Message-ID: <462682.rc2542304170@nixpkgs.nixlore.dev>
In-Reply-To: <462682.rc2542209319@nixpkgs.nixlore.dev>
References: <462682@nixpkgs.nixlore.dev> <462682.rc2542209319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462682#discussion_r2542304170
X-GitHub-Login: mrcjkb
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

I recommended this because there's another plugin in the overrides that does this.

The `master` branch of nvim-treesitter isn't capable of compiling the grammers when packaged with nix, because it tries to install them to the parent of the `plugin` directory, which is in the nix store.

nvim-treesitter version 1.0's sole purpose will be for installing grammars, but it shouldn't be a plugin dependency.
I would prefer defaulting to making the required grammars the dependency and provide an option to disable them for users who prefer to build the grammars themselves (which I think is a far less likely use case for nix users).
