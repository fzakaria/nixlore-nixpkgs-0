From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vimPlugins.playground: drop archived plugin
Date: Thu, 18 Dec 2025 22:53:06 +0000
Message-ID: <472206.patch.c10d9365fc5e@nixpkgs.nixlore.dev>
In-Reply-To: <472206@nixpkgs.nixlore.dev>
References: <472206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472206/commits/c10d9365fc5e2b1113dd4d4400dbec99ef41f373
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
index ba7965e8c75f..1438014b4023 100644
--- a/pkgs/applications/editors/vim/plugins/aliases.nix
+++ b/pkgs/applications/editors/vim/plugins/aliases.nix
@@ -111,6 +111,7 @@ mapAliases (
     open-browser = open-browser-vim;
     pathogen = vim-pathogen;
     peskcolor-vim = throw "peskcolor-vim has been removed: abandoned by upstream"; # Added 2024-08-23
+    playground = throw "playground has been archived"; # Added 2025-12-18
     polyglot = vim-polyglot;
     prettyprint = vim-prettyprint;
     pure-lua = lib.warnOnInstantiate "Please replace 'pure-lua' with 'moonlight-nvim' as this name was an error" moonlight-nvim; # Added 2025-11-17
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index fc551c43de1d..87a7a91ac9c3 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3009,13 +3009,6 @@ assertNoAdditions {
     dependencies = [ self.LibDeflate-nvim ];
   };
 
-  playground = super.playground.overrideAttrs {
-    dependencies = with self; [
-      # we need the 'query' grammar to make
-      (nvim-treesitter.withPlugins (p: [ p.query ]))
-    ];
-  };
-
   poimandres-nvim = super.poimandres-nvim.overrideAttrs {
     # Optional treesitter support
     nvimSkipModules = "poimandres.highlights";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 47ce8dbbd0fa..0f354e6b5181 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -996,7 +996,6 @@ https://github.com/motus/pig.vim/,,
 https://github.com/weirongxu/plantuml-previewer.vim/,HEAD,
 https://github.com/aklt/plantuml-syntax/,,
 https://github.com/goropikari/plantuml.nvim/,HEAD,
-https://github.com/nvim-treesitter/playground/,,
 https://github.com/olivercederborg/poimandres.nvim/,HEAD,
 https://github.com/epwalsh/pomo.nvim/,HEAD,
 https://github.com/dleonard0/pony-vim-syntax/,,
