From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: remove redundant patches and replaceVars
Date: Thu, 16 Apr 2026 11:51:02 +0000
Message-ID: <510565.r4120622945@nixpkgs.nixlore.dev>
In-Reply-To: <510565@nixpkgs.nixlore.dev>
References: <510565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510565#pullrequestreview-4120622945
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR shifts several Vim/Neovim plugin overrides away from hardcoded executable-path patching toward using `runtimeDeps`, while also updating many plugin source pins in `generated.nix`.

**Changes:**
- Replace multiple plugin path-substitution patches with `runtimeDeps` entries in `overrides.nix` (e.g., `aider-nvim`, `aw-watcher-vim`, `gx-nvim`, `markdown-preview-nvim`, `openscad-nvim`, `ranger-nvim`).
- Adjust remaining patches for `peek-nvim` and `Preview-nvim` to match the new runtime-dependency approach.
- Bulk update numerous Vim plugin versions/revisions/hashes in `generated.nix`.

### Reviewed changes

Copilot reviewed 10 out of 10 changed files in this pull request and generated no comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| `pkgs/applications/editors/vim/plugins/overrides.nix` | Removes several `replaceVars`/substitution-based patches and adds `runtimeDeps` so wrappers can provide required executables on `PATH`; adds a dependency override for `blink-cmp-latex`. |
| `pkgs/applications/editors/vim/plugins/patches/peek-nvim/cmd.patch` | Changes `peek-nvim` launch command from `deno task` to `deno run` with explicit permissions/flags. |
| `pkgs/applications/editors/vim/plugins/patches/preview-nvim/hardcode-mdt-binary-path.patch` | Stops `Preview-nvim` from attempting to self-install `mdt` at runtime. |
| `pkgs/applications/editors/vim/plugins/generated.nix` | Large batch of plugin version/rev/hash updates (including repo ownership/homepage change for `blamer.nvim`). |
| (deleted) `pkgs/applications/editors/vim/plugins/patches/{ranger.nvim,openscad.nvim,markdown-preview-nvim,gx-nvim,aw-watcher-vim,aider-nvim}/*` | Removes now-unneeded patches that previously hardcoded binary paths. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
