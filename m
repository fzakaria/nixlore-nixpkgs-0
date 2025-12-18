From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vimPlugins.syntax-tree-surfer: drop archived plugin
Date: Thu, 18 Dec 2025 22:53:05 +0000
Message-ID: <472206.patch.393a85b03e43@nixpkgs.nixlore.dev>
In-Reply-To: <472206@nixpkgs.nixlore.dev>
References: <472206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472206/commits/393a85b03e4339c62afad55887788f704ca9805f
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/applications/editors/vim/plugins/aliases.nix      | 1 +
 pkgs/applications/editors/vim/plugins/overrides.nix    | 8 --------
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 1 -
 3 files changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/aliases.nix b/pkgs/applications/editors/vim/plugins/aliases.nix
index 61d5eb6f4f61..ba7965e8c75f 100644
--- a/pkgs/applications/editors/vim/plugins/aliases.nix
+++ b/pkgs/applications/editors/vim/plugins/aliases.nix
@@ -139,6 +139,7 @@ mapAliases (
     Supertab = supertab;
     surround = vim-surround;
     Syntastic = syntastic;
+    syntax-tree-surfer = throw "syntax-tree-surfer has been archived"; # Added 2025-12-18
     SyntaxRange = vim-SyntaxRange;
     table-mode = vim-table-mode;
     tabpagebuffer = tabpagebuffer-vim;
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index a49caf113164..fc551c43de1d 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3370,14 +3370,6 @@ assertNoAdditions {
       };
     });
 
-  syntax-tree-surfer = super.syntax-tree-surfer.overrideAttrs (old: {
-    dependencies = [ self.nvim-treesitter ];
-
-    meta = old.meta // {
-      maintainers = with lib.maintainers; [ callumio ];
-    };
-  });
-
   tardis-nvim = super.tardis-nvim.overrideAttrs (old: {
     dependencies = [ self.plenary-nvim ];
     meta = old.meta // {
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 41e1ad3fed83..47ce8dbbd0fa 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1131,7 +1131,6 @@ https://github.com/AndrewRadev/switch.vim/,,
 https://github.com/Wansmer/symbol-usage.nvim/,HEAD,
 https://github.com/simrat39/symbols-outline.nvim/,,
 https://github.com/vim-syntastic/syntastic/,,
-https://github.com/ziontee113/syntax-tree-surfer/,HEAD,
 https://github.com/nanozuki/tabby.nvim/,HEAD,
 https://github.com/kdheepak/tabline.nvim/,,
 https://github.com/vim-scripts/tabmerge/,,
