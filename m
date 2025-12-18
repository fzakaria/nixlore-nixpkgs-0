From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vimPlugins.completion-treesitter: drop archived plugin
Date: Thu, 18 Dec 2025 22:53:03 +0000
Message-ID: <472206.patch.e31ddd7a6038@nixpkgs.nixlore.dev>
In-Reply-To: <472206@nixpkgs.nixlore.dev>
References: <472206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472206/commits/e31ddd7a60383532ea4e02c6dde2c259591481b7
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/applications/editors/vim/plugins/aliases.nix      | 1 +
 pkgs/applications/editors/vim/plugins/overrides.nix    | 7 -------
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 1 -
 3 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/aliases.nix b/pkgs/applications/editors/vim/plugins/aliases.nix
index 0d4af7b1cd9f..a09bd527775d 100644
--- a/pkgs/applications/editors/vim/plugins/aliases.nix
+++ b/pkgs/applications/editors/vim/plugins/aliases.nix
@@ -56,6 +56,7 @@ mapAliases (
     command_T = command-t; # backwards compat, added 2014-10-18
     commentary = vim-commentary;
     committia = committia-vim;
+    completion-treesitter = throw "completion-treesitter has been archived since 2024-01"; # Added 2025-12-18
     concealedyank = concealedyank-vim;
     context-filetype = context_filetype-vim;
     Cosco = cosco-vim;
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 05a9c1a7c42c..fbb2f5cf08a7 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -826,13 +826,6 @@ assertNoAdditions {
     '';
   };
 
-  completion-treesitter = super.completion-treesitter.overrideAttrs {
-    dependencies = with self; [
-      completion-nvim
-      nvim-treesitter
-    ];
-  };
-
   conjure = super.conjure.overrideAttrs {
     dependencies = [ self.plenary-nvim ];
     nvimSkipModules = [
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index e7d806675e78..d3a65844b8a1 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -263,7 +263,6 @@ https://github.com/Zeioth/compiler.nvim/,HEAD,
 https://github.com/steelsojka/completion-buffers/,,
 https://github.com/nvim-lua/completion-nvim/,,
 https://github.com/aca/completion-tabnine/,,
-https://github.com/nvim-treesitter/completion-treesitter/,,
 https://github.com/chikatoike/concealedyank.vim/,,
 https://github.com/rhysd/conflict-marker.vim/,,
 https://github.com/stevearc/conform.nvim/,HEAD,
