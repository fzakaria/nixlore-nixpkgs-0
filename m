From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.nvim-treesitter.withAllGrammars: "module nvim-treesitter.configs not found"
Date: Mon, 05 Jan 2026 15:52:25 +0000
Message-ID: <477072.c3710999783@nixpkgs.nixlore.dev>
In-Reply-To: <477072@nixpkgs.nixlore.dev>
References: <477072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477072#issuecomment-3710999783
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can find the following in the [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) README for migrating:
```lua
-- Highlighting
vim.api.nvim_create_autocmd('FileType', {
  pattern = { '<filetypes>' },
  callback = function() vim.treesitter.start() end,
})

-- Indent
vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"

-- Folding
vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
vim.wo[0][0].foldmethod = 'expr'
```
Some discussion in upstream that might be of your interest:

https://github.com/nvim-treesitter/nvim-treesitter/discussions/7901
https://github.com/nvim-treesitter/nvim-treesitter/discussions/7927

> [!NOTE]
> Incremental selection is not available after the update.

> [!NOTE]
> You do not have to call setup for nvim-treesitter after the update
