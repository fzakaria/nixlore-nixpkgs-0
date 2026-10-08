From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pypdfium2: 5.13.0 -> 5.14.0
Date: Thu, 08 Oct 2026 23:04:10 +0000
Message-ID: <571912.patch.ec0c919e221d@nixpkgs.nixlore.dev>
In-Reply-To: <571912@nixpkgs.nixlore.dev>
References: <571912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571912/commits/ec0c919e221dfcff01fd57f5c013fa8f0549960e
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GPT-6.1-Sol medium
---
 .../python-modules/pypdfium2/default.nix      | 43 +++++++++----------
 1 file changed, 21 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/pypdfium2/default.nix b/pkgs/development/python-modules/pypdfium2/default.nix
index 1afeb15d1181..b11d48aa9d87 100644
--- a/pkgs/development/python-modules/pypdfium2/default.nix
+++ b/pkgs/development/python-modules/pypdfium2/default.nix
@@ -5,7 +5,8 @@
   buildPythonPackage,
   fetchFromGitHub,
   gitUpdater,
-  setuptools-scm,
+  packaging,
+  setuptools,
   pdfium,
   numpy,
   pillow,
@@ -15,42 +16,37 @@
 }:
 
 let
-  # They demand their own fork of ctypesgen
-  ctypesgen = buildPythonPackage rec {
-    pname = "ctypesgen";
-    version = "1.1.1+g${src.rev}"; # the most recent tag + git version
-    pyproject = true;
-
-    src = fetchFromGitHub {
-      owner = "pypdfium2-team";
-      repo = "ctypesgen";
-      rev = "3961621c3e057015362db82471e07f3a57822b15";
-      hash = "sha256-0OBY7/Zn12rG20jNYG65lANTRVRIFvE0SgUdYGFpRtU=";
-    };
-
-    build-system = [
-      setuptools-scm
-    ];
+  # Use the fork revision bundled with this release's source distribution.
+  ctypesgen = fetchFromGitHub {
+    owner = "pypdfium2-team";
+    repo = "ctypesgen";
+    rev = "4ddc2b2cdc4daefb0be450e8b5152e11337e9e3c";
+    hash = "sha256-S98kIimLZa3wJ5aKlADYOkqxsOhUlLqLHogC7Id0vVo=";
   };
-
 in
 buildPythonPackage rec {
   pname = "pypdfium2";
-  version = "5.13.0";
+  version = "5.14.0";
   pyproject = true;
 
+  # Use GitHub because the PyPI source distribution excludes the test suite.
   src = fetchFromGitHub {
     owner = "pypdfium2-team";
     repo = "pypdfium2";
     tag = version;
-    hash = "sha256-DbCbJUvYzjWIlGJyrUbJfzebHrPpRFEx60DYqs1UrkQ=";
+    hash = "sha256-KnZkIbV1ke0tL+VdUOkHElZXVrJixNBBoD0fpLPHNbY=";
   };
 
   build-system = [
-    ctypesgen
-    setuptools-scm
+    packaging
+    setuptools
   ];
 
+  postPatch = ''
+    mkdir -p deps
+    ln -s ${ctypesgen} deps/ctypesgen
+  '';
+
   nativeBuildInputs = [
     removeReferencesTo
   ];
@@ -78,6 +74,9 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  # Avoid collecting ctypesgen's tests, which also define tests.conftest.
+  enabledTestPaths = [ "tests" ];
+
   disabledTestPaths = [
     # does not work on ZFS with normalization
     "tests/test_opener.py::test_open_garbled_filename"
