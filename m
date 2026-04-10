From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim-unwrapped: `ln -sf` grammars instead of `ln -s`
Date: Fri, 10 Apr 2026 19:17:06 +0000
Message-ID: <508719.patch.7e69395a0346@nixpkgs.nixlore.dev>
In-Reply-To: <508719@nixpkgs.nixlore.dev>
References: <508719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508719/commits/7e69395a034646216aecf6aba135ea34a80e9cb0
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building neovim from
https://github.com/nix-community/neovim-nightly-overlay/ I get these
nagging warnings:

```
➜ cmakeConfigurePhase && buildPhase
ln: failed to create symbolic link '/home/teto/neovim/neovim/outputs/out/lib/nvim/parser/c.so': Le fichier existe
ln: failed to create symbolic link '/home/teto/neovim/neovim/outputs/out/lib/nvim/parser/lua.so': Le fichier existe
ln: failed to create symbolic link '/home/teto/neovim/neovim/outputs/out/lib/nvim/parser/markdown.so': Le fichier existe
ln: failed to create symbolic link '/home/teto/neovim/neovim/outputs/out/lib/nvim/parser/markdown_inline.so': Le fichier existe
ln: failed to create symbolic link '/home/teto/neovim/neovim/outputs/out/lib/nvim/parser/query.so': Le fichier existe
ln: failed to create symbolic link '/home/teto/neovim/neovim/outputs/out/lib/nvim/parser/vim.so': Le fichier existe
ln: failed to create symbolic link '/home/teto/neovim/neovim/outputs/out/lib/nvim/parser/vimdoc.so': Le fichier existe
```

This doesn't change anything in sandbox, just makes development shells
quieter
---
 pkgs/by-name/ne/neovim-unwrapped/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index 7f9bea9b6481..3a7a163eb1ca 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -238,7 +238,7 @@ stdenv.mkDerivation (
     ''
     + lib.concatStrings (
       lib.mapAttrsToList (language: grammar: ''
-        ln -s \
+        ln -sf \
           ${grammar}/parser \
           $out/lib/nvim/parser/${language}.so
       '') finalAttrs.treesitter-parsers
