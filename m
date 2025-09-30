From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] soqt: migrate to qt6 and pkgs/by-name
Date: Tue, 30 Sep 2025 03:55:03 +0000
Message-ID: <447375.patch.dc44762f4cd4@nixpkgs.nixlore.dev>
In-Reply-To: <447375@nixpkgs.nixlore.dev>
References: <447375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447375/commits/dc44762f4cd427ebd8fe75466c4f070f8f417331
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soqt/package.nix            | 53 +++++++++++++++++++++
 pkgs/development/libraries/soqt/default.nix | 50 -------------------
 pkgs/top-level/python-packages.nix          |  4 +-
 pkgs/top-level/qt5-packages.nix             |  2 -
 4 files changed, 54 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/so/soqt/package.nix
 delete mode 100644 pkgs/development/libraries/soqt/default.nix

diff --git a/pkgs/by-name/so/soqt/package.nix b/pkgs/by-name/so/soqt/package.nix
new file mode 100644
index 000000000000..6f9ff22fb1b9
--- /dev/null
+++ b/pkgs/by-name/so/soqt/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  coin3d,
+  qt6,
+  testers,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "soqt";
+  version = "1.6.4";
+
+  src = fetchFromGitHub {
+    owner = "coin3d";
+    repo = "soqt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-H904mFfrELjB6ZVhypaKJd+pu5y+aVV4foryrsN7IqE=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  propagatedBuildInputs = [
+    coin3d
+    qt6.qtbase
+  ];
+
+  dontWrapQtApps = true;
+
+  passthru = {
+    tests = {
+      cmake-config = testers.hasCmakeConfigModules {
+        moduleNames = [ "soqt" ];
+        package = finalAttrs.finalPackage;
+        nativeBuildInputs = [ qt6.wrapQtAppsHook ];
+      };
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    homepage = "https://github.com/coin3d/soqt";
+    license = lib.licenses.bsd3;
+    description = "Glue between Coin high-level 3D visualization library and Qt";
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/libraries/soqt/default.nix b/pkgs/development/libraries/soqt/default.nix
deleted file mode 100644
index fd77508db80b..000000000000
--- a/pkgs/development/libraries/soqt/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  coin3d,
-  qtbase,
-  testers,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "soqt";
-  version = "1.6.4";
-
-  src = fetchFromGitHub {
-    owner = "coin3d";
-    repo = "soqt";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-H904mFfrELjB6ZVhypaKJd+pu5y+aVV4foryrsN7IqE=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  propagatedBuildInputs = [
-    coin3d
-    qtbase
-  ];
-
-  dontWrapQtApps = true;
-
-  passthru.tests = {
-    cmake-config = testers.hasCmakeConfigModules {
-      moduleNames = [ "soqt" ];
-      package = finalAttrs.finalPackage;
-      nativeBuildInputs = [ wrapQtAppsHook ];
-    };
-  };
-
-  meta = {
-    homepage = "https://github.com/coin3d/soqt";
-    license = lib.licenses.bsd3;
-    description = "Glue between Coin high-level 3D visualization library and Qt";
-    maintainers = with lib.maintainers; [ ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 58d4be23fc88..c149634fde82 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11848,9 +11848,7 @@ self: super: with self; {
 
   piqp = callPackage ../development/python-modules/piqp { };
 
-  pivy = callPackage ../development/python-modules/pivy {
-    inherit (pkgs.libsForQt5) soqt;
-  };
+  pivy = callPackage ../development/python-modules/pivy { };
 
   pixcat = callPackage ../development/python-modules/pixcat { };
 
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 6fbf6cfd6db0..c70f900e794b 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -215,8 +215,6 @@ makeScopeWithSplicing' {
           callPackage ../development/libraries/sailfish-access-control-plugin
             { };
 
-        soqt = callPackage ../development/libraries/soqt { };
-
         telepathy = callPackage ../development/libraries/telepathy/qt { };
 
         qtwebkit-plugins = callPackage ../development/libraries/qtwebkit-plugins { };
