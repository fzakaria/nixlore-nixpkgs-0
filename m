From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Thu, 18 Dec 2025 18:48:40 +0000
Message-ID: <472119.rc2632262830@nixpkgs.nixlore.dev>
In-Reply-To: <472119.rc2632066991@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev> <472119.rc2632066991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#discussion_r2632262830
X-GitHub-Login: khaneliman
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

The problem comes in polluting dependencies of different version of `nvim-treesitter`. Someone who uses `nvim-treesitter` and any of these plugins will have conflicting versions in their config. I'm not certain of the best way to solve this.
