From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.oracledb: fix build and modernize
Date: Sun, 24 Aug 2025 14:54:13 +0000
Message-ID: <436494.patch.6499992bd349@nixpkgs.nixlore.dev>
In-Reply-To: <436494@nixpkgs.nixlore.dev>
References: <436494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436494/commits/6499992bd3498d95d5493a5913a091b769e2cfc8
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oracledb/default.nix       | 24 ++++++++++++-------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/oracledb/default.nix b/pkgs/development/python-modules/oracledb/default.nix
index e0ea963e9d4e..e1957ef0cf5c 100644
--- a/pkgs/development/python-modules/oracledb/default.nix
+++ b/pkgs/development/python-modules/oracledb/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   cryptography,
   cython,
-  fetchPypi,
+  fetchFromGitHub,
   pythonOlder,
   setuptools,
   wheel,
@@ -14,13 +14,21 @@ buildPythonPackage rec {
   version = "3.3.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.9";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-6DDTVEoVeClryqVMboyK4QpYx9tGfFKMSyetv5yLTLA=";
+  src = fetchFromGitHub {
+    owner = "oracle";
+    repo = "python-oracledb";
+    tag = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-SHIEl4pzuQBJ02KRPmOydFtmVD9qF3LGk9WPiDSpVzQ=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "cython == 3.1" "cython"
+  '';
+
   build-system = [
     cython
     setuptools
@@ -34,14 +42,14 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "oracledb" ];
 
-  meta = with lib; {
+  meta = {
     description = "Python driver for Oracle Database";
     homepage = "https://oracle.github.io/python-oracledb";
     changelog = "https://github.com/oracle/python-oracledb/blob/v${version}/doc/src/release_notes.rst";
-    license = with licenses; [
+    license = with lib.licenses; [
       asl20 # and or
       upl
     ];
-    maintainers = with maintainers; [ harvidsen ];
+    maintainers = with lib.maintainers; [ harvidsen ];
   };
 }
