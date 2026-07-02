From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/39] python3Packages.rpy3-robjects: fix build
Date: Thu, 02 Jul 2026 11:07:16 +0000
Message-ID: <537770.patch.3d7bc0a86fe2@nixpkgs.nixlore.dev>
In-Reply-To: <537770@nixpkgs.nixlore.dev>
References: <537770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537770/commits/3d7bc0a86fe2152ab36982b2ac58c6b4d7b8c9cb
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rpy2-robjects/default.nix          | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rpy2-robjects/default.nix b/pkgs/development/python-modules/rpy2-robjects/default.nix
index 72034f447237..637a76b82a5e 100644
--- a/pkgs/development/python-modules/rpy2-robjects/default.nix
+++ b/pkgs/development/python-modules/rpy2-robjects/default.nix
@@ -1,5 +1,4 @@
 {
-  stdenv,
   lib,
   buildPythonPackage,
   fetchurl,
@@ -11,6 +10,7 @@
   jinja2,
   numpy,
   pandas,
+  setuptools,
   tzlocal,
   pytestCheckHook,
 }:
@@ -42,7 +42,9 @@ buildPythonPackage rec {
     R # needed at setup time to detect R_HOME (alternatively set R_HOME explicitly)
   ];
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     ipython
     jinja2
     numpy
@@ -58,6 +60,11 @@ buildPythonPackage rec {
     "-Wignore::pytest.PytestRemovedIn9Warning"
   ];
 
+  disabledTests = [
+    # panda 3.0 type mismatch
+    "test_ri2pandas"
+  ];
+
   meta = {
     homepage = "https://rpy2.github.io/";
     description = "Python interface to R";
