From: "rudenkornk" <rudenkornk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins.ipynb-nvim: init at 0-unstable-2026-01-31
Date: Thu, 02 Apr 2026 20:53:02 +0000
Message-ID: <506121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506121
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds two new packages:

- `vimPlugins.ipynb-nvim` — [ipynb.nvim](https://github.com/ajbucci/ipynb.nvim), a Neovim plugin for editing Jupyter Notebooks (`.ipynb`) natively, with cell execution, kernel management, LSP integration, and image rendering support. Added via `vim-plugin-names` + `generated.nix` (standard path for pure-Lua plugins with no custom build steps).
- `tree-sitter-grammars.tree-sitter-ipynb` — the bundled tree-sitter grammar for the `.ipynb` JSON format, living at `tree-sitter-ipynb/` inside the plugin repo. Uses the `location` parameter (same pattern as `apex`, `markdown`, `typescript`, and 26 other grammars).

Note: `vimPlugins.nvim-treesitter.passthru.grammarPlugins.ipynb` is **not** included here because `nvim-treesitter/generated.nix` is fully auto-generated from the [nurr](https://github.com/lumen-oss/nurr) registry and hand-written entries would be wiped on the next update. A separate PR to nurr is needed to add the `ipynb` grammar there.

## Tested

```
nix-build -A vimPlugins.ipynb-nvim
nix-build -A tree-sitter-grammars.tree-sitter-ipynb
```

Both build successfully. The `neovimRequireCheckHook` successfully loads all 30 Lua modules.

## Checklist

- [x] Package builds on `x86_64-linux`
- [x] All Lua modules load cleanly (neovimRequireCheckHook)
- [x] Plugin added via `vim-plugin-names` + updater script (standard path per vim.section.md)
- [x] Grammar entry alphabetically ordered in `grammar-sources.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/506121
base-commit: ff9a85ea3775ac88da0c52525222137ed71c05b1
