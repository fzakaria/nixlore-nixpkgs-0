From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/39] python3Packages.morfessor: fix build
Date: Thu, 02 Jul 2026 11:07:11 +0000
Message-ID: <537770.patch.e79c4b39b6ae@nixpkgs.nixlore.dev>
In-Reply-To: <537770@nixpkgs.nixlore.dev>
References: <537770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537770/commits/e79c4b39b6ae7b317d25dc4fde4cdc41ee44fe14
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/morfessor/default.nix            | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/morfessor/default.nix b/pkgs/development/python-modules/morfessor/default.nix
index 969e2f347a99..0fda02a714f4 100644
--- a/pkgs/development/python-modules/morfessor/default.nix
+++ b/pkgs/development/python-modules/morfessor/default.nix
@@ -2,13 +2,14 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools_80,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "morfessor";
   version = "2.0.6";
-
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "Morfessor";
@@ -16,7 +17,13 @@ buildPythonPackage rec {
     sha256 = "bb3beac234341724c5f640f65803071f62373a50dba854d5a398567f9aefbab2";
   };
 
-  checkPhase = "python -m unittest -v morfessor/test/*";
+  build-system = [ setuptools_80 ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  enabledTestPaths = [
+    "morfessor/test/*"
+  ];
 
   pythonImportsCheck = [ "morfessor" ];
 
