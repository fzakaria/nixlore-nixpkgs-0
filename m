From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Thu, 01 Jan 2026 09:15:23 +0000
Message-ID: <470883.rc2656202569@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2628010760@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2628010760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2656202569
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix

> > What about old plugins that we have in nixpkgs and can depend on the old nvim-treesitter API?
> 
> We should remove `nvim-treesitter-refactor` while migrating to main. It will not build with the new main branch because of API difference. I haven't checked the others.

@khaneliman I'm seeing build errors that might be related to this?
```
error: builder for '/nix/store/fn3qbp7cay48kkk48pdsfsahjpd1y4zr-vimplugin-nvim-treesitter-refactor-0-unstable-2025-11-28.drv' failed with exit code 1;
       last 25 log lines:
       >        no file '/nix/store/nvhwz6nzypbjdn59123pqbxq82dh8zgq-luajit-2.1.1741730670/lib/lua/5.1/nvim-treesitter/query.so'
       >        no file '/usr/local/lib/lua/5.1/loadall.so'
       >        no file './nvim-treesitter.so'
       >        no file '/usr/local/lib/lua/5.1/nvim-treesitter.so'
       >        no file '/nix/store/nvhwz6nzypbjdn59123pqbxq82dh8zgq-luajit-2.1.1741730670/lib/lua/5.1/nvim-treesitter.so'
       >        no file '/usr/local/lib/lua/5.1/loadall.so'
       > stack traceback:
       >        [C]: in function 'require'
       >        ...r-0-unstable-2025-11-28/lua/nvim-treesitter-refactor.lua:4: in function 'init'
       >        [string ":lua"]:1: in main chunk
       > Entering Ex mode.  Type "visual" to go to Normal mode.
       > :Failed to require module: nvim-treesitter-refactor
       >
       > ======================================================
       > No successful require checks.
       >
       > Require check failed for the following modules:
       >   - nvim-treesitter-refactor.highlight_definitions
       >   - nvim-treesitter-refactor.highlight_current_scope
       >   - nvim-treesitter-refactor.smart_rename
       >   - nvim-treesitter-refactor.navigation
       >   - nvim-treesitter-refactor
       >
       > Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
       > ======================================================
```
