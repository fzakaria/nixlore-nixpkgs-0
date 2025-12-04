From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] lomiri.gsettings-qt: 0.2 -> 1.1.0
Date: Thu, 04 Dec 2025 09:40:38 +0000
Message-ID: <467786.patch.ce51c0adc34d@nixpkgs.nixlore.dev>
In-Reply-To: <467786@nixpkgs.nixlore.dev>
References: <467786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467786/commits/ce51c0adc34d4e15b970b42cdb722f307b46de40
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/gsettings-qt/default.nix      | 74 ++++++++++---------
 1 file changed, 38 insertions(+), 36 deletions(-)

diff --git a/pkgs/desktops/lomiri/development/gsettings-qt/default.nix b/pkgs/desktops/lomiri/development/gsettings-qt/default.nix
index 2a24f82e830c..7a836d1f59fc 100644
--- a/pkgs/desktops/lomiri/development/gsettings-qt/default.nix
+++ b/pkgs/desktops/lomiri/development/gsettings-qt/default.nix
@@ -4,23 +4,23 @@
   fetchFromGitLab,
   gitUpdater,
   testers,
+  cmake,
+  cmake-extras,
   glib,
-  gobject-introspection,
   pkg-config,
-  qmake,
   qtbase,
   qtdeclarative,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gsettings-qt";
-  version = "0.2";
+  version = "1.1.0";
 
   src = fetchFromGitLab {
     owner = "ubports";
     repo = "development/core/gsettings-qt";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-IlW8Aw5fRM6Vox807SjqwowIcPdsBLXwZKlJwuHtiJI=";
+    hash = "sha256-NUrJ3xQnef7TwPa7AIZaiI7TAkMe+nhuEQ/qC1H1Ves=";
   };
 
   outputs = [
@@ -28,56 +28,58 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
-  # Current version still uses QMake
-  strictDeps = false;
+  strictDeps = true;
 
   nativeBuildInputs = [
+    cmake
     pkg-config
-    qmake
-    gobject-introspection
+    qtdeclarative
   ];
 
   buildInputs = [
+    cmake-extras
     glib
-    qtdeclarative
   ];
 
   # Library
   dontWrapQtApps = true;
 
-  postPatch = ''
-    # force ordered build of subdirs
-    sed -i -e "\$aCONFIG += ordered" gsettings-qt.pro
-
-    # It seems that there is a bug in qtdeclarative: qmlplugindump fails
-    # because it can not find or load the Qt platform plugin "minimal".
-    # A workaround is to set QT_PLUGIN_PATH and QML2_IMPORT_PATH explicitly.
-    export QT_PLUGIN_PATH=${qtbase.bin}/${qtbase.qtPluginPrefix}
-    export QML2_IMPORT_PATH=${qtdeclarative.bin}/${qtbase.qtQmlPrefix}
+  postPatch =
+    # Upstream renamed WERROR option to ENABLE_WERROR, but forgot this line
+    ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail 'if (WERROR)' 'if (ENABLE_WERROR)'
+    ''
+    # The usual pkg-config fix
+    + ''
+      substituteInPlace src/gsettings-qt.pc.in \
+        --replace-fail "\''${prefix}/@CMAKE_INSTALL_LIBDIR@" '@CMAKE_INSTALL_FULL_LIBDIR@' \
+        --replace-fail "\''${prefix}/@QT_INCLUDE_DIR@/QGSettings" '@QT_FULL_INCLUDE_DIR@/QGSettings'
+    ''
+    # Adjust to where we keep QML modules
+    + ''
+      substituteInPlace GSettings/CMakeLists.txt \
+        --replace-fail "\''${CMAKE_INSTALL_LIBDIR}/qt\''${QT_VERSION_MAJOR}/qml" '${placeholder "out"}/${qtbase.qtQmlPrefix}'
+    '';
 
-    substituteInPlace GSettings/gsettings-qt.pro \
-      --replace '$$[QT_INSTALL_QML]' "$out/$qtQmlPrefix" \
-      --replace '$$[QT_INSTALL_BINS]/qmlplugindump' "qmlplugindump"
+  preBuild =
+    # For qmlplugindump
+    ''
+      export QT_PLUGIN_PATH=${lib.getBin qtbase}/${qtbase.qtPluginPrefix}
+    '';
 
-    substituteInPlace src/gsettings-qt.pro \
-      --replace '$$[QT_INSTALL_LIBS]' "$out/lib" \
-      --replace '$$[QT_INSTALL_HEADERS]' "$out/include"
-  '';
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_QT6" (lib.strings.versionAtLeast qtbase.version "6"))
+    (lib.cmakeBool "ENABLE_WERROR" true)
+  ];
 
-  preInstall = ''
-    # do not install tests
-    for f in tests/Makefile{,.cpptest}; do
-      substituteInPlace $f \
-        --replace "install: install_target" "install: "
-    done
-  '';
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   postInstall =
-    # QMake-generated pkg-config files, hence fixes being done here
+    # *Something* is going wrong when the module path doesn't include the version
+    # https://gitlab.com/ubports/development/core/gsettings-qt/-/merge_requests/7#note_2952471601
     ''
-      substituteInPlace $out/lib/pkgconfig/gsettings-qt.pc \
-        --replace-fail 'prefix=${lib.getDev qtbase}' 'prefix=${placeholder "out"}' \
-        --replace-fail 'includedir=${placeholder "out"}' 'includedir=${placeholder "dev"}'
+      mv -v $out/${qtbase.qtQmlPrefix}/GSettings $out/${qtbase.qtQmlPrefix}/GSettings.1.0
     '';
 
   passthru = {
