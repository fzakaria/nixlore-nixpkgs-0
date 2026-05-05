From: =?utf-8?q?Andr=C3=A9_Kugland?= <kugland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subtitlecomposer: replace qt5/kf5 with qt6/kf6
Date: Tue, 05 May 2026 05:11:37 +0000
Message-ID: <516739.patch.2d13d81af1d7@nixpkgs.nixlore.dev>
In-Reply-To: <516739@nixpkgs.nixlore.dev>
References: <516739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516739/commits/2d13d81af1d75d78c77cc611e547412c32d86b60
X-GitHub-Login: kugland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/subtitlecomposer/package.nix | 57 ++++++++++++++++++--
 1 file changed, 54 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/subtitlecomposer/package.nix b/pkgs/by-name/su/subtitlecomposer/package.nix
index e725df5c9e34..e0b31cde699e 100644
--- a/pkgs/by-name/su/subtitlecomposer/package.nix
+++ b/pkgs/by-name/su/subtitlecomposer/package.nix
@@ -5,8 +5,10 @@
   extra-cmake-modules,
   ffmpeg_6,
   openal,
+  pocketsphinx,
   stdenv,
-  libsForQt5,
+  kdePackages,
+  qt6,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -21,16 +23,65 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-zGbI960NerlOEUvhOLm+lEJdbhj8VFUfm8pkOYGRcGw=";
   };
 
+  prePatch = ''
+    # Replace KF6 monolithic find_package with individual component finds
+    sed -i '/^find_package(KF\''${KF_MAJOR_VERSION}/,/WidgetsAddons)/c\
+if(KF_MAJOR_VERSION EQUAL 6)\n\
+	find_package(KF6Config REQUIRED)\n\
+	find_package(KF6ConfigWidgets REQUIRED)\n\
+	find_package(KF6CoreAddons REQUIRED)\n\
+	find_package(KF6I18n REQUIRED)\n\
+	find_package(KF6KIO REQUIRED)\n\
+	find_package(KF6XmlGui REQUIRED)\n\
+	find_package(KF6Sonnet REQUIRED)\n\
+	find_package(KF6Codecs REQUIRED)\n\
+	find_package(KF6TextWidgets REQUIRED)\n\
+	find_package(KF6WidgetsAddons REQUIRED)\n\
+else()\n\
+	find_package(KF\''${KF_MAJOR_VERSION} \''${KF_MIN_VERSION} REQUIRED COMPONENTS\n\
+		Config ConfigWidgets CoreAddons I18n KIO XmlGui\n\
+		Sonnet Codecs TextWidgets WidgetsAddons)\n\
+endif()' CMakeLists.txt
+
+    # Remove WidgetsPrivate from the linker target since it's not available in nixpkgs
+    perl -i -pe 's/Qt\$\{QT_MAJOR_VERSION\}::WidgetsPrivate\s+//g' src/CMakeLists.txt
+
+    # Explicitly add Qt6 private include directories since Qt6Gui_PRIVATE_INCLUDE_DIRS
+    # may not be populated by find_package in nixpkgs.
+    # Qt's private headers require two include levels:
+    #   include/QtGui/<ver>         (for <QtGui/private/...>)
+    #   include/QtGui/<ver>/QtGui   (for <private/...>)
+    # and similarly for QtCore and QtWidgets private headers.
+    QT_PRIVATE_BASE="${qt6.qtbase}/include"
+    for module in QtCore QtGui QtWidgets; do
+      QT_MOD_VER=$(ls -d "$QT_PRIVATE_BASE/$module"/*/ 2>/dev/null | head -1)
+      if [ -n "$QT_MOD_VER" ]; then
+        sed -i "1s|^|include_directories(\"$QT_MOD_VER\" \"$QT_MOD_VER$module\")\n|" src/CMakeLists.txt
+      fi
+    done
+  '';
+
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
-    libsForQt5.wrapQtAppsHook
+    kdePackages.wrapQtAppsHook
   ];
+
+  cmakeFlags = [
+    "-DQT_MAJOR_VERSION=6"
+    "-DCMAKE_PREFIX_PATH=${qt6.qtbase}:${qt6.qt5compat}:${kdePackages.extra-cmake-modules}/share/ECM"
+    "-DSC_WARN_ERRORS=OFF"
+    "-DCMAKE_BUILD_TYPE=Release"
+  ];
+
   buildInputs = [
     ffmpeg_6
     openal
+    pocketsphinx
+    qt6.qtbase
+    qt6.qt5compat
   ]
-  ++ (with libsForQt5; [
+  ++ (with kdePackages; [
     kcodecs
     kconfig
     kconfigwidgets
