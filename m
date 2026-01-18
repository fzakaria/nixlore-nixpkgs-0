From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: add parser and query dependencies
Date: Sun, 18 Jan 2026 13:13:56 +0000
Message-ID: <480516.rc2702404216@nixpkgs.nixlore.dev>
In-Reply-To: <480516.patch.c9d3c1646321@nixpkgs.nixlore.dev>
References: <480516@nixpkgs.nixlore.dev> <480516.patch.c9d3c1646321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480516#discussion_r2702404216
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py b/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py
> @@ -58,12 +74,28 @@ def generate_grammar(lang, parser_info):
>      return generated
>  
>  
> -def generate_query(lang):
> +def generate_query(lang, parser_info=None, queries_set=None):

`queries_set` cannot be None, let's annotate this properly


```suggestion
def generate_query(lang: str, parser_info: dict | None, queries_set: set[str]):
```
