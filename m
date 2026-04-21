From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] python3Packages.pyside6-qtads: 4.5.0 -> 4.5.0.2
Date: Tue, 21 Apr 2026 21:16:29 +0000
Message-ID: <512198.patch.5a5a41b6d7a6@nixpkgs.nixlore.dev>
In-Reply-To: <512198@nixpkgs.nixlore.dev>
References: <512198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512198/commits/5a5a41b6d7a6222c1bb5a245e82650db0638fe58
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mborgerson/pyside6_qtads/compare/v4.5.0...v4.5.0.2

Changelog: https://github.com/mborgerson/pyside6_qtads/releases/tag/
---
 .../python-modules/pyside6-qtads/default.nix  | 63 ++++++++++++-------
 .../pyside6-qtads/find-nix-deps.patch         |  6 +-
 2 files changed, 46 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/pyside6-qtads/default.nix b/pkgs/development/python-modules/pyside6-qtads/default.nix
index 224cb933d1c8..c53dc8045e42 100644
--- a/pkgs/development/python-modules/pyside6-qtads/default.nix
+++ b/pkgs/development/python-modules/pyside6-qtads/default.nix
@@ -1,47 +1,68 @@
 {
   lib,
   buildPythonPackage,
-  cmake-build-extension,
   fetchFromGitHub,
-  pythonRelaxDepsHook,
-  pyside6,
+  replaceVars,
+
+  # buildInputs
   qt6,
+
+  # build-system
+  cmake-build-extension,
   setuptools,
   setuptools-scm,
+
+  # dependencies
+  pyside6,
+  shiboken6,
   shiboken6-generator,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyside6-qtads";
   version = "5.0.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "mborgerson";
     repo = "pyside6_qtads";
-    tag = "v${version}";
-    hash = "sha256-pSgDdfOuEnluiKKnCJjxVZbQwZld4tr7G2S8ZZXJkvo=";
+    tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
+    hash = "";
   };
 
   # bypass the broken parts of their bespoke python script cmake plugin
-  patches = [ ./find-nix-deps.patch ];
+  patches = [
+    (replaceVars ./find-nix-deps.patch {
+      shiboken6 = shiboken6-generator;
+      inherit pyside6;
+    })
+  ];
 
+  # can't use pythonRelaxDepsHook because it runs postBuild but the dependency check
+  #  happens during build.
+  # -Essentials is a smaller version of PySide6, but the name mismatch breaks build
+  # _generator is also a virtual package with the same issue
   postPatch = ''
     substituteInPlace setup.py \
       --replace-fail @shiboken6@ ${shiboken6-generator} \
       --replace-fail @pyside6@ ${pyside6}
-
-    # can't use pythonRelaxDepsHook because it runs postBuild but the dependency check
-    #  happens during build.
-    # -Essentials is a smaller version of PySide6, but the name mismatch breaks build
-    # _generator is also a virtual package with the same issue
-    substituteInPlace pyproject.toml \
-      --replace-warn 'PySide6-Essentials' "" \
-      --replace-warn 'shiboken6_generator' "" \
-      --replace-quiet '"",' "" \
-      --replace-quiet '""' ""
   '';
+  # can't use pythonRelaxDepsHook because it runs postBuild but the dependency check
+  #  happens during build.
+  # -Essentials is a smaller version of PySide6, but the name mismatch breaks build
+  # _generator is also a virtual package with the same issue
+  # substituteInPlace pyproject.toml \
+  #   --replace-fail '"PySide6-Essentials",' "" \
+  #   --replace-fail '"shiboken6_generator"' ""
+  #
+  # # Disable Py_LIMITED_API - shiboken6 6.11.0 headers use Python 3.13+ APIs
+  # # (PyUnicode_AsUTF8AndSize) that are not available in Python 3.12's limited API
+  # substituteInPlace setup.py \
+  #   --replace-fail 'py_limited_api=True' 'py_limited_api=False'
+  # substituteInPlace CMakeLists.txt \
+  #   --replace-fail 'target_compile_definitions(''${bindings_library} PRIVATE "-DPy_LIMITED_API=0x03090000")' ""
 
   buildInputs = [
     qt6.qtbase
@@ -54,19 +75,19 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
+  pythonRemoveDeps = [ "PySide6-Essentials" ];
+
   dependencies = [
     pyside6
     shiboken6-generator
   ];
 
-  nativeBuildInputs = [ pythonRelaxDepsHook ];
-
   # cmake-build-extension will configure
   dontUseCmakeConfigure = true;
 
   dontWrapQtApps = true;
   # runtime deps check fails on the pyside6-essentials virtual package
-  dontCheckRuntimeDeps = true;
+  # dontCheckRuntimeDeps = true;
 
   pythonImportsCheck = [ "PySide6QtAds" ];
 
@@ -77,4 +98,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ scoder12 ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/pyside6-qtads/find-nix-deps.patch b/pkgs/development/python-modules/pyside6-qtads/find-nix-deps.patch
index d6ae7e61d63d..cce3e904bc81 100644
--- a/pkgs/development/python-modules/pyside6-qtads/find-nix-deps.patch
+++ b/pkgs/development/python-modules/pyside6-qtads/find-nix-deps.patch
@@ -14,16 +14,18 @@ index 84a6527..9483c70 100644
 -
 +set(shiboken_generator_path "" CACHE PATH "Path where shiboken6 executable can be found")
 +set(pyside_path "" CACHE PATH "pyside share path, where typesystems dir can be found")
-+get_target_property(pyside_include_dir PySide6::pyside6 INTERFACE_INCLUDE_DIRECTORIES)
+
  pyside_config(--python-include-path python_include_dir)
 -pyside_config(--shiboken-include-path shiboken_include_dir 1)
 -pyside_config(--pyside-include-path pyside_include_dir 1)
 -
 +get_target_property(shiboken_include_dir Shiboken6::libshiboken INTERFACE_INCLUDE_DIRECTORIES)
-+get_target_property(shiboken_shared_libraries Shiboken6::libshiboken IMPORTED_LOCATION_RELEASE)
++get_target_property(pyside_include_dir PySide6::pyside6 INTERFACE_INCLUDE_DIRECTORIES)
+
  pyside_config(--python-link-flags-cmake python_linking_data 0)
 -pyside_config(--shiboken-module-shared-libraries-cmake shiboken_module_shared_libraries 0)
 -pyside_config(--pyside-shared-libraries-cmake pyside_shared_libraries 0)
++get_target_property(shiboken_module_shared_libraries Shiboken6::libshiboken IMPORTED_LOCATION_RELEASE)
 +get_target_property(pyside_shared_libraries PySide6::pyside6 IMPORTED_LOCATION_RELEASE)
  
  # Print the computed variables
