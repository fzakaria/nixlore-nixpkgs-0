From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Wed, 17 Dec 2025 17:47:15 +0000
Message-ID: <470883.rc2628003137@nixpkgs.nixlore.dev>
In-Reply-To: <470883.patch.71f1b82b973b@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.patch.71f1b82b973b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2628003137
X-GitHub-Login: mrcjkb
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

question: Is this check necessary? `buildQueries` can create a queries derivation without any `.scm` files:

```bash
if [ -d "${super.nvim-treesitter.src}/runtime/queries/${language}" ]; then
  ln -s "${super.nvim-treesitter.src}/runtime/queries/${language}" "$out/queries/${language}"
else
  mkdir -p "$out/queries/${language}"
fi
```
