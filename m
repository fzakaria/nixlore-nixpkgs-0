From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Mon, 29 Dec 2025 22:10:11 +0000
Message-ID: <470883.rc2651855730@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2644986136@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2644986136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2651855730
X-GitHub-Login: mrcjkb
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

- hurl.nvim doesn't use queries. It uses the `vim.treesitter` Lua API [to traverse the AST](https://github.com/jellydn/hurl.nvim/blob/0e5430d5130fe95fc1b8b015491b50274aa2e796/lua/hurl/http_utils.lua#L75).
  Its health check does include a warning that a parser is needed for highlighting, but it doesn't require highlighting to function (same as kulala.nvim).
- markdoc.nvim, neotest-gtest and nvim-test hard-code their queries in the Lua source code [[example](https://github.com/klen/nvim-test/blob/e06f3d029ee161f3ead6193cf27354d1eb8723c3/lua/nvim-test/runners/hspec.lua#L8)].

They all either provide queries as .scm files or hard-coded, or they traverse the AST without queries.

> I think you said a parser without queries doesn't really make sense?

I just said that having them installed doesn't impact startup time in a meaningful way. It does add to the runtimepath though.
Being able to install a parser without queries is important. Some users may want to maintain their own queries. It's also nice to have an easy way to not have queries installed as plugins while editing them (which is what I did while bisecting the nix injection performance issues).
