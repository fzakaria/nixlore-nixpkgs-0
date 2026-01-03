From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/23] gammaray: move to by-name, modernize
Date: Sat, 03 Jan 2026 01:41:45 +0000
Message-ID: <476463.patch.0c9f462c26f4@nixpkgs.nixlore.dev>
In-Reply-To: <476463@nixpkgs.nixlore.dev>
References: <476463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476463/commits/0c9f462c26f494d23ea1a64287da7578d5de3cb6
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gammaray/package.nix        | 62 ++++++++++++++++++
 pkgs/development/tools/gammaray/default.nix | 72 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 62 insertions(+), 74 deletions(-)
 create mode 100644 pkgs/by-name/ga/gammaray/package.nix
 delete mode 100644 pkgs/development/tools/gammaray/default.nix

diff --git a/pkgs/by-name/ga/gammaray/package.nix b/pkgs/by-name/ga/gammaray/package.nix
new file mode 100644
index 000000000000..5164adb54c2c
--- /dev/null
+++ b/pkgs/by-name/ga/gammaray/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  qt6,
+  kdePackages,
+  wayland,
+  elfutils,
+  libbfd,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gammaray";
+  version = "3.3.1";
+
+  src = fetchFromGitHub {
+    owner = "KDAB";
+    repo = finalAttrs.pname;
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CJKb7H77PjPwCGW4fqLSJw1mhSweuFYlDE/7RyVDcT0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt6.qttools
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtwayland
+    qt6.qtsvg
+    qt6.qt3d
+    qt6.qtdeclarative
+    qt6.qtconnectivity
+    qt6.qtlocation
+    qt6.qtscxml
+    qt6.qtwebengine
+    kdePackages.kcoreaddons
+    wayland
+    elfutils
+    libbfd
+  ];
+
+  cmakeFlags = [
+    # FIXME: build failed when enable BUILD_DOCS with qtwayland in buildInputs
+    "-DGAMMARAY_BUILD_DOCS=OFF"
+  ];
+
+  meta = {
+    description = "Software introspection tool for Qt applications developed by KDAB";
+    homepage = "https://github.com/KDAB/GammaRay";
+    changelog = "https://github.com/KDAB/GammaRay/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ wineee ];
+    mainProgram = "gammaray";
+  };
+})
diff --git a/pkgs/development/tools/gammaray/default.nix b/pkgs/development/tools/gammaray/default.nix
deleted file mode 100644
index 79cf10a11395..000000000000
--- a/pkgs/development/tools/gammaray/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  qttools,
-  wrapQtAppsHook,
-  qtbase,
-  qtwayland,
-  qtsvg,
-  qt3d,
-  qtdeclarative,
-  qtconnectivity,
-  qtlocation,
-  qtscxml,
-  qtwebengine,
-  kdePackages,
-  wayland,
-  elfutils,
-  libbfd,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gammaray";
-  version = "3.3.1";
-
-  src = fetchFromGitHub {
-    owner = "KDAB";
-    repo = pname;
-    tag = "v${version}";
-    hash = "sha256-CJKb7H77PjPwCGW4fqLSJw1mhSweuFYlDE/7RyVDcT0=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    qttools
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    qtwayland
-    qtsvg
-    qt3d
-    qtdeclarative
-    qtconnectivity
-    qtlocation
-    qtscxml
-    qtwebengine
-    kdePackages.kcoreaddons
-    wayland
-    elfutils
-    libbfd
-  ];
-
-  cmakeFlags = [
-    # FIXME: build failed when enable BUILD_DOCS with qtwayland in buildInputs
-    "-DGAMMARAY_BUILD_DOCS=OFF"
-  ];
-
-  meta = {
-    description = "Software introspection tool for Qt applications developed by KDAB";
-    homepage = "https://github.com/KDAB/GammaRay";
-    changelog = "https://github.com/KDAB/GammaRay/releases/tag/${src.tag}";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ wineee ];
-    mainProgram = "gammaray";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab1283ab50c5..095f16d10bb1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1516,8 +1516,6 @@ with pkgs;
 
   fluffychat-web = fluffychat.override { targetFlutterPlatform = "web"; };
 
-  gammaray = qt6Packages.callPackage ../development/tools/gammaray { };
-
   gams = callPackage ../tools/misc/gams (config.gams or { });
 
   gancioPlugins = recurseIntoAttrs (callPackage ../by-name/ga/gancio/plugins.nix { });
