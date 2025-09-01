From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.jproperties: modernize
Date: Mon, 01 Sep 2025 14:31:13 +0000
Message-ID: <439214.patch.d1461bacd2d7@nixpkgs.nixlore.dev>
In-Reply-To: <439214@nixpkgs.nixlore.dev>
References: <439214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439214/commits/d1461bacd2d7031991045e55fb74e5eab8a9575c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jproperties/default.nix    | 26 +++++++++++--------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/jproperties/default.nix b/pkgs/development/python-modules/jproperties/default.nix
index 6f8512b92d04..1705f73d2605 100644
--- a/pkgs/development/python-modules/jproperties/default.nix
+++ b/pkgs/development/python-modules/jproperties/default.nix
@@ -6,24 +6,33 @@
   six,
   pytest-cov-stub,
   pytest-datadir,
+  setuptools,
   setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "jproperties";
   version = "2.1.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Tblue";
     repo = "python-jproperties";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-wnhEcPWAFUXR741/LZT3TXqxrU70JZe+90AkVEA3A+k=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "setuptools_scm ~= 3.3" "setuptools_scm"
+  '';
 
-  propagatedBuildInputs = [ six ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [ six ];
 
   nativeCheckInputs = [
     pytest-cov-stub
@@ -31,11 +40,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "setuptools_scm ~= 3.3" "setuptools_scm"
-  '';
-
   disabledTestPaths = [
     # TypeError: 'PosixPath' object...
     "tests/test_simple_utf8.py"
@@ -45,9 +49,9 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Java Property file parser and writer for Python";
-    mainProgram = "propconv";
     homepage = "https://github.com/Tblue/python-jproperties";
-    license = with licenses; [ bsd3 ];
+    license = licenses.bsd3;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "propconv";
   };
 }
