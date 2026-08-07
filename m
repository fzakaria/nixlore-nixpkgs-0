From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wp-scanner: 2.0.1-unstable-2026-03-17 -> 3.0.0
Date: Fri, 07 Aug 2026 18:11:15 +0000
Message-ID: <550262.patch.9166b89e020b@nixpkgs.nixlore.dev>
In-Reply-To: <550262@nixpkgs.nixlore.dev>
References: <550262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550262/commits/9166b89e020bea158c8defb7b793309d1909fe62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wp-scanner/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wp/wp-scanner/package.nix b/pkgs/by-name/wp/wp-scanner/package.nix
index ea61d89e93ad..685b31c56c84 100644
--- a/pkgs/by-name/wp/wp-scanner/package.nix
+++ b/pkgs/by-name/wp/wp-scanner/package.nix
@@ -7,7 +7,7 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "wp-scanner";
-  version = "2.0.1-unstable-2026-03-17";
+  version = "3.0.0";
   pyproject = false;
 
   __structuredAttrs = true;
@@ -15,8 +15,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Triotion";
     repo = "WP-Scanner";
-    rev = "1f75728384ca5422f69cf5f1d0a284c36b0ed45a";
-    hash = "sha256-gIfOxoiVdRKa2GGDy9GMi7+6u2Lh/yVdin/hY9lh4bs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XTUWL1M2JLqswZsrsew7GlzaZttA39oyHK2zFvPHMfE=";
   };
 
   dependencies = with python3.pkgs; [
@@ -48,8 +48,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   meta = {
     description = "Wordpress Security Scanner and Auto Exploiter";
     homepage = "https://github.com/Triotion/WP-Scanner";
-    # https://github.com/Triotion/WP-Scanner/issues/2
-    license = lib.licenses.unfree;
+    changelog = "https://github.com/Triotion/WP-Scanner/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "wp-scanner";
   };
