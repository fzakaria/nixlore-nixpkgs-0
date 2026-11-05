From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] faugus-launcher: format with pedantix
Date: Thu, 05 Nov 2026 00:35:50 +0000
Message-ID: <583394.patch.c1ad92446701@nixpkgs.nixlore.dev>
In-Reply-To: <583394@nixpkgs.nixlore.dev>
References: <583394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583394/commits/c1ad92446701275df4dcd54112575cef472f06a5
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faugus-launcher/package.nix | 73 ++++++++++-----------
 1 file changed, 36 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
index d561fb47104a..01f9a2ededb6 100644
--- a/pkgs/by-name/fa/faugus-launcher/package.nix
+++ b/pkgs/by-name/fa/faugus-launcher/package.nix
@@ -1,33 +1,32 @@
 {
-  coreutils,
+  lib,
   fetchFromGitHub,
+  coreutils,
   gamemode,
   gawk,
   gnugrep,
   gobject-introspection,
   gst_all_1,
   icoextract,
-  lib,
   libadwaita,
   libgudev,
   libmanette,
   lsfg-vk,
-  lsfgSupport ? false,
-  withGameMode ? true,
   meson,
   ninja,
   nix-update-script,
-  python3Packages,
   pciutils,
+  python3Packages,
   umu-launcher,
   wrapGAppsHook4,
   xdg-utils,
+  lsfgSupport ? false,
+  withGameMode ? true,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "faugus-launcher";
   version = "2.5.7";
-  pyproject = false;
 
   src = fetchFromGitHub {
     owner = "Faugus";
@@ -36,6 +35,18 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-lB7/X7ilnoIc27Ggr+xCL/B0Gb9fTHWJNE9ajfYPccI=";
   };
 
+  postPatch = ''
+    substituteInPlace faugus-launcher \
+      --replace-fail "/usr/bin/python3" "${python3Packages.python.interpreter}"
+
+    substituteInPlace faugus/path_manager.py \
+      --replace-fail "PathManager.user_data('faugus-launcher/umu-run')" "'${lib.getExe umu-launcher}'"
+  ''
+  + lib.optionalString lsfgSupport ''
+    substituteInPlace faugus/path_manager.py \
+      --replace-fail "/usr/lib/liblsfg-vk-layer.so" "${lib.getLib lsfg-vk}/lib/liblsfg-vk-layer.so"
+  '';
+
   nativeBuildInputs = [
     gobject-introspection
     meson
@@ -54,6 +65,21 @@ python3Packages.buildPythonApplication (finalAttrs: {
     gstreamer
   ]);
 
+  # has no tests
+  doCheck = false;
+
+  postFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PYTHONPATH : "$program_PYTHONPATH"
+      ${lib.optionalString withGameMode ''
+        --prefix LD_PRELOAD : libgamemode.so
+        --prefix LD_LIBRARY_PATH : "${lib.getLib gamemode}/lib"
+      ''}
+      --suffix PATH : ${lib.escapeShellArg (lib.makeBinPath finalAttrs.runtimeInputs)}
+    )
+    wrapGApp $out/bin/faugus-launcher
+  '';
+
   dependencies = with python3Packages; [
     pefile
     pillow
@@ -63,17 +89,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     vdf
   ];
 
-  postPatch = ''
-    substituteInPlace faugus-launcher \
-      --replace-fail "/usr/bin/python3" "${python3Packages.python.interpreter}"
-
-    substituteInPlace faugus/path_manager.py \
-      --replace-fail "PathManager.user_data('faugus-launcher/umu-run')" "'${lib.getExe umu-launcher}'"
-  ''
-  + lib.optionalString lsfgSupport ''
-    substituteInPlace faugus/path_manager.py \
-      --replace-fail "/usr/lib/liblsfg-vk-layer.so" "${lib.getLib lsfg-vk}/lib/liblsfg-vk-layer.so"
-  '';
+  dontWrapGApps = true;
+  pyproject = false;
+  pythonImportsCheck = [ "faugus" ];
 
   runtimeInputs = [
     coreutils
@@ -86,25 +104,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ]
   ++ lib.optional withGameMode gamemode;
 
-  dontWrapGApps = true;
-
-  postFixup = ''
-    gappsWrapperArgs+=(
-      --prefix PYTHONPATH : "$program_PYTHONPATH"
-      ${lib.optionalString withGameMode ''
-        --prefix LD_PRELOAD : libgamemode.so
-        --prefix LD_LIBRARY_PATH : "${lib.getLib gamemode}/lib"
-      ''}
-      --suffix PATH : ${lib.escapeShellArg (lib.makeBinPath finalAttrs.runtimeInputs)}
-    )
-    wrapGApp $out/bin/faugus-launcher
-  '';
-
-  # has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "faugus" ];
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
@@ -116,7 +115,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       RoGreat
       keenanweaver
     ];
-    mainProgram = "faugus-launcher";
     platforms = lib.platforms.linux;
+    mainProgram = "faugus-launcher";
   };
 })
