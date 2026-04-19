From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] fcitx5-skk: migrate to by-name
Date: Sun, 19 Apr 2026 14:21:34 +0000
Message-ID: <511403.patch.1a3254adb151@nixpkgs.nixlore.dev>
In-Reply-To: <511403@nixpkgs.nixlore.dev>
References: <511403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511403/commits/1a3254adb1519026907873df795e9a650d649f46
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-skk/package.nix        | 57 ++++++++++++++++++
 pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix | 58 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 57 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/by-name/fc/fcitx5-skk/package.nix
 delete mode 100644 pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix

diff --git a/pkgs/by-name/fc/fcitx5-skk/package.nix b/pkgs/by-name/fc/fcitx5-skk/package.nix
new file mode 100644
index 000000000000..0ca5aff65de9
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-skk/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  extra-cmake-modules,
+  gettext,
+  fcitx5,
+  qt6Packages,
+  libskk,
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
+    extra-cmake-modules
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
+    qt6Packages.qtbase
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
index 931da19219ca..000000000000
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  cmake,
-  extra-cmake-modules,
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
-    extra-cmake-modules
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
index 18483dba732e..c5e3b1dd807b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2258,8 +2258,6 @@ with pkgs;
 
   chewing-editor = libsForQt5.callPackage ../applications/misc/chewing-editor { };
 
-  fcitx5-skk = qt6Packages.callPackage ../tools/inputmethods/fcitx5/fcitx5-skk.nix { };
-
   fcitx5-anthy = callPackage ../tools/inputmethods/fcitx5/fcitx5-anthy.nix { };
 
   fcitx5-chewing = callPackage ../tools/inputmethods/fcitx5/fcitx5-chewing.nix { };
