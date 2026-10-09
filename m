From: "opdavies" <opdavies@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vimPlugins.denote-nvim: init at 0.2-unstable-2026-10-07
Date: Fri, 09 Oct 2026 21:00:21 +0000
Message-ID: <572242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572242
X-GitHub-Login: opdavies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds [denote.nvim](https://github.com/cvigilv/denote.nvim), simple notes for Neovim following the Emacs Denote package's file-naming scheme.

Pinned to 3476238c (HEAD of `main`) rather than the `0.2` tag: the tag predates the merged logger fix ([#47](https://github.com/cvigilv/denote.nvim/pull/47), create the cache directory before writing), and without it the `neovim-require-check-hook` fails for every `denote.*` module. The repository has `denote` and `telescope` Lua trees; the telescope extension is optional at runtime and loads only when configured.

## Things done

- Built on platform(s): x86_64-linux
- Locally tested: `nix build .#vimPlugins.denote-nvim` passes the require checks; note creation via the prompts flow verified in a headless Neovim session with the telescope integration disabled
- Adds a plugin to the vimPlugins set

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572242
base-commit: 4a4f4341c4b954f7f6d23787e1171474a971a74a
