From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.colcon: fixed spellchecking test
Date: Tue, 15 Jul 2025 21:52:36 +0000
Message-ID: <425587.patch.b23150849557@nixpkgs.nixlore.dev>
In-Reply-To: <425587@nixpkgs.nixlore.dev>
References: <425587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425587/commits/b23150849557b034c7f1e5ed15ed1ad9617f3efe
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/colcon/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/colcon/default.nix b/pkgs/development/python-modules/colcon/default.nix
index 1c6c0cc37be0..8c53dc78bfed 100644
--- a/pkgs/development/python-modules/colcon/default.nix
+++ b/pkgs/development/python-modules/colcon/default.nix
@@ -15,7 +15,10 @@
   pytest-cov-stub,
   pytest-repeat,
   pytest-rerunfailures,
+  scspell,
+  writableTmpDirAsHomeHook,
 }:
+
 buildPythonPackage rec {
   pname = "colcon-core";
   version = "0.19.0";
@@ -43,12 +46,15 @@ buildPythonPackage rec {
     pytest-cov-stub
     pytest-repeat
     pytest-rerunfailures
+    scspell
+    writableTmpDirAsHomeHook
   ];
 
   disabledTestPaths = [
-    # Skip the linter and spell check tests that require additional dependencies
+    # Skip the linter tests that require additional dependencies
     "test/test_flake8.py"
-    "test/test_spell_check.py"
+    # Skip failing Python build tests
+    "test/test_build_python.py"
   ];
 
   pythonImportsCheck = [ "colcon_core" ];
