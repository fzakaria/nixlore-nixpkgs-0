From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Wed, 17 Dec 2025 20:42:46 +0000
Message-ID: <470883.rc2628572709@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2628542083@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2628542083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2628572709
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -15,30 +14,53 @@ self: super:
> [...]
> +        meta.description = "Queries for ${language} from nvim-treesitter";
> +      }
> +      ''
> +        mkdir -p "$out/queries"
> +        if [ -d "${super.nvim-treesitter.src}/runtime/queries/${language}" ]; then
> +          ln -s "${super.nvim-treesitter.src}/runtime/queries/${language}" "$out/queries/${language}"
> +        else
> +          echo "Error: there is no queries for ${language}."

> we even have more queries than parsers, because some parsers are not generated for some reason

Yep, some queries are shared between multiple parsers, as dependencies of their respective queries.
