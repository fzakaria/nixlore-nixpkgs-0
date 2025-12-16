From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Tue, 16 Dec 2025 11:31:39 +0000
Message-ID: <470883.rc2622905302@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2621956101@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2621956101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2622905302
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py b/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py
> @@ -13,7 +13,10 @@
>  log = logging.getLogger("vim-updater")
>  
>  NURR_JSON_URL = (
> -    "https://raw.githubusercontent.com/nvim-neorocks/nurr/main/tree-sitter-parsers.json"
> +    "https://raw.githubusercontent.com/lumen-oss/nurr/main/tree-sitter-parsers.json"

The NURR JSON is updated in CI every 12 hours. But it may be better to use [a Lua script to generate it](https://github.com/lumen-oss/nurr/blob/19fbb311412482525d0921fd66ec3682859ec673/scripts/echo-ts-json.lua#L3) from the nvim-treesitter plugins.lua in nixpkgs (in case the NURR workflow breaks).

It could be modified like this:

```lua
vim.opt.rtp:append("${pkgs.vimPlugins.nvim-treesitter}")

io.write(vim.json.encode(require('nvim-treesitter.parsers')))
```

and executed with `nvim -u NONE -U NONE -N -i NONE -l generate_plugins_json.lua | jq -S '{parsers: [to_entries[] | {lang: .key} + (.value | del(.maintainers))] | sort_by(.lang)}' > tree-sitter-parsers.json` to reproduce the NURR JSON file.
