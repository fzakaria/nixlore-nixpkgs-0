From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.co-{go,tsserver}: drop packages
Date: Fri, 13 Feb 2026 01:53:41 +0000
Message-ID: <489984.patch.1bc093da5c14@nixpkgs.nixlore.dev>
In-Reply-To: <489984@nixpkgs.nixlore.dev>
References: <489984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489984/commits/1bc093da5c1426087c28dd334a8633b739070c61
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nodePackages` set being removed. These plugins haven't been maintained
and aren't a quick easy port. Just dropping.

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../editors/vim/plugins/aliases.nix           |  2 ++
 .../editors/vim/plugins/default.nix           |  5 -----
 .../vim/plugins/nodePackagePlugins.nix        | 22 -------------------
 3 files changed, 2 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix

diff --git a/pkgs/applications/editors/vim/plugins/aliases.nix b/pkgs/applications/editors/vim/plugins/aliases.nix
index ce5208afcd85..ad298d02ba89 100644
--- a/pkgs/applications/editors/vim/plugins/aliases.nix
+++ b/pkgs/applications/editors/vim/plugins/aliases.nix
@@ -41,8 +41,10 @@ mapAliases (
   {
     # keep-sorted start case=no
     blueballs-neovim = throw "`blueballs-neovim` has been removed"; # added 2025-06-17
+    coc-go = throw "`vimPlugins.coc-go` was removed, as it was unmaintained"; # added 2026-02-12
     coc-rls = throw "coc-rls has been removed, as rls has been archived since 2022. You should use coc-rust-analyzer instead, as rust-analyzer is maintained."; # added 2025-10-01
     coc-sumneko-lua = throw "'vimPlugins.coc-sumneko-lua' was removed, as it is unmaintained and broken. You should switch to lua_ls"; # added 2026-02-04
+    coc-tsserver = throw "`vimPlugins.coc-tsserver` was removed, as it was unmaintained"; # added 2026-02-12
     coc-vetur = throw "coc-vetur was removed, as vetur is unmaintained by Vue. You should switch to Volar, which supports Vue 3"; # added 2025-10-01
     completion-treesitter = throw "completion-treesitter has been archived since 2024-01"; # Added 2025-12-18
     feline-nvim = throw "feline.nvim has been removed: upstream deleted repository. Consider using lualine"; # Added 2025-02-09
diff --git a/pkgs/applications/editors/vim/plugins/default.nix b/pkgs/applications/editors/vim/plugins/default.nix
index b2d7e051a8ad..9630944dc0d3 100644
--- a/pkgs/applications/editors/vim/plugins/default.nix
+++ b/pkgs/applications/editors/vim/plugins/default.nix
@@ -27,10 +27,6 @@ let
     inherit (neovimUtils) buildNeovimPlugin;
   };
 
-  nodePackagePlugins = callPackage ./nodePackagePlugins.nix {
-    inherit buildVimPlugin;
-  };
-
   nonGeneratedPlugins =
     self: super:
     let
@@ -65,7 +61,6 @@ lib.pipe initialPackages [
   (extends plugins)
   (extends cocPlugins)
   (extends luaPackagePlugins)
-  (extends nodePackagePlugins)
   (extends nonGeneratedPlugins)
   (extends corePlugins)
   (extends overrides)
diff --git a/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix b/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix
deleted file mode 100644
index b86c1ac2eb5e..000000000000
--- a/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  lib,
-  buildVimPlugin,
-  nodePackages,
-}:
-final: prev:
-let
-  nodePackageNames = [
-    # # keep-sorted start case=no
-    "coc-go"
-    "coc-tsserver"
-    # keep-sorted end
-  ];
-in
-lib.genAttrs nodePackageNames (
-  name:
-  buildVimPlugin {
-    pname = name;
-    inherit (nodePackages.${name}) version meta;
-    src = "${nodePackages.${name}}/lib/node_modules/${name}";
-  }
-)
