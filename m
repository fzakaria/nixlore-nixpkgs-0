From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] vimPlugins: adjust nvim-treesitter dependencies
Date: Thu, 18 Dec 2025 23:36:23 +0000
Message-ID: <472194.rc2633022670@nixpkgs.nixlore.dev>
In-Reply-To: <472194.patch.e1e209204157@nixpkgs.nixlore.dev>
References: <472194@nixpkgs.nixlore.dev> <472194.patch.e1e209204157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472194#discussion_r2633022670
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1512,9 +1507,13 @@ assertNoAdditions {
>    };
>  
>    indent-tools-nvim = super.indent-tools-nvim.overrideAttrs {
> +    checkInputs = [
> +      # nvim-treesitter-textobjects dep
> +      self.nvim-treesitter
> +    ];

question: why is this needed here? I can't see any tests in indent-tools.nvim (unless I'm looking at the wrong plugin).
