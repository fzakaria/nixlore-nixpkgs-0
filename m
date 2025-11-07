From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.gplaycli: cleanup
Date: Fri, 07 Nov 2025 02:00:49 +0000
Message-ID: <459332.patch.6ae42e3578d5@nixpkgs.nixlore.dev>
In-Reply-To: <459332@nixpkgs.nixlore.dev>
References: <459332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459332/commits/6ae42e3578d562a4f94ed3cddf4dc75723f609d9
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gplaycli/default.nix       | 40 ++++++++++---------
 1 file changed, 22 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/gplaycli/default.nix b/pkgs/development/python-modules/gplaycli/default.nix
index 9a726833c0a7..dca5184749fa 100644
--- a/pkgs/development/python-modules/gplaycli/default.nix
+++ b/pkgs/development/python-modules/gplaycli/default.nix
@@ -1,27 +1,30 @@
 {
   lib,
-  args,
   buildPythonPackage,
-  clint,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  args,
+  clint,
   libffi,
   matlink-gpapi,
   ndg-httpsclient,
   protobuf,
   pyasn1,
   pyaxmlparser,
-  pytestCheckHook,
-  pythonOlder,
   requests,
-  setuptools,
+
+  # test
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "gplaycli";
   version = "3.29";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.6";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "matlink";
@@ -30,17 +33,18 @@ buildPythonPackage rec {
     hash = "sha256-uZBrIxnDSaJDOPcD7J4SCPr9nvecDDR9h+WnIjIP7IE=";
   };
 
-  propagatedBuildInputs = [
-    libffi
-    pyasn1
+  build-system = [ setuptools ];
+
+  dependencies = [
+    args
     clint
+    libffi
+    matlink-gpapi
     ndg-httpsclient
     protobuf
-    requests
-    args
-    matlink-gpapi
+    pyasn1
     pyaxmlparser
-    setuptools
+    requests
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
@@ -64,12 +68,12 @@ buildPythonPackage rec {
     "test_update"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Google Play Downloader via Command line";
     mainProgram = "gplaycli";
     homepage = "https://github.com/matlink/gplaycli";
-    changelog = "https://github.com/matlink/gplaycli/releases/tag/${version}";
-    license = licenses.agpl3Plus;
+    changelog = "https://github.com/matlink/gplaycli/releases/tag/${src.tag}";
+    license = lib.licenses.agpl3Plus;
     maintainers = [ ];
   };
 }
