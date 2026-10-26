From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {lomiri,lomiri-qt6}.biometryd: 0.4.0 -> 0.4.1
Date: Mon, 26 Oct 2026 16:41:05 +0000
Message-ID: <579297.patch.8f80c85d12ee@nixpkgs.nixlore.dev>
In-Reply-To: <579297@nixpkgs.nixlore.dev>
References: <579297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579297/commits/8f80c85d12ee55d6a55a30e7dce77c796dd0ab18
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lomiri/services/biometryd/default.nix     | 72 +++++++++++--------
 1 file changed, 42 insertions(+), 30 deletions(-)

diff --git a/pkgs/desktops/lomiri/services/biometryd/default.nix b/pkgs/desktops/lomiri/services/biometryd/default.nix
index 038449c6dc78..18017c6ef19d 100644
--- a/pkgs/desktops/lomiri/services/biometryd/default.nix
+++ b/pkgs/desktops/lomiri/services/biometryd/default.nix
@@ -13,6 +13,8 @@
   gtest,
   libapparmor,
   libelf,
+  libgbinder,
+  libglibutil,
   nlohmann_json,
   pkg-config,
   process-cpp,
@@ -30,13 +32,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "biometryd";
-  version = "0.4.0";
+  version = "0.4.1";
 
   src = fetchFromGitLab {
     owner = "ubports";
     repo = "development/core/biometryd";
     rev = finalAttrs.version;
-    hash = "sha256-3igUyiTI47I0lf5byypmHLigyopgEQQUYURiCb6HFeg=";
+    hash = "sha256-TVv8uow52UcZzgAZa0+dn32FIjrw/m5LgvUJLfm+wbQ=";
   };
 
   outputs = [
@@ -45,44 +47,51 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   patches = [
-    # Remove when version > 0.4.0
+    # Remove when version > 0.4.1
     (fetchpatch {
-      name = "0001-biometryd-Fix-compatibility-with-Boost-1.87.patch";
-      url = "https://gitlab.com/ubports/development/core/biometryd/-/commit/8def6dfb18ee56971f0f64e3622af2a5a39ab0f6.patch";
-      hash = "sha256-PddZRML4Gc+s4aNeOyZwJJjmPSixMGFVFNcrO9dNDSI=";
-    })
-
-    # Remove when version > 0.4.0
-    (fetchpatch {
-      name = "0002-biometryd-Fix-compatibility-with-gtest-1.18.patch";
-      url = "https://gitlab.com/ubports/development/core/biometryd/-/commit/1445ea904b192fbdd9f2aa20c8ee1eeb61f2ad1d.patch";
-      hash = "sha256-yKcbvJ9BTudOuN+R4eWmltH/fnjRV+4H2deIiNlVS8A=";
+      name = "0001-biometryd-tests-Fix-wrong-error-checking-with-aa_getcon.patch";
+      url = "https://gitlab.com/ubports/development/core/biometryd/-/commit/0a99a2187b9d8a2e0ebef251c13aacce49916a58.patch";
+      hash = "sha256-saO6ChhtTowfYnBCcOXg8B31llKFxNjWp+/mlT4PEDM=";
     })
   ];
 
   postPatch = ''
-    # Substitute systemd's prefix in pkg-config call
-    substituteInPlace data/CMakeLists.txt \
-      --replace-fail 'pkg_get_variable(SYSTEMD_SYSTEM_UNIT_DIR systemd systemdsystemunitdir)' 'pkg_get_variable(SYSTEMD_SYSTEM_UNIT_DIR systemd systemdsystemunitdir DEFINE_VARIABLES prefix=''${CMAKE_INSTALL_PREFIX})'
-
     substituteInPlace src/biometry/qml/Biometryd/CMakeLists.txt \
-      --replace-fail "\''${CMAKE_INSTALL_FULL_LIBDIR}/qt\''${QT_VERSION_MAJOR}/qml" "\''${CMAKE_INSTALL_PREFIX}/${qtbase.qtQmlPrefix}"
-
-    # For our automatic pkg-config output patcher to work, prefix must be used here
+      --replace-fail \
+        "\''${CMAKE_INSTALL_FULL_LIBDIR}/qt\''${QT_VERSION_MAJOR}/qml" \
+        "\''${CMAKE_INSTALL_PREFIX}/${qtbase.qtQmlPrefix}" \
+      --replace-fail \
+        "\''${CMAKE_INSTALL_LIBDIR}/qt\''${QT_VERSION_MAJOR}/qml" \
+        "\''${CMAKE_INSTALL_PREFIX}/${qtbase.qtQmlPrefix}"
+  ''
+  # Substitute systemd's prefix in pkg-config call
+  + ''
+    substituteInPlace data/CMakeLists.txt \
+      --replace-fail \
+        'pkg_get_variable(SYSTEMD_SYSTEM_UNIT_DIR systemd systemdsystemunitdir)' \
+        'pkg_get_variable(SYSTEMD_SYSTEM_UNIT_DIR systemd systemdsystemunitdir DEFINE_VARIABLES prefix=''${CMAKE_INSTALL_PREFIX})'
+  ''
+  # For our automatic pkg-config output patcher to work, prefix must be used here
+  + ''
     substituteInPlace data/biometryd.pc.in \
       --replace-fail 'libdir=''${exec_prefix}' 'libdir=''${prefix}' \
-      --replace-fail 'includedir=''${exec_prefix}' 'includedir=''${prefix}' \
-
-    # Suffix our QML2_IMPORT_PATH
+      --replace-fail 'includedir=''${exec_prefix}' 'includedir=''${prefix}'
+  ''
+  # Suffix our QML2_IMPORT_PATH
+  + ''
     substituteInPlace tests/CMakeLists.txt \
       --replace-fail \
         'QML2_IMPORT_PATH=''${CMAKE_BINARY_DIR}/src/biometry/qml;' \
         'QML2_IMPORT_PATH=''${CMAKE_BINARY_DIR}/src/biometry/qml:${qtQmlPaths};'
   ''
   + lib.optionalString (!finalAttrs.finalPackage.doCheck) ''
-    sed -i -e '/add_subdirectory(tests)/d' CMakeLists.txt
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        'add_subdirectory(tests)' \
+        'message (STATUS "Skipping tests")'
   '';
 
+  __structuredAttrs = true;
   strictDeps = true;
 
   nativeBuildInputs = [
@@ -99,6 +108,8 @@ stdenv.mkDerivation (finalAttrs: {
     dbus-cpp
     libapparmor
     libelf
+    libgbinder
+    libglibutil
     nlohmann_json
     process-cpp
     properties-cpp
@@ -114,15 +125,16 @@ stdenv.mkDerivation (finalAttrs: {
   dontWrapQtApps = true;
 
   cmakeFlags = [
-    (lib.cmakeBool "ENABLE_QT6" withQt6)
-    (lib.cmakeBool "ENABLE_WERROR" true)
-    (lib.cmakeBool "WITH_HYBRIS" false)
+    (lib.strings.cmakeBool "ENABLE_QT6" withQt6)
+    (lib.strings.cmakeBool "ENABLE_WERROR" true)
+    (lib.strings.cmakeBool "WITH_GBINDER" true)
   ];
 
-  preBuild = ''
+  preBuild =
     # Generating plugins.qmltypes (also used in checkPhase?)
-    export QT_PLUGIN_PATH=${listToQtVar qtbase.qtPluginPrefix [ qtbase ]}
-  '';
+    ''
+      export QT_PLUGIN_PATH=${listToQtVar qtbase.qtPluginPrefix [ qtbase ]}
+    '';
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
