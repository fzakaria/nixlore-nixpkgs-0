From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] pre-commit: add i686 passthru test
Date: Sat, 29 Aug 2026 17:01:53 +0000
Message-ID: <557750.patch.7cbd5b898b9b@nixpkgs.nixlore.dev>
In-Reply-To: <557750@nixpkgs.nixlore.dev>
References: <557750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557750/commits/7cbd5b898b9b1115d21f6baac1d822b0bec17af0
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pre-commit/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
index 7ccaa0a963fb..db0caf0063a4 100644
--- a/pkgs/by-name/pr/pre-commit/package.nix
+++ b/pkgs/by-name/pr/pre-commit/package.nix
@@ -18,6 +18,7 @@
 
   # passthru
   callPackage,
+  pkgsi686Linux,
   pre-commit,
 }:
 
@@ -213,9 +214,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
     makeWrapperArgs+=(--suffix PATH : ${lib.makeBinPath [ gitMinimal ]})
   '';
 
-  passthru.tests = callPackage ./tests.nix {
-    inherit gitMinimal pre-commit;
-  };
+  passthru.tests =
+    callPackage ./tests.nix {
+      inherit gitMinimal pre-commit;
+    }
+    // lib.optionalAttrs (stdenv.hostPlatform.system == "x86_64-linux") {
+      i686 = pkgsi686Linux.pre-commit;
+    };
 
   meta = {
     description = "Framework for managing and maintaining multi-language pre-commit hooks";
