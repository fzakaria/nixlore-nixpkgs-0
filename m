From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.mysql-haskell: allow data-default-class 0.2
Date: Fri, 22 Aug 2025 11:23:26 +0000
Message-ID: <435858.patch.45f3e566ab68@nixpkgs.nixlore.dev>
In-Reply-To: <435858@nixpkgs.nixlore.dev>
References: <435858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435858/commits/45f3e566ab68040e71f1bff7caf1b44b7fbe627d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-common.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 77eca2e36103..304f2e06408b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -586,6 +586,15 @@ with haskellLib;
   # check requires mysql server
   mysql-simple = dontCheck super.mysql-simple;
 
+  # 2025-08-22: allow data-class-default >= 0.2
+  mysql-haskell = appendPatches [
+    (pkgs.fetchpatch {
+      name = "mysql-haskell-data-default-class-0.2.patch";
+      url = "https://github.com/winterland1989/mysql-haskell/commit/06adc8d0b6be15204f5fb5663991722ce6a42638.patch";
+      sha256 = "sha256-9WP58688YuEe/W+RcwMBqMBMlG2ib93EA2uj7wRR3Vo=";
+    })
+  ] super.mysql-haskell;
+
   # Test data missing
   # https://github.com/FPtje/GLuaFixer/issues/165
   glualint = dontCheck super.glualint;
