From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.markdoc-nvim: init at 2025-11-14
Date: Wed, 19 Nov 2025 14:17:47 +0000
Message-ID: <462682.rc2542209319@nixpkgs.nixlore.dev>
In-Reply-To: <462682.patch.79929d05f585@nixpkgs.nixlore.dev>
References: <462682@nixpkgs.nixlore.dev> <462682.patch.79929d05f585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462682#discussion_r2542209319
X-GitHub-Login: GaetanLepage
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

I'm not sure we should auto-install the grammars.
I think that what is usually done is to simply add `nvim-treesitter` to `dependencies`.
Users may prefer to compile the grammars themselves.

Thoughts @teto @khaneliman?
