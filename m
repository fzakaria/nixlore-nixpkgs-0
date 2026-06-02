From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.diffview-plus-nvim: init at 0.34
Date: Tue, 02 Jun 2026 16:45:28 +0000
Message-ID: <524851.rc3342906781@nixpkgs.nixlore.dev>
In-Reply-To: <524851.rc3341150152@nixpkgs.nixlore.dev>
References: <524851@nixpkgs.nixlore.dev> <524851.rc3341150152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524851#discussion_r3342906781
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1366,6 +1366,51 @@ assertNoAdditions {
>      };
>    });
>  
> +  diffview-plus-nvim = super.diffview-plus-nvim.overrideAttrs (old: {
> +    dependencies = [ self.plenary-nvim ];
> +
> +    nvimSkipModules = [
> +      # https://github.com/sindrets/diffview.nvim/issues/498

I'm not sure if deferring the `require` call is the right approach. That could be flaky.

It would be better to add the plugin to the `packpath` so that `plugin/` scripts get sourced.
In the above snippet, installing to a packpath directory and calling `packadd` before the `require` should make it work without `vim.schedule`.
