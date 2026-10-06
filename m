From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mkcal: 0.7.33 -> 0.7.33-unstable-2026-05-25, switch to Qt6
Date: Tue, 06 Oct 2026 17:47:58 +0000
Message-ID: <570955.patch.3ca08e406ca6@nixpkgs.nixlore.dev>
In-Reply-To: <570955@nixpkgs.nixlore.dev>
References: <570955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570955/commits/3ca08e406ca6277a5438208777099c2ca1643d5c
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mkcal/package.nix | 44 +++++++++++++++++++------------
 1 file changed, 27 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/mk/mkcal/package.nix b/pkgs/by-name/mk/mkcal/package.nix
index 374026ed1388..e5db3812086f 100644
--- a/pkgs/by-name/mk/mkcal/package.nix
+++ b/pkgs/by-name/mk/mkcal/package.nix
@@ -2,28 +2,30 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  gitUpdater,
+  makeFontsConf,
+  unstableGitUpdater,
   testers,
   cmake,
+  ctestCheckHook,
   doxygen,
   kdePackages,
   graphviz,
-  libsForQt5,
+  qt6Packages,
   perl,
   pkg-config,
   tzdata,
-  ctestCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mkcal";
-  version = "0.7.33";
+  version = "0.7.33-unstable-2026-05-25";
 
   src = fetchFromGitHub {
     owner = "sailfishos";
     repo = "mkcal";
-    tag = finalAttrs.version;
-    hash = "sha256-ayWzK69iWE2z7hHiEZ7oKLXkDmH+ZFRaaMRJhHVAbl0=";
+    rev = "f53e4ade3debb20e3273df0a6a0b3e4b492ddc29";
+    hash = "sha256-U3lqsQO+b6yci4q6jze+W4tw/LA/g+hr03lzkniL5b4=";
   };
 
   outputs = [
@@ -44,23 +46,28 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    kdePackages.extra-cmake-modules
     doxygen
     graphviz
     perl
     pkg-config
+    writableTmpDirAsHomeHook
   ]
-  ++ (with libsForQt5; [
+  #++ (with kdePackages; [
+  #  kdePackages.extra-cmake-modules
+  #])
+  ++ (with qt6Packages; [
     wrapQtAppsHook
   ]);
 
-  buildInputs = with libsForQt5; [
-    kdePackages.extra-cmake-modules
-    __internalKF5.kcalendarcore
+  buildInputs = (with kdePackages; [
+    extra-cmake-modules
+    kcalendarcore
+  ])
+  ++ (with qt6Packages; [
     qtbase
-    qtpim
+    #qtpim
     timed
-  ];
+  ]);
 
   nativeCheckInputs = [
     tzdata
@@ -68,12 +75,15 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
+    (lib.cmakeBool "BUILD_DOCUMENTATION" true)
     (lib.cmakeBool "BUILD_PLUGINS" false)
     (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "ENABLE_QT6" true)
     (lib.cmakeBool "INSTALL_TESTS" false)
-    (lib.cmakeBool "BUILD_DOCUMENTATION" true)
   ];
 
+  env.FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ ]; };
+
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   disabledTests = [
     # Test expects to be passed a real, already existing database to test migrations. We don't have one
@@ -90,11 +100,11 @@ stdenv.mkDerivation (finalAttrs: {
   preCheck = ''
     export HOME=$TMP
     export QT_QPA_PLATFORM=minimal
-    export QT_PLUGIN_PATH=${lib.getBin libsForQt5.qtbase}/${libsForQt5.qtbase.qtPluginPrefix}
+    export QT_PLUGIN_PATH=${lib.getBin qt6Packages.qtbase}/${qt6Packages.qtbase.qtPluginPrefix}
   '';
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = unstableGitUpdater { };
     tests.pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
       # version field doesn't exactly match current version
@@ -110,7 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
     teams = [ lib.teams.lomiri ];
     platforms = lib.platforms.linux;
     pkgConfigModules = [
-      "libmkcal-qt5"
+      "libmkcal-qt6"
     ];
   };
 })
