From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Thu, 18 Dec 2025 19:11:54 +0000
Message-ID: <472119.rc2632333090@nixpkgs.nixlore.dev>
In-Reply-To: <472119.rc2632066991@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev> <472119.rc2632066991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#discussion_r2632333090
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -778,7 +778,7 @@ assertNoAdditions {
>      };
>  
>    codewindow-nvim = super.codewindow-nvim.overrideAttrs {
> -    dependencies = [ self.nvim-treesitter ];
> +    dependencies = [ self.nvim-treesitter-legacy ];

> Someone who uses nvim-treesitter and any of these plugins will have conflicting versions in their config. I'm not certain of the best way to solve this.

Lua will `require` whatever module it finds first on the `package.path`.
Since nvim-treesitter and nvim-treesitter-legacy both have conflicting modules (`nvim-treesitter.{health, indent, install, parsers}`), having `nvim-treesitter-legacy` installed can break `nvim-treesitter` and vice-versa.
The only way to solve this would be to patch nvim-treesitter-legacy and all plugins that depend on it and rename all Lua occurrences of `nvim-treesitter` to `nvim-treesitter-legacy` + patch nvim-treesitter-legacy to disable the `plugin/` and `ftplugin/` scripts and make the `setup` function a no-op.

IMO, this would be way too brittle and a pita to maintain.
So I vote for investigating whether the affected plugins really do depend on nvim-treesitter. If they do (i.e. they `require` an nvim-treesitter module), we should remove them.
The nvim-treesitter have been communicating the upcoming breaking changes for over 2 years now. Plugin authors have had plenty of time to migrate.
