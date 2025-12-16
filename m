From: "iofq" <iofq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Tue, 16 Dec 2025 06:25:21 +0000
Message-ID: <470883.rc2621956101@nixpkgs.nixlore.dev>
In-Reply-To: <470883.patch.71f1b82b973b@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.patch.71f1b82b973b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2621956101
X-GitHub-Login: iofq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py b/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py
> @@ -13,7 +13,10 @@
>  log = logging.getLogger("vim-updater")
>  
>  NURR_JSON_URL = (
> -    "https://raw.githubusercontent.com/nvim-neorocks/nurr/main/tree-sitter-parsers.json"
> +    "https://raw.githubusercontent.com/lumen-oss/nurr/main/tree-sitter-parsers.json"

Does it pose any concern that this could be slightly out of sync with the parsers specified in the `nvim-treesitter` repo? As per their README, "This plugin is only guaranteed to work with specific versions of language parsers (as specified in the parser.lua table)"

Appears there is some CI in place to keep the NURR json up to date with nvim-treesitter parsers.lua (maybe @mrcjkb can speak to this), but from my angle it seems it'd be safest to have a [versioned URL](https://raw.githubusercontent.com/lumen-oss/nurr/00725adfd544a1c3fd3b25a5b85a1a03ec6f1fb3/tree-sitter-parsers.json) here such that the rev from NURR's `nvim-treesitter.lock` matches the nvim-treesitter rev we're building.
