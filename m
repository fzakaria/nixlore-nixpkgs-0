From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Tue, 16 Dec 2025 17:02:12 +0000
Message-ID: <470883.rc2624064253@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2618814912@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2618814912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2624064253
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

https://github.com/user-attachments/assets/27cad69f-2fc0-44da-b109-621f481d1655

Seems to look alright for those passthru.

https://github.com/user-attachments/assets/a43e3e88-61ab-491a-87ca-21263a98e2f2

> I support everything described, as long as there will be nvim-treesitter.withEverything (like withAllGrammars) for lazy people like me

Do we want to add a derivation that bundles everything ? Default stays same, but we offer one that includes everything we package.

Eventually you'd have these variations.

- nvim-treesitter (no queries/parsers)
- nvim-treesitter.withAllGrammars
- nvim-treesitter.withAllQueries
- nvim-treesitter.withEverything

Otherwise, they could be simple overrides through arguments?

- nvim-treesitter.override{withAllGrammars = true;}
- nvim-treesitter.override{withAllQueries = true;}
- nvim-treesitter.override{withAllGrammars = true; withAllQueries = true; }

Migrate from `grammar` to `parser` terminology to match the filesystem?

- nvim-treesitter.override{withAllParsers = true;}
