From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Wed, 17 Dec 2025 18:40:30 +0000
Message-ID: <470883.rc2628207649@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2628003137@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2628003137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2628207649
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -100,53 +125,50 @@ in
> [...]
> -                exit 1
> -              fi
> -            done
> +            # Check content
> +            if [ -z "$(find -L "$path/queries/$lang" -name '*.scm')" ]; then
> +               echo "Error: No .scm files found in $path/queries/$lang"
> +               exit 1
> +            fi

That is sort of the idea of the check, in case a query gets created without any content, the check will fail. The only way a query could be generated without is in case the nvim-treesitter source gets updated but the available queries doesn't, for example an language/filetype gets removed
