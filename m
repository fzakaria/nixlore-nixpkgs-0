From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Mon, 15 Dec 2025 17:03:55 +0000
Message-ID: <470883.rc2620185750@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2618814912@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2618814912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2620185750
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -57,17 +57,34 @@ let
> [...]
> +            fi
> +          done
> +
> +          rmdir runtime/queries 2>/dev/null || true
> +          rmdir runtime 2>/dev/null || true
> +        fi
> +      '';
>      };

@iofq thanks for the input.

I wouldn't regard that as a blocker.
It's possible (and not unheard of) for non-Nix users to install parsers and queries manually, without using nvim-treesitter. Those wouldn't show up in nvim-treesitter's health check either.
Looking at the source of nvim-treesitter's health check, it appears to be intended to report issues with the installation of parsers and their dependencies _that are managed by nvim-treesitter_.
If that's not the intention, then it shouldn't be using `nvim-treesitter.config.get_installed()`; it should be searching the runtimepath instead.
`:checkhealth vim.treesitter` does this (just not for queries).
