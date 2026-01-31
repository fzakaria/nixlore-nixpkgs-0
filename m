From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] pineapple-pictures: move to by-name
Date: Sat, 31 Jan 2026 21:26:38 +0000
Message-ID: <485734.patch.9b36dd56390d@nixpkgs.nixlore.dev>
In-Reply-To: <485734@nixpkgs.nixlore.dev>
References: <485734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485734/commits/9b36dd56390dd9dc79372397aea6567a95ebda7c
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/pineapple-pictures/default.nix   | 44 -------------------
 .../by-name/pi/pineapple-pictures/package.nix | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 44 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/applications/graphics/pineapple-pictures/default.nix
 create mode 100644 pkgs/by-name/pi/pineapple-pictures/package.nix

diff --git a/pkgs/applications/graphics/pineapple-pictures/default.nix b/pkgs/applications/graphics/pineapple-pictures/default.nix
deleted file mode 100644
index 14fbe2072721..000000000000
--- a/pkgs/applications/graphics/pineapple-pictures/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  qt6Packages,
-  exiv2,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pineapple-pictures";
-  version = "1.3.0";
-
-  src = fetchFromGitHub {
-    owner = "BLumia";
-    repo = "pineapple-pictures";
-    rev = finalAttrs.version;
-    hash = "sha256-Ek+/ZV0bagh+V7+3z1cZIqGRWsgY2oZSzqvvfuKpggU=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    qt6Packages.qttools
-    qt6Packages.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qt6Packages.qtsvg
-    exiv2
-  ];
-
-  cmakeFlags = [
-    "-DPREFER_QT_5=OFF"
-  ];
-
-  meta = {
-    description = "Homebrew lightweight image viewer";
-    homepage = "https://github.com/BLumia/pineapple-pictures";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    mainProgram = "ppic";
-    maintainers = with lib.maintainers; [ wineee ];
-  };
-})
diff --git a/pkgs/by-name/pi/pineapple-pictures/package.nix b/pkgs/by-name/pi/pineapple-pictures/package.nix
new file mode 100644
index 000000000000..0b8e543982aa
--- /dev/null
+++ b/pkgs/by-name/pi/pineapple-pictures/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+  exiv2,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pineapple-pictures";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "BLumia";
+    repo = "pineapple-pictures";
+    rev = finalAttrs.version;
+    hash = "sha256-Ek+/ZV0bagh+V7+3z1cZIqGRWsgY2oZSzqvvfuKpggU=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt6.qttools
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtsvg
+    exiv2
+  ];
+
+  cmakeFlags = [
+    "-DPREFER_QT_5=OFF"
+  ];
+
+  meta = {
+    description = "Homebrew lightweight image viewer";
+    homepage = "https://github.com/BLumia/pineapple-pictures";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "ppic";
+    maintainers = with lib.maintainers; [ wineee ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7e70df983dd2..e401cc20301e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10729,8 +10729,6 @@ with pkgs;
 
   inherit (pidginPackages) pidgin;
 
-  pineapple-pictures = qt6Packages.callPackage ../applications/graphics/pineapple-pictures { };
-
   plex-mpv-shim = python3Packages.callPackage ../applications/video/plex-mpv-shim { };
 
   plover = recurseIntoAttrs (libsForQt5.callPackage ../applications/misc/plover { });
