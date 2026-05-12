From: "ncaq" <ncaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs/wrapper.nix: expose extra package binaries via PATH
Date: Tue, 12 May 2026 03:25:10 +0000
Message-ID: <519232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519232
X-GitHub-Login: ncaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `emacs.pkgs.withPackages` wrapper aggregates external binaries supplied through `extraEmacsPackages` (LSP servers, formatters, etc.) under `emacs-packages-deps/bin`,
and prepends that directory to `exec-path` via the generated `site-start.el`.
However the `PATH` environment variable of the Emacs process is left untouched,
so tools that rebuild `process-environment` from `PATH` cannot see those binaries.

direnv's envrc-mode (purcell/envrc) reconstructs `process-environment` for buffers under direnv-managed directories starting from the inherited `PATH`.
Because `emacs-packages-deps/bin` is never placed on `PATH`, 
packages like

- `bash-language-server`
- `pyright`
- `vscode-langservers-extracted`

etc.
installed through `extraEmacsPackages` become invisible to `executable-find` inside those buffers, 
even though they work elsewhere.

For comparison,
when entering a direnv-managed directory from the shell (`direnv exec . bash` or `cd`-with-direnv),
the parent `PATH` entries from the user environment (`/etc/profiles/per-user/$USER/bin`, `~/.nix-profile/bin` etc.)
are preserved as the global baseline,
so globally installed CLI tools stay reachable.
Emacs should behave the same way:
the binaries bundled by `extraEmacsPackages` are effectively "globally installed for this Emacs",
so they should remain reachable inside any direnv-managed buffer,
just as shell-level globals remain reachable inside `direnv exec`.

Tracked at purcell/envrc#9 since 2020;
no nixpkgs-side fix has landed yet.

This change adds one idempotent `setenv` next to the existing `exec-path` update.
It uses `path-separator` for OS portability,
and a `member` / `split-string` guard so the prefix is not duplicated on repeated loads.
No new wrapper placeholders,
`wrapper.sh` is unchanged.

Risk: minimal.
`PATH` only gains a prefix already present on `exec-path`;
ordering matches existing semantics.
`site-start.el` runs once per Emacs startup,
so the value will not grow unbounded.

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Package tests at `passthru.tests` (see wrapper-test.nix)
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/519232
base-commit: b31c76f7b3deadaaa9692f16f660acf35df12675
