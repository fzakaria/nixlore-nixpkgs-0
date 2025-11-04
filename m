From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] caneda: migrate to pkgs/by-name
Date: Tue, 04 Nov 2025 01:10:43 +0000
Message-ID: <458303.patch.8f57530b0b43@nixpkgs.nixlore.dev>
In-Reply-To: <458303@nixpkgs.nixlore.dev>
References: <458303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458303/commits/8f57530b0b43dd38fcb2e5f0b24d983d3df8d92d
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/caneda/default.nix    | 47 ------------------
 pkgs/by-name/ca/caneda/package.nix            | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 48 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/applications/science/electronics/caneda/default.nix
 create mode 100644 pkgs/by-name/ca/caneda/package.nix

diff --git a/pkgs/applications/science/electronics/caneda/default.nix b/pkgs/applications/science/electronics/caneda/default.nix
deleted file mode 100644
index d7ed930cc88b..000000000000
--- a/pkgs/applications/science/electronics/caneda/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  qtbase,
-  qttools,
-  qtsvg,
-  qwt6_1,
-}:
-
-mkDerivation rec {
-  pname = "caneda";
-  version = "0.4.0";
-
-  src = fetchFromGitHub {
-    owner = "Caneda";
-    repo = "Caneda";
-    rev = version;
-    sha256 = "sha256-oE0cdOwufc7CHEFr3YU8stjg1hBGs4bemhXpNTCTpDQ=";
-  };
-
-  patches = [
-    (fetchpatch {
-      url = "https://sources.debian.org/data/main/c/caneda/0.4.0-2/debian/patches/fix_cmake_minimum_version.patch";
-      hash = "sha256-MRkCA0GWcI6yEo4Ej+F67k0iNG1JHeLNhH0Rbz1QWoA=";
-    })
-  ];
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    qtbase
-    qttools
-    qtsvg
-    qwt6_1
-  ];
-
-  meta = {
-    description = "Open source EDA software focused on easy of use and portability";
-    mainProgram = "caneda";
-    homepage = "http://caneda.org";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ magicquark ];
-    platforms = with lib.platforms; linux;
-  };
-}
diff --git a/pkgs/by-name/ca/caneda/package.nix b/pkgs/by-name/ca/caneda/package.nix
new file mode 100644
index 000000000000..284dd6e72fe8
--- /dev/null
+++ b/pkgs/by-name/ca/caneda/package.nix
@@ -0,0 +1,48 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "caneda";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "Caneda";
+    repo = "Caneda";
+    rev = version;
+    sha256 = "sha256-oE0cdOwufc7CHEFr3YU8stjg1hBGs4bemhXpNTCTpDQ=";
+  };
+
+  patches = [
+    (fetchpatch {
+      url = "https://sources.debian.org/data/main/c/caneda/0.4.0-2/debian/patches/fix_cmake_minimum_version.patch";
+      hash = "sha256-MRkCA0GWcI6yEo4Ej+F67k0iNG1JHeLNhH0Rbz1QWoA=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    libsForQt5.qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qttools
+    libsForQt5.qtsvg
+    libsForQt5.qwt6_1
+  ];
+
+  meta = {
+    description = "Open source EDA software focused on easy of use and portability";
+    mainProgram = "caneda";
+    homepage = "http://caneda.org";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ magicquark ];
+    platforms = with lib.platforms; linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c55ef11199c..0966d484e378 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13800,8 +13800,6 @@ with pkgs;
 
   eagle = libsForQt5.callPackage ../applications/science/electronics/eagle/eagle.nix { };
 
-  caneda = libsForQt5.callPackage ../applications/science/electronics/caneda { };
-
   degate = libsForQt5.callPackage ../applications/science/electronics/degate { };
 
   geda = callPackage ../applications/science/electronics/geda {
