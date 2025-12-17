From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Wed, 17 Dec 2025 20:31:28 +0000
Message-ID: <470883.rc2628542083@nixpkgs.nixlore.dev>
In-Reply-To: <470883.patch.71f1b82b973b@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.patch.71f1b82b973b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2628542083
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

quibble: 

```suggestion
          echo "Error: there are no queries for ${language}."
```

issue: I'm still not sure if we want to fail if a parser exists without queries. There may be a use case for that and nvim-treesitter [seems to check if the queries exist before trying to copy them](https://github.com/nvim-treesitter/nvim-treesitter/blob/4fc09bee78e91bf4ba471cdab4bf9dfa37fde51c/lua/nvim-treesitter/install.lua#L422). So in principle, it's possible for nvim-treesitter to ship parsers without queries.
