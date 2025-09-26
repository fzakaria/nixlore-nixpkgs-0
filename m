From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qmake2cmake: 1.0.6 -> 1.0.7
Date: Fri, 26 Sep 2025 22:07:29 +0000
Message-ID: <445346.c3340647854@nixpkgs.nixlore.dev>
In-Reply-To: <445346@nixpkgs.nixlore.dev>
References: <445346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445346#issuecomment-3340647854
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit more modernization:
```diff
diff --git i/pkgs/tools/misc/qmake2cmake/default.nix w/pkgs/tools/misc/qmake2cmake/default.nix
index 1d2e6c49d487..2d91c3fcb455 100644
--- i/pkgs/tools/misc/qmake2cmake/default.nix
+++ w/pkgs/tools/misc/qmake2cmake/default.nix
@@ -6,14 +6,16 @@
   platformdirs,
   portalocker,
   pyparsing,
+  setuptools,
   sympy,
   pytestCheckHook,
+  writableTmpDirAsHomeHook,
 }:

 buildPythonPackage rec {
   pname = "qmake2cmake";
   version = "1.0.6";
-  format = "setuptools";
+  pyproject = true;

   src = fetchgit {
     url = "https://codereview.qt-project.org/qt/qmake2cmake";
@@ -25,7 +27,9 @@ buildPythonPackage rec {
     ./fix-locations.patch
   ];

-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     packaging
     platformdirs
     portalocker
@@ -35,16 +39,13 @@ buildPythonPackage rec {

   nativeCheckInputs = [
     pytestCheckHook
+    writableTmpDirAsHomeHook
   ];

-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
-  meta = with lib; {
+  meta = {
     description = "Tool to convert qmake .pro files to CMakeLists.txt";
     homepage = "https://wiki.qt.io/Qmake2cmake";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ wegank ];
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ wegank ];
   };
 }
```
