From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim[-unwrapped]: 0.12.0 -> 0.12.1
Date: Mon, 06 Apr 2026 19:07:08 +0000
Message-ID: <507289.c4194402893@nixpkgs.nixlore.dev>
In-Reply-To: <507289@nixpkgs.nixlore.dev>
References: <507289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507289#issuecomment-4194402893
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit - Error details:
> 
> ```
>        > Attempting to require module: catppuccin.lib.detect_integrations
>        > Error in pre-vimrc command line:
>        > E5108: Lua: ...vim-unwrapped-0.12.1/share/nvim/runtime/lua/vim/pack.lua:262: No ``git`` executable
>        > stack traceback:
>        > 	[C]: in function 'error'
>        > 	...vim-unwrapped-0.12.1/share/nvim/runtime/lua/vim/pack.lua:262: in function 'git_ensure_exec'
>        > 	...vim-unwrapped-0.12.1/share/nvim/runtime/lua/vim/pack.lua:1471: in function 'get'
>        > 	...le-2026-04-02/lua/catppuccin/lib/detect_integrations.lua:14: in function 'detect_plugins'
>        > 	...le-2026-04-02/lua/catppuccin/lib/detect_integrations.lua:42: in main chunk
>        > 	[C]: in function 'require'
>        > 	[string ":lua"]:1: in main chunk
> ```
> 
> Note: This does not fail on `master`.
> 
> Opened a PR to fix the issue in catppuccin: [catppuccin/nvim#995](https://github.com/catppuccin/nvim/pull/995).
> 
> We may want to exlude the module from the require check hooks until my PR gets merged.

I think that's fair. Just add a skip with a TODO referencing the upstream PR
