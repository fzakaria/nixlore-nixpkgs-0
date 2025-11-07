From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.matlink-gpapi: cleanup
Date: Fri, 07 Nov 2025 02:00:47 +0000
Message-ID: <459332.patch.4e1e859167e4@nixpkgs.nixlore.dev>
In-Reply-To: <459332@nixpkgs.nixlore.dev>
References: <459332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459332/commits/4e1e859167e4a263b64ea45de2403487cf4287f4
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/matlink-gpapi/default.nix  | 31 ++++++++++++-------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/matlink-gpapi/default.nix b/pkgs/development/python-modules/matlink-gpapi/default.nix
index 3df24acd72a4..0502a3e3f9d5 100644
--- a/pkgs/development/python-modules/matlink-gpapi/default.nix
+++ b/pkgs/development/python-modules/matlink-gpapi/default.nix
@@ -1,8 +1,13 @@
 {
+  lib,
   buildPythonPackage,
-  cryptography,
   fetchPypi,
-  lib,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  cryptography,
   protobuf,
   pycryptodome,
   requests,
@@ -10,31 +15,33 @@
 
 buildPythonPackage rec {
   version = "0.4.4.5";
-  format = "setuptools";
   pname = "matlink-gpapi";
+  pyproject = true;
 
   src = fetchPypi {
     inherit version pname;
     sha256 = "0s45yb2xiq3pc1fh4bygfgly0fsjk5fkc4wckbckn3ddl7v7vz8c";
   };
 
-  # package doesn't contain unit tests
-  # scripts in ./test require networking
-  doCheck = false;
+  build-system = [ setuptools ];
 
-  pythonImportsCheck = [ "gpapi.googleplay" ];
-
-  propagatedBuildInputs = [
+  dependencies = [
     cryptography
     protobuf
     pycryptodome
     requests
   ];
 
-  meta = with lib; {
+  # package doesn't contain unit tests
+  # scripts in ./test require networking
+  doCheck = false;
+
+  pythonImportsCheck = [ "gpapi.googleplay" ];
+
+  meta = {
     homepage = "https://github.com/NoMore201/googleplay-api";
-    license = licenses.gpl3Only;
+    license = lib.licenses.gpl3Only;
     description = "Google Play Unofficial Python API";
-    maintainers = with maintainers; [ schnusch ];
+    maintainers = with lib.maintainers; [ schnusch ];
   };
 }
