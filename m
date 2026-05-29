From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-skk: migrate to pkgs/by-name
Date: Fri, 29 May 2026 09:40:16 +0000
Message-ID: <525508.patch.3cc2ded7e26a@nixpkgs.nixlore.dev>
In-Reply-To: <525508@nixpkgs.nixlore.dev>
References: <525508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525508/commits/3cc2ded7e26a377c9cf15df30df15735ac89bd5b
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-skk/package.nix        | 58 +++++++++++++++++++
 pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix | 58 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/qt6-packages.nix               |  2 +-
 4 files changed, 59 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/fc/fcitx5-skk/package.nix
 delete mode 100644 pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix

diff --git a/pkgs/by-name/fc/fcitx5-skk/package.nix b/pkgs/by-name/fc/fcitx5-skk/package.nix
new file mode 100644
index 000000000000..32b7c95e56e3
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-skk/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  kdePackages,
+  gettext,
+  fcitx5,
+  libskk,
+  qt6,
+  qt6Packages,
+  skkDictionaries,
+  enableQt ? false,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fcitx5-skk";
+  version = "5.1.10";
+
+  src = fetchFromGitHub {
+    owner = "fcitx";
+    repo = pname;
+    rev = version;
+    hash = "sha256-4ApXom3SDwlT55lj0q3u5wBmKRGAzJCvpx1H30z3Ubo=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+    gettext
+    pkg-config
+  ];
+
+  buildInputs = [
+    fcitx5
+    libskk
+  ]
+  ++ lib.optionals enableQt [
+    qt6Packages.fcitx5-qt
+    qt6.qtbase
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_QT" enableQt)
+    "-DSKK_PATH=${skkDictionaries.l}/share/skk"
+  ];
+
+  dontWrapQtApps = true;
+
+  meta = {
+    description = "Input method engine for Fcitx5, which uses libskk as its backend";
+    homepage = "https://github.com/fcitx/fcitx5-skk";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ wattmto ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix
deleted file mode 100644
index 0bf72df3c504..000000000000
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  cmake,
-  kdePackages,
-  gettext,
-  fcitx5,
-  fcitx5-qt,
-  libskk,
-  qtbase,
-  skkDictionaries,
-  enableQt ? false,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fcitx5-skk";
-  version = "5.1.10";
-
-  src = fetchFromGitHub {
-    owner = "fcitx";
-    repo = pname;
-    rev = version;
-    hash = "sha256-4ApXom3SDwlT55lj0q3u5wBmKRGAzJCvpx1H30z3Ubo=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    kdePackages.extra-cmake-modules
-    gettext
-    pkg-config
-  ];
-
-  buildInputs = [
-    fcitx5
-    libskk
-  ]
-  ++ lib.optionals enableQt [
-    fcitx5-qt
-    qtbase
-  ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "ENABLE_QT" enableQt)
-    "-DSKK_PATH=${skkDictionaries.l}/share/skk"
-  ];
-
-  dontWrapQtApps = true;
-
-  meta = {
-    description = "Input method engine for Fcitx5, which uses libskk as its backend";
-    homepage = "https://github.com/fcitx/fcitx5-skk";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ wattmto ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d0e11e21108..50e5fab8162c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2217,8 +2217,6 @@ with pkgs;
 
   Fabric = with python3Packages; toPythonApplication fabric;
 
-  fcitx5-skk = qt6Packages.callPackage ../tools/inputmethods/fcitx5/fcitx5-skk.nix { };
-
   fcitx5-lua = callPackage ../tools/inputmethods/fcitx5/fcitx5-lua.nix { lua = lua5_3; };
 
   flannel = callPackage ../tools/networking/flannel { };
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index d17adae73183..85e7bc2b9d16 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -53,7 +53,7 @@ makeScopeWithSplicing' {
 
       fcitx5-qt = callPackage ../tools/inputmethods/fcitx5/fcitx5-qt.nix { };
 
-      fcitx5-skk-qt = callPackage ../tools/inputmethods/fcitx5/fcitx5-skk.nix { enableQt = true; };
+      fcitx5-skk-qt = pkgs.fcitx5-skk.override { enableQt = true; };
 
       fcitx5-unikey = callPackage ../tools/inputmethods/fcitx5/fcitx5-unikey.nix { };
 
