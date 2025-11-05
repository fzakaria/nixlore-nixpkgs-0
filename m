From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter.tests: fix
Date: Wed, 05 Nov 2025 14:52:14 +0000
Message-ID: <458803.rc2494894466@nixpkgs.nixlore.dev>
In-Reply-To: <458803.patch.afa668c7550a@nixpkgs.nixlore.dev>
References: <458803@nixpkgs.nixlore.dev> <458803.patch.afa668c7550a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458803#discussion_r2494894466
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -113,46 +113,52 @@ in
> [...]
> +            echo "$EXPECTED_FILES"
>  
>              # the derivation has only symlinks, and `find` doesn't count them as files
> -            # so we cannot use `-type f`
> -            for file in `find $2 -not -type d`; do
> -              echo checking $file
> +            # so we cannot use `-type f`, thus we use `-not -type d`
> +            for file in `find -L $2 -not -type d`; do

Same 
```suggestion
            for file in $(find -L "$2" -not -type d); do
```
