From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] vimPlugins: adjust nvim-treesitter dependencies
Date: Thu, 18 Dec 2025 23:53:16 +0000
Message-ID: <472194.rc2633052478@nixpkgs.nixlore.dev>
In-Reply-To: <472194.rc2633022670@nixpkgs.nixlore.dev>
References: <472194@nixpkgs.nixlore.dev> <472194.rc2633022670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472194#discussion_r2633052478
X-GitHub-Login: khaneliman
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

Outstanding bug with our dependencies not propagating their dependencies in the check phase.
