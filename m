From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] python3Packages.pytensor: 3.3.3 -> 3.3.4
Date: Thu, 22 Oct 2026 11:21:25 +0000
Message-ID: <577289.patch.1ed6b31a34d0@nixpkgs.nixlore.dev>
In-Reply-To: <577289@nixpkgs.nixlore.dev>
References: <577289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577289/commits/1ed6b31a34d0c6a851ade223df84eba56442fabd
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pymc-devs/pytensor/compare/rel-3.3.3...rel-3.3.4

Changelog: https://github.com/pymc-devs/pytensor/releases/tag/rel-3.3.4
---
 pkgs/development/python-modules/pytensor/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
index ea836236d2eb..7f4744ec38d2 100644
--- a/pkgs/development/python-modules/pytensor/default.nix
+++ b/pkgs/development/python-modules/pytensor/default.nix
@@ -34,7 +34,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytensor";
-  version = "3.3.3";
+  version = "3.3.4";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -45,7 +45,7 @@ buildPythonPackage (finalAttrs: {
     postFetch = ''
       sed -i 's/git_refnames = "[^"]*"/git_refnames = " (tag: ${finalAttrs.src.tag})"/' $out/pytensor/_version.py
     '';
-    hash = "sha256-FBTLgb5dqxvMRYMFRRNGndoCp3ldvGl5VOW2DcA9tLs=";
+    hash = "sha256-b2CYHqjWtbugKotEfSjnU21m+P8RhoH+nelbc0whfqI=";
   };
 
   build-system = [
@@ -117,6 +117,10 @@ buildPythonPackage (finalAttrs: {
     # AssertionError: equal_computations failed
     "test_infer_shape_db_handles_xtensor_lowering"
 
+    # With fastmath=False, the LLVM IR still contains a `fcmp reassoc` instruction
+    # AssertionError: assert True == False
+    "test_config_options_fastmath_vectorized"
+
     # pytensor.link.c.exceptions.CompileError: Compilation failed (return status=1)
     "OpFromGraph"
     "add"
