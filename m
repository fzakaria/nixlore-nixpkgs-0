From: "appaquet" <appaquet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimplugin-go.nvim
Date: Mon, 05 Jan 2026 15:13:18 +0000
Message-ID: <476883.c3710839280@nixpkgs.nixlore.dev>
In-Reply-To: <476883@nixpkgs.nixlore.dev>
References: <476883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476883#issuecomment-3710839280
X-GitHub-Login: appaquet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it may have been caused by https://github.com/NixOS/nixpkgs/pull/470883 which should be fixed by https://github.com/NixOS/nixpkgs/pull/472119 ??

To add a bit more info to the failure, both tests are failing with:

Error
```
vimplugin-go.nvim> E5108: Error executing lua ...n-go.nvim-0.10.4-unstable-2025-12-01/lua/go/ts/utils.lua:7: module 'guihua.ts_obsolete.ts_utils' not found:
vimplugin-go.nvim>      no field package.preload['guihua.ts_obsolete.ts_utils']
vimplugin-go.nvim>      no file './guihua/ts_obsolete/ts_utils.lua'
vimplugin-go.nvim>      no file '/nix/store/8p012cx5h66v6s3664fav3cgkn3mqnp5-luajit-2.1.1741730670/share/luajit-2.1/guihua/ts_obsolete/ts_utils.lua'
vimplugin-go.nvim>      no file '/usr/local/share/lua/5.1/guihua/ts_obsolete/ts_utils.lua'
vimplugin-go.nvim>      no file '/usr/local/share/lua/5.1/guihua/ts_obsolete/ts_utils/init.lua'
vimplugin-go.nvim>      no file '/nix/store/8p012cx5h66v6s3664fav3cgkn3mqnp5-luajit-2.1.1741730670/share/lua/5.1/guihua/ts_obsolete/ts_utils.lua'
vimplugin-go.nvim>      no file '/nix/store/8p012cx5h66v6s3664fav3cgkn3mqnp5-luajit-2.1.1741730670/share/lua/5.1/guihua/ts_obsolete/ts_utils/init.lua'
vimplugin-go.nvim>      no file '/nix/store/hgwg4d8acm15pqiqdxzddwy7iihb7vyc-luajit2.1-jsregexp-0.0.7-2/share/lua/5.1/guihua/ts_obsolete/ts_utils.lua'
vimplugin-go.nvim>      no file '/nix/store/8p012cx5h66v6s3664fav3cgkn3mqnp5-luajit-2.1.1741730670/share/lua/5.1/guihua/ts_obsolete/ts_utils.lua'
vimplugin-go.nvim>      no file './guihua/ts_obsolete/ts_utils.so'
vimplugin-go.nvim>      no file '/usr/local/lib/lua/5.1/guihua/ts_obsolete/ts_utils.so'
vimplugin-go.nvim>      no file '/nix/store/8p012cx5h66v6s3664fav3cgkn3mqnp5-luajit-2.1.1741730670/lib/lua/5.1/guihua/ts_obsolete/ts_utils.so'
vimplugin-go.nvim>      no file '/usr/local/lib/lua/5.1/loadall.so'
vimplugin-go.nvim>      no file '/nix/store/hgwg4d8acm15pqiqdxzddwy7iihb7vyc-luajit2.1-jsregexp-0.0.7-2/lib/lua/5.1/guihua/ts_obsolete/ts_utils.so'
vimplugin-go.nvim>      no file './guihua.so'
vimplugin-go.nvim>      no file '/usr/local/lib/lua/5.1/guihua.so'
vimplugin-go.nvim>      no file '/nix/store/8p012cx5h66v6s3664fav3cgkn3mqnp5-luajit-2.1.1741730670/lib/lua/5.1/guihua.so'
vimplugin-go.nvim>      no file '/usr/local/lib/lua/5.1/loadall.so'
vimplugin-go.nvim>      no file '/nix/store/hgwg4d8acm15pqiqdxzddwy7iihb7vyc-luajit2.1-jsregexp-0.0.7-2/lib/lua/5.1/guihua.so'
vimplugin-go.nvim> stack traceback:
vimplugin-go.nvim>      [C]: in function 'require'
vimplugin-go.nvim>      ...n-go.nvim-0.10.4-unstable-2025-12-01/lua/go/ts/utils.lua:7: in main chunk
vimplugin-go.nvim>      [C]: in function 'require'
vimplugin-go.nvim>      [string ":lua"]:1: in main chunk
```
Switching to treesitter main branch requires `guihua.lua` according to their docs: https://github.com/ray-x/go.nvim#vim-plug and searching nixpkgs doesn't yield anything, so probably just not included as a dependency.
