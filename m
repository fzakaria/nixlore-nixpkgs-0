From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] vimPlugins.atlas-nvim: 0.7.13 -> 0.8.0
Date: Wed, 14 Oct 2026 18:51:46 +0000
Message-ID: <574097.patch.30e47d225625@nixpkgs.nixlore.dev>
In-Reply-To: <574097@nixpkgs.nixlore.dev>
References: <574097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574097/commits/30e47d225625dffd2c4b56757d81a60912dfea88
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 pkgs/applications/editors/vim/plugins/overrides.nix | 6 ++++++
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 5f68d6751489..fd5db335881c 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -1289,12 +1289,12 @@ final: prev: {
 
   atlas-nvim = buildVimPlugin {
     pname = "atlas.nvim";
-    version = "0.7.13";
+    version = "0.8.0";
     src = fetchFromGitHub {
       owner = "emrearmagan";
       repo = "atlas.nvim";
-      tag = "0.7.13";
-      hash = "sha256-oZY6EQmtfp6bH04CjAdoQwJOyD5ikTLFX2bl7hnCOcE=";
+      tag = "0.8.0";
+      hash = "sha256-Hjl8SsHNtiZ3lqbg1ZVMeipzHBW0/HX7Q3o8OZ8/zOc=";
     };
     meta.homepage = "https://github.com/emrearmagan/atlas.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 6b813a6772d1..7f8cd45eb4fe 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -262,11 +262,17 @@ assertNoAdditions {
   };
 
   atlas-nvim = super.atlas-nvim.overrideAttrs {
+    nvimSkipModules = [
+      # Requires Diffview plugin initialization to populate DiffviewGlobal.
+      "atlas.pulls.diff.diffview.keymaps"
+    ];
     runtimeDeps = [
       curl
       gitMinimal
     ];
     checkInputs = with self; [
+      codediff-nvim
+      diffview-nvim
       fzf-lua
       snacks-nvim
     ];
