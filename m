From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gremlinpython: 3.8.0 -> 3.8.2
Date: Mon, 02 Nov 2026 20:33:26 +0000
Message-ID: <582399.patch.6ed07a8e49b2@nixpkgs.nixlore.dev>
In-Reply-To: <582399@nixpkgs.nixlore.dev>
References: <582399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582399/commits/6ed07a8e49b29fca895a4cd0e103a500189ebf46
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gremlinpython/default.nix  | 23 ++++++++-----------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/gremlinpython/default.nix b/pkgs/development/python-modules/gremlinpython/default.nix
index 19881387cec4..bf2ea26c0709 100644
--- a/pkgs/development/python-modules/gremlinpython/default.nix
+++ b/pkgs/development/python-modules/gremlinpython/default.nix
@@ -18,14 +18,14 @@ buildPythonPackage rec {
   __structuredAttrs = true;
 
   pname = "gremlinpython";
-  version = "3.8.0";
+  version = "3.8.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "tinkerpop";
     tag = version;
-    hash = "sha256-dslSvtne+0mobjhjZDiO7crQE3aW5wEMWw7l3LkBTV8=";
+    hash = "sha256-5lAcBFDj1babD6qklSnevL5Ad570I2gTJF3BcuDZfao=";
   };
 
   patches = [
@@ -39,9 +39,6 @@ buildPythonPackage rec {
 
   postPatch = ''
     cd gremlin-python/src/main/python
-
-    substituteInPlace gremlin_python/__init__.py \
-      --replace-fail ".dev1" ""
   '';
 
   build-system = [ setuptools ];
@@ -71,14 +68,14 @@ buildPythonPackage rec {
 
   # many tests expect a running tinkerpop server
   disabledTestPaths = [
-    "tests/driver/test_client.py"
-    "tests/driver/test_driver_remote_connection.py"
-    "tests/driver/test_driver_remote_connection_http.py"
-    "tests/driver/test_driver_remote_connection_threaded.py"
-    "tests/driver/test_web_socket_client_behavior.py"
-    "tests/process/test_dsl.py"
-    "tests/process/test_traversal.py" # dead locks
-    "tests/structure/io/test_functionalityio.py"
+    "tests/integration/driver/test_client.py"
+    "tests/integration/driver/test_driver_remote_connection.py"
+    "tests/integration/driver/test_driver_remote_connection_http.py"
+    "tests/integration/driver/test_driver_remote_connection_threaded.py"
+    "tests/integration/driver/test_web_socket_client_behavior.py"
+    "tests/integration/process/test_dsl.py"
+    "tests/integration/process/test_traversal.py" # dead locks
+    "tests/integration/structure/io/test_functionalityio.py"
   ];
 
   disabledTests = [
