From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter.tests: fix
Date: Wed, 05 Nov 2025 14:51:39 +0000
Message-ID: <458803.rc2494891197@nixpkgs.nixlore.dev>
In-Reply-To: <458803.patch.afa668c7550a@nixpkgs.nixlore.dev>
References: <458803@nixpkgs.nixlore.dev> <458803.patch.afa668c7550a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458803#discussion_r2494891197
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -113,46 +113,52 @@ in
> [...]
> +          touch "$out"
> +
>            function check_grammar {
> -            EXPECTED_FILES="$2/parser/$1.so `ls $2/queries/$1/*.scm`"
> +            local grammar_name="$1"
> +            local grammar_path="$2"
> +
> +            local grammar_queries=`find -L "$grammar_path/queries/$grammar_name" -name '*.scm'`

Using `` ` `` for command substitution is a code-smell. It's better to use `$()`.
```suggestion
            local grammar_queries=$(find -L "$grammar_path/queries/$grammar_name" -name '*.scm')
```
