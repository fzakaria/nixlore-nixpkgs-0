From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Mon, 15 Dec 2025 18:18:38 +0000
Message-ID: <470883.rc2620396365@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2618814912@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2618814912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2620396365
X-GitHub-Login: khaneliman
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

> I support everything described, as long as there will be nvim-treesitter.withEverything (like withAllGrammars) for lazy people like me 

Very similar thoughts.

> Multiple nvim-treesitter.withPlugins declarations that have different sets of parsers
will result in multiple installations of different nvim-treesitter derivations.
I haven't observed this breaking anything, but it could lead to subtle issues.
For this reason, plugins that depend on tree-sitter parsers should add
nvim-treesitter-parsers.foo to their dependencies instead of nvim-treesitter.withPlugins (ps: [ps.foo]).
>Note: I https://github.com/NixOS/nixpkgs/pull/469912#discussion_r2611373188 @teto that nvim-treesitter.parsers.foo and nvim-treesitter.queries.foo feels nicer than nvim-treesitter-parsers.foo.

 We have recently talked about this in that recent PR https://github.com/NixOS/nixpkgs/pull/469912 and have had previous talks about it before that. I definitely agree the `withPlugins` and the separate derivation for parsers that come from `nvim-treesitter` are weird UX. I'd be for including as part of the derivation available as a passthru to make it easier to just grab / use what you need or default to just include everything.
