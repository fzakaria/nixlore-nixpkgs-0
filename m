From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: add parser and query dependencies
Date: Sun, 18 Jan 2026 15:16:24 +0000
Message-ID: <480516.rc2702496518@nixpkgs.nixlore.dev>
In-Reply-To: <480516.rc2702404969@nixpkgs.nixlore.dev>
References: <480516@nixpkgs.nixlore.dev> <480516.rc2702404969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480516#discussion_r2702496518
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py b/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py
> @@ -136,22 +171,26 @@ def update_grammars():
> [...]
> -  parsers = {
> +  parsers = rec {
>  """
>  
>      # Process parsers in parallel for better performance
>      with ThreadPoolExecutor(max_workers=5) as executor:
> -        for generated in executor.map(process_parser_info, parsers_info):
> +        for generated in executor.map(lambda p: process_parser_info(p, parsers_map), parsers_info):

Well, yes, I accidentally switched places for those two arguments

```suggestion
        for generated in executor.map(process_parser_info, parsers_map, parsers_info):
```
