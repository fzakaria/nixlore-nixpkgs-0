From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Fri, 19 Dec 2025 23:17:25 +0000
Message-ID: <472119.rc2636543977@nixpkgs.nixlore.dev>
In-Reply-To: <472119.patch.1ba246a93fa6@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev> <472119.patch.1ba246a93fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#discussion_r2636543977
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter-legacy/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter-legacy/overrides.nix

> I'm curious what parts you use that are not clear from their README. I created nix-community/nixvim#4084 in nixvim for migrating from master to main and it seemed pretty straight forward for the base functionality. Some things used to be handled by the plugin have been upstreamed to neovim and just require you to do outside of the plugin config table for starting the highlighting/indenting/etc. I did not have a very big treesitter config though so didn't need to mess with much.

For some reason, treesitter is extremely slow. Opening this file does not highlight the syntax, and vim is using 100% of 1 CPU core. Will try to ask for some help in their discord. My config is

```lua
  {
    'nvim-treesitter',
    lazy = false,
    after = function()
      vim.api.nvim_create_autocmd('FileType', {
        pattern = '*',
        callback = function()
          pcall(vim.treesitter.start)
        end,
      })
    end,
  }
```
