From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.kulala-nvim: fix
Date: Sat, 27 Dec 2025 06:00:26 +0000
Message-ID: <474451.rc2648903597@nixpkgs.nixlore.dev>
In-Reply-To: <474451.rc2648737779@nixpkgs.nixlore.dev>
References: <474451@nixpkgs.nixlore.dev> <474451.rc2648737779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474451#discussion_r2648903597
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1558,21 +1559,37 @@ assertNoAdditions {
> [...]
> +          location = "lua/tree-sitter";
> +          generate = false;
> +        }
> +      );
> +    in
> +    {
> +      dependencies = with self; [
> +        nvim-treesitter

Yep, I saw those. 
The calls to `setup_treesitter_main` and `setup_treesitter_master` are skipped if the `require("nvim-treesitter.parsrts")` call fails:

https://github.com/mistweaverco/kulala.nvim/blob/cd3eaa83b8d60533837202dede73238334d71832/lua/kulala/config/init.lua#L128

And the third one is in a `pcall`.

After a closer look, the only problem is that the plugin only adds its queries to the runtimepath [within those two functions](https://github.com/mistweaverco/kulala.nvim/blob/cd3eaa83b8d60533837202dede73238334d71832/lua/kulala/config/init.lua#L72):

```lua
local parser_path = Fs.get_plugin_path { "..", "tree-sitter" }
vim.opt.rtp:append(parser_path) -- make kulala_http queries available
```

If that were done outside of the nvim-treesitter setup, then the plugin would be usable without nvim-treesitter.
