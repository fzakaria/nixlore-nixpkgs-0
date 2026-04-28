From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] python3Packages.plover_5: init
Date: Tue, 28 Apr 2026 16:37:28 +0000
Message-ID: <514463.patch.137eab00ea51@nixpkgs.nixlore.dev>
In-Reply-To: <514463@nixpkgs.nixlore.dev>
References: <514463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514463/commits/137eab00ea514fe78b0f250c967c727552fc5a9a
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gavin John <gavinnjohn@gmail.com>
(cherry picked from commit a005a75d69c663a75bd3b209d2fa5de40624b34c)
---
 pkgs/development/python-modules/plover/5.nix | 47 +++++++++++++++++---
 pkgs/top-level/python-packages.nix           |  4 ++
 2 files changed, 44 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/plover/5.nix b/pkgs/development/python-modules/plover/5.nix
index bda985cb0122..45899b201b7a 100644
--- a/pkgs/development/python-modules/plover/5.nix
+++ b/pkgs/development/python-modules/plover/5.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  buildPackages,
   buildPythonPackage,
   fetchFromGitHub,
   versionCheckHook,
@@ -8,16 +9,24 @@
   babel,
   evdev,
   mock,
-  pyqt5,
+  packaging,
+  pkginfo,
+  psutil,
+  pygments,
   pyserial,
+  pyside6,
   pytestCheckHook,
   pytest-qt,
   plover-stroke,
+  readme-renderer,
+  requests-cache,
+  requests-futures,
   rtf-tokenize,
   setuptools,
   wcwidth,
   wheel,
   xlib,
+  qtbase,
   wrapQtAppsHook,
 }:
 
@@ -25,37 +34,61 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "plover";
-  version = "4.0.2";
+  version = "5.0.0.dev2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstenoproject";
     repo = "plover";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VpQT25bl8yPG4J9IwLkhSkBt31Y8BgPJdwa88WlreA8=";
+    hash = "sha256-PZwxVrdQPhgbj+YmWZIUETngeJGs6IQty0hY43tLQO0=";
   };
 
+  # pythonRelaxDeps seemingly doesn't work here
   postPatch = ''
-    sed -i 's/,<77//g' pyproject.toml # pythonRelaxDepsHook doesn't work for this for some reason
+    sed -i 's/,<77//g' pyproject.toml
+    sed -i /PySide6-Essentials/d pyproject.toml
   '';
 
   build-system = [
     babel
     setuptools
-    pyqt5
+    pyside6
     wheel
+
+    # Replacement for missing pyside6-essentials tools,
+    # workaround for https://github.com/NixOS/nixpkgs/issues/277849.
+    # Ideally this would be solved in pyside6 itself but I spent four
+    # hours trying to untangle its build system before giving up. If
+    # anyone wants to spend the time fixing it feel free to request
+    # me (@Pandapip1) as a reviewer.
+    (buildPackages.writeShellScriptBin "pyside6-uic" ''
+      exec ${qtbase}/libexec/uic -g python "$@"
+    '')
+    (buildPackages.writeShellScriptBin "pyside6-rcc" ''
+      exec ${qtbase}/libexec/rcc -g python "$@"
+    '')
   ];
   dependencies = [
     appdirs
     evdev
-    pyqt5
+    packaging
+    pkginfo
+    psutil
+    pygments
     pyserial
+    pyside6
     plover-stroke
+    qtbase
+    readme-renderer
+    requests-cache
+    requests-futures
     rtf-tokenize
     setuptools
     wcwidth
     xlib
-  ];
+  ]
+  ++ readme-renderer.optional-dependencies.md;
   nativeBuildInputs = [
     wrapQtAppsHook
   ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 48cd27430050..9610ddd70c37 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12184,6 +12184,10 @@ self: super: with self; {
     inherit (pkgs.libsForQt5) wrapQtAppsHook;
   };
 
+  plover_5 = callPackage ../development/python-modules/plover/5.nix {
+    inherit (pkgs.qt6) qtbase wrapQtAppsHook;
+  };
+
   pluggy = callPackage ../development/python-modules/pluggy { };
 
   pluginbase = callPackage ../development/python-modules/pluginbase { };
