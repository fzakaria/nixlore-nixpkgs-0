From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] plover_5: 5.0.0.dev2 -> 5.3.0
Date: Thu, 30 Apr 2026 04:42:45 +0000
Message-ID: <514946.patch.11305d5df564@nixpkgs.nixlore.dev>
In-Reply-To: <514946@nixpkgs.nixlore.dev>
References: <514946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514946/commits/11305d5df56405191cc24457fc8010f740912d2b
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plover/5.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/plover/5.nix b/pkgs/development/python-modules/plover/5.nix
index 460a7e8fb14e..ce411a70335d 100644
--- a/pkgs/development/python-modules/plover/5.nix
+++ b/pkgs/development/python-modules/plover/5.nix
@@ -28,20 +28,22 @@
   xlib,
   qtbase,
   wrapQtAppsHook,
+  hidapi,
+  xkbcommon,
 }:
 
 buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "plover";
-  version = "5.0.0.dev2";
+  version = "5.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstenoproject";
     repo = "plover";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PZwxVrdQPhgbj+YmWZIUETngeJGs6IQty0hY43tLQO0=";
+    hash = "sha256-1NpZmUDq806geKANqswPYglHwInxum/c/Hxq7JhTpbc=";
   };
 
   # pythonRelaxDeps seemingly doesn't work here
@@ -50,6 +52,8 @@ buildPythonPackage (finalAttrs: {
     sed -i /PySide6-Essentials/d pyproject.toml
   '';
 
+  pythonRelaxDeps = [ "xkbcommon" ];
+
   build-system = [
     babel
     setuptools
@@ -72,6 +76,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     appdirs
     evdev
+    hidapi
     packaging
     pkginfo
     psutil
@@ -85,6 +90,7 @@ buildPythonPackage (finalAttrs: {
     rtf-tokenize
     setuptools
     wcwidth
+    xkbcommon
     xlib
   ]
   ++ readme-renderer.optional-dependencies.md;
@@ -103,8 +109,10 @@ buildPythonPackage (finalAttrs: {
     mock
   ];
 
-  # Segfaults?!
-  disabledTestPaths = [ "test/gui_qt/test_dictionaries_widget.py" ];
+  disabledTestPaths = [
+    "test/gui_qt/test_dictionaries_widget.py" # segfaults
+    "test/gui_qt/test_i18n_files.py" # babel errors
+  ];
 
   preFixup = ''
     makeWrapperArgs+=("''${qtWrapperArgs[@]}")
