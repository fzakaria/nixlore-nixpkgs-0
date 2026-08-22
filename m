From: "Alessio Caiazza" <code.git@caiazza.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qmapshack: add aarch64-darwin support
Date: Sat, 22 Aug 2026 09:35:43 +0000
Message-ID: <555339.patch.9578aa99dd63@nixpkgs.nixlore.dev>
In-Reply-To: <555339@nixpkgs.nixlore.dev>
References: <555339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555339/commits/9578aa99dd63d2f7ffdb92e418790444b31385d4
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin build needs explicit CMake dependency paths and complete app
bundles containing its runtime resources. Qt WebEngine also requires several
pending Darwin fixes and a macOS 12 deployment target to build successfully.

Carry the Qt WebEngine workarounds locally until the corresponding Nixpkgs
changes land:

https://github.com/NixOS/nixpkgs/pull/515997
https://github.com/NixOS/nixpkgs/pull/520445
https://github.com/NixOS/nixpkgs/pull/547302

Assisted-by: OpenCode (OpenAI GPT-5.6 Sol)
---
 pkgs/by-name/qm/qmapshack/package.nix | 70 ++++++++++++++++++++++++++-
 1 file changed, 68 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qm/qmapshack/package.nix b/pkgs/by-name/qm/qmapshack/package.nix
index 8c5ce410b4eb..969f2089b227 100644
--- a/pkgs/by-name/qm/qmapshack/package.nix
+++ b/pkgs/by-name/qm/qmapshack/package.nix
@@ -11,6 +11,36 @@
   routino,
 }:
 
+let
+  qtwebengine =
+    if stdenv.hostPlatform.isDarwin then
+      qt6.qtwebengine.overrideAttrs (oldAttrs: {
+        # Remove when these Darwin fixes are included in qtwebengine:
+        # https://github.com/NixOS/nixpkgs/pull/515997
+        # https://github.com/NixOS/nixpkgs/pull/520445
+        # https://github.com/NixOS/nixpkgs/pull/547302
+        postPatch = oldAttrs.postPatch + ''
+          substituteInPlace cmake/QtToolchainHelpers.cmake \
+            --replace-fail 'clang_base_path="''${QWELibClang_BASE_PATH}"' 'clang_base_path="${stdenv.cc}"'
+          substituteInPlace cmake/QtConfigureHelpers.cmake \
+            --replace-fail 'message(STATUS "Checking for Metal Toolchain")' 'message(STATUS "Checking for Metal Toolchain")
+              set(TEST_metal_toolchain TRUE PARENT_SCOPE)
+              return()'
+          substituteInPlace src/core/configure/BUILD.root.gn.in src/pdf/configure/BUILD.root.gn.in \
+            --replace-fail 'lflags_remove = "(--sysroot=)(\\.\\./.*\\S*?)" # ignore sysroot with realative path' \
+              'lflags_remove = "(--sysroot=|-isysroot )\\.\\./\\S+" # ignore sysroot with relative path'
+          substituteInPlace src/core/configure/BUILD.root.gn.in \
+            --replace-fail '  shared_library("convert_dict") {
+              rsp_types = [ "objects", "archives", "libs", "ldir", "lflags" ]' \
+              '  shared_library("convert_dict") {
+              rsp_types = [ "objects", "archives", "libs", "ldir", "lflags" ]
+              lflags_remove = "(--sysroot=|-isysroot )\\.\\./\\S+" # ignore sysroot with relative path'
+        '';
+        cmakeFlags = oldAttrs.cmakeFlags ++ [ "-DCMAKE_OSX_DEPLOYMENT_TARGET=12.0" ];
+      })
+    else
+      qt6.qtwebengine;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "qmapshack";
   version = "1.20.3";
@@ -33,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     gdal
     proj
     routino
-    qt6.qtwebengine
+    qtwebengine
     qt6Packages.quazip
   ];
 
@@ -41,8 +71,44 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "ALGLIB_INCLUDE_DIRS" "${alglib}/include/alglib")
     (lib.cmakeFeature "ALGLIB_LIBRARIES" "alglib3")
     (lib.cmakeFeature "ROUTINO_XML_PATH" "${routino}/share/routino")
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeFeature "QT_DEV_PATH" "${qt6.qtbase.dev}")
+    (lib.cmakeFeature "ROUTINO_DEV_PATH" "${routino}")
+    (lib.cmakeFeature "QuaZip-Qt6_DIR" "${qt6Packages.quazip.dev}/lib/cmake/QuaZip-Qt6-${qt6Packages.quazip.version}")
+    (lib.cmakeFeature "PROJ_DEV_PATH" "${proj}")
+    (lib.cmakeFeature "GDAL_DEV_PATH" "${gdal}")
   ];
 
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    for app in QMapShack QMapTool; do
+      contents="$out/Applications/$app.app/Contents"
+      mkdir -p "$contents/MacOS" "$contents/Resources/help" "$contents/Resources/translations"
+      ln -s ${gdal}/share/gdal "$contents/Resources/gdal"
+      ln -s ${gdal}/lib/gdalplugins "$contents/Resources/gdalplugins"
+      ln -s ${proj}/share/proj "$contents/Resources/proj"
+      ln -s ${routino}/share/routino "$contents/Resources/routino"
+      ln -s "$out/bin" "$contents/Tools"
+
+      cp "$src"/MacOSX/resources/*.qss "$contents/Resources/"
+      cp "$src"/src/qmapshack/doc/QMSHelp.qch "$src"/src/qmapshack/doc/QMSHelp.qhc "$contents/Resources/help/"
+      cp "$src"/src/qmaptool/doc/QMTHelp.qch "$src"/src/qmaptool/doc/QMTHelp.qhc "$contents/Resources/help/"
+      cp src/qmapshack/*.qm src/qmaptool/*.qm src/qmt_rgb2pct/*.qm "$contents/Resources/translations/"
+      cp ${qt6.qttranslations}/translations/qtbase_*.qm "$contents/Resources/translations/"
+      install -Dm444 "$src/MacOSX/resources/$app.icns" "$contents/Resources/$app.icns"
+      substitute "$src/MacOSX/resources/Info.plist" "$contents/Info.plist" \
+        --replace-fail QMapShack "$app" \
+        --replace-fail APP_VERSION ${finalAttrs.version} \
+        --replace-fail BUNDLE_VERSION ${finalAttrs.version} \
+        --replace-fail PACKAGES_PATH "$out"
+    done
+
+    mv "$out/bin/qmapshack" "$out/Applications/QMapShack.app/Contents/MacOS/QMapShack"
+    mv "$out/bin/qmaptool" "$out/Applications/QMapTool.app/Contents/MacOS/QMapTool"
+    ln -s "$out/Applications/QMapShack.app/Contents/MacOS/QMapShack" "$out/bin/qmapshack"
+    ln -s "$out/Applications/QMapTool.app/Contents/MacOS/QMapTool" "$out/bin/qmaptool"
+  '';
+
   qtWrapperArgs = [
     "--suffix PATH : ${
       lib.makeBinPath [
@@ -61,6 +127,6 @@ stdenv.mkDerivation (finalAttrs: {
       dotlambda
       sikmir
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
