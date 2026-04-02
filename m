From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.ipynb-nvim: init at 0-unstable-2026-01-31
Date: Thu, 02 Apr 2026 20:56:23 +0000
Message-ID: <506121.r4053174148@nixpkgs.nixlore.dev>
In-Reply-To: <506121@nixpkgs.nixlore.dev>
References: <506121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506121#pullrequestreview-4053174148
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR adds Nixpkgs packaging for the Neovim plugin **ipynb.nvim** and wires its bundled **tree-sitter-ipynb** grammar into both the tree-sitter grammar set and `nvim-treesitter`’s generated grammar plugins, using the existing `location` pattern for grammars living in subdirectories.

**Changes:**
- Added `tree-sitter-ipynb` grammar source entry (with `location = "tree-sitter-ipynb"`) to tree-sitter `grammar-sources.nix`.
- Added `ipynb` grammar plugin entry to `nvim-treesitter`’s `generated.nix`.
- Introduced a new non-generated Vim plugin package `vimPlugins.ipynb-nvim` for `ipynb.nvim`.

### Reviewed changes

Copilot reviewed 3 out of 3 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| `pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix` | Registers the `ipynb` grammar source pointing at the plugin repo subdir via `location`. |
| `pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix` | Adds the `ipynb` grammar to `nvim-treesitter` grammar plugins with matching `rev/hash` and `location`. |
| `pkgs/applications/editors/vim/plugins/non-generated/ipynb-nvim/default.nix` | Defines the `ipynb.nvim` Neovim plugin derivation with update script and metadata. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
