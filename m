From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.treesitter-modules-nvim: init at 0-unstable-2025-12-15
Date: Fri, 19 Dec 2025 19:43:08 +0000
Message-ID: <472491.patch.26d2953e2962@nixpkgs.nixlore.dev>
In-Reply-To: <472491@nixpkgs.nixlore.dev>
References: <472491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472491/commits/26d2953e2962ab8aeb291a058f17da4baed8844e
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 pkgs/applications/editors/vim/plugins/overrides.nix |  4 ++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 3 files changed, 18 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index ee587083d0ec..d18e3d04106e 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -15807,6 +15807,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  treesitter-modules-nvim = buildVimPlugin {
+    pname = "treesitter-modules.nvim";
+    version = "0-unstable-2025-12-15";
+    src = fetchFromGitHub {
+      owner = "MeanderingProgrammer";
+      repo = "treesitter-modules.nvim";
+      rev = "dcb5030422732af54631083316887e512e4a79a3";
+      hash = "sha256-AkyzqsYlSuGKrBEPQahP02TGay+g5TRhYcxYIGR8+9Y=";
+    };
+    meta.homepage = "https://github.com/MeanderingProgrammer/treesitter-modules.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   treesj = buildVimPlugin {
     pname = "treesj";
     version = "0-unstable-2025-12-08";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 22f31c8adb4d..5522547730aa 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3580,6 +3580,10 @@ assertNoAdditions {
     ];
   };
 
+  treesitter-modules-nvim = super.treesitter-modules-nvim.overrideAttrs {
+    dependencies = [ self.nvim-treesitter ];
+  };
+
   triptych-nvim = super.triptych-nvim.overrideAttrs {
     dependencies = [ self.plenary-nvim ];
   };
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 0f354e6b5181..474eaef8c93f 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1213,6 +1213,7 @@ https://github.com/markonm/traces.vim/,,
 https://github.com/LeonHeidelbach/trailblazer.nvim/,HEAD,
 https://github.com/tjdevries/train.nvim/,,
 https://github.com/xiyaowong/transparent.nvim/,HEAD,
+https://github.com/MeanderingProgrammer/treesitter-modules.nvim/,HEAD,
 https://github.com/Wansmer/treesj/,main,
 https://github.com/aaronik/treewalker.nvim/,HEAD,
 https://github.com/tremor-rs/tremor-vim/,,
