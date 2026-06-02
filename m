From: "msuadOf" <msuadOf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscode: append commandLineArgs after user args
Date: Tue, 02 Jun 2026 05:26:11 +0000
Message-ID: <526983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526983
X-GitHub-Login: msuadOf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This changes the VS Code wrapper to append user-configured commandLineArgs after arguments passed at invocation time.

make-wrapper's --add-flags prepends arguments before "", so commandLineArgs currently appear before paths such as `code .`. With Electron/VS Code flags in commandLineArgs, this can cause VS Code to open an empty window instead of the requested folder.

Using --append-flags preserves user-provided paths first while still passing commandLineArgs to VS Code.

Tested:
- nix fmt pkgs/applications/editors/vscode/generic.nix
- NIXPKGS_ALLOW_UNFREE=1 nix build .#vscode --impure --no-link --print-out-paths
- NIXPKGS_ALLOW_UNFREE=1 nix build --impure --no-link --print-out-paths --expr '(import ./. { config.allowUnfree = true; }).vscode.override { commandLineArgs = [ "--enable-zero-copy" ]; }'

---
GitHub: https://github.com/NixOS/nixpkgs/pull/526983
base-commit: 6404a3197b80aa127c6c8cd5ce376f5ab2df196a
