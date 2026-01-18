From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: add parser and query dependencies
Date: Sun, 18 Jan 2026 13:04:55 +0000
Message-ID: <480516.rc2702398508@nixpkgs.nixlore.dev>
In-Reply-To: <480516.patch.c9d3c1646321@nixpkgs.nixlore.dev>
References: <480516@nixpkgs.nixlore.dev> <480516.patch.c9d3c1646321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480516#discussion_r2702398508
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py b/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py
> @@ -58,12 +74,28 @@ def generate_grammar(lang, parser_info):
> [...]
> +        # Filter to only include langs that have queries
> +        query_requires = [req for req in requires if queries_set and req in queries_set]
> +        if query_requires:
> +            generated += """
> +      requires = [
>  """
> +            for req in query_requires:
> +                generated += f'        {req}\n'

Please run `ruff format` on this
