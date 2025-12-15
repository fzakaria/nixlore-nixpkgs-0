From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Mon, 15 Dec 2025 10:56:28 +0000
Message-ID: <470883.rc2618934251@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2618814912@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2618814912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2618934251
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

> but the upstream queries generally doesn't work on neovim, at least the nix one, so we need the nvim-treesitter queries.

What I meant in my proposed solution is that we should use the queries provided by nvim-treesitter as the source for the `nvim-treesitter-queries` derivations, not those provided by the parsers.
