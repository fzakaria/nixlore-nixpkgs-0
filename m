From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Wed, 24 Dec 2025 07:12:56 +0000
Message-ID: <470883.rc2644986136@nixpkgs.nixlore.dev>
In-Reply-To: <470883.patch.71f1b82b973b@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.patch.71f1b82b973b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2644986136
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -47,38 +70,54 @@ let
> [...]
> +      selectedGrammars = f (tree-sitter.builtGrammars // builtGrammars);
> +
> +      grammarPlugins = map grammarToPlugin selectedGrammars;
> +
> +      queryPlugins = lib.pipe selectedGrammars [
> +        (map (g: g.passthru.associatedQuery or null))
> +        (builtins.filter (q: q != null))
> +      ];

`withPlugins` is not the only way to install parsers. Which means, installing parsers using `nvim-treesitter-parsers` does not install queries, and it breaks.

Why should we even separate those in different derivations, just so we end up symlinking them? I know they are separate entities, but they are too tightly coupled together.
