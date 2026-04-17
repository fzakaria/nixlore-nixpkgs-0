From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.nvim-treesitter-legacy: don't warn on allowAliases == false
Date: Fri, 17 Apr 2026 13:41:38 +0000
Message-ID: <510907.patch.223b891d8769@nixpkgs.nixlore.dev>
In-Reply-To: <510907@nixpkgs.nixlore.dev>
References: <510907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510907/commits/223b891d876911833badee4283fc8d90aa69a6a4
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 6bdddbf9ab53..21a1386079c9 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  config,
   # nixpkgs functions
   buildGoModule,
   callPackage,
@@ -2805,7 +2806,10 @@ assertNoAdditions {
         callPackage ./nvim-treesitter-legacy/overrides.nix { } self super
       );
     in
-    lib.warnOnInstantiate "nvim-treesitter-legacy is deprecated, please migrate to the new version. This will become an error in 26.11" drv;
+    if config.allowAliases then
+      lib.warnOnInstantiate "nvim-treesitter-legacy is deprecated, please migrate to the new version. This will become an error in 26.11" drv
+    else
+      drv;
 
   nvim-treesitter-pairs = super.nvim-treesitter-pairs.overrideAttrs {
     dependencies = [ self.nvim-treesitter-legacy ];
