From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] kde-rounded-corners: move to by-name/
Date: Sat, 06 Dec 2025 02:25:45 +0000
Message-ID: <468303.patch.699aef5feaeb@nixpkgs.nixlore.dev>
In-Reply-To: <468303@nixpkgs.nixlore.dev>
References: <468303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468303/commits/699aef5feaebaae5adae5e19914b765f20835acd
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kd/kde-rounded-corners/package.nix        | 49 +++++++++++++++++
 .../kde-rounded-corners/default.nix           | 53 -------------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 49 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/kd/kde-rounded-corners/package.nix
 delete mode 100644 pkgs/data/themes/kwin-decorations/kde-rounded-corners/default.nix

diff --git a/pkgs/by-name/kd/kde-rounded-corners/package.nix b/pkgs/by-name/kd/kde-rounded-corners/package.nix
new file mode 100644
index 000000000000..51849df7a489
--- /dev/null
+++ b/pkgs/by-name/kd/kde-rounded-corners/package.nix
@@ -0,0 +1,49 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch2,
+  cmake,
+  kdePackages,
+  libepoxy,
+  libxcb,
+  lib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "kde-rounded-corners";
+  version = "0.8.5";
+
+  src = fetchFromGitHub {
+    owner = "matinlotfali";
+    repo = "KDE-Rounded-Corners";
+    rev = "v${version}";
+    hash = "sha256-ef63PVG0JOHY4zyq5M5oAAcxtfhm1XOvpsxgSeXvgDo=";
+  };
+
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/matinlotfali/KDE-Rounded-Corners/commit/5d63212e65ed06ca65a2a7f0ad2436045b839ddd.patch";
+      hash = "sha256-wfjxMKRmJu3gflldNvWLghw5oFyyxY2ml1lsl/TVzxI=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+    kdePackages.wrapQtAppsHook
+  ];
+  buildInputs = [
+    kdePackages.kcmutils
+    kdePackages.kwin
+    libepoxy
+    libxcb
+    kdePackages.qtbase
+  ];
+
+  meta = with lib; {
+    description = "Rounds the corners of your windows";
+    homepage = "https://github.com/matinlotfali/KDE-Rounded-Corners";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ devusb ];
+  };
+}
diff --git a/pkgs/data/themes/kwin-decorations/kde-rounded-corners/default.nix b/pkgs/data/themes/kwin-decorations/kde-rounded-corners/default.nix
deleted file mode 100644
index f90fa9a68697..000000000000
--- a/pkgs/data/themes/kwin-decorations/kde-rounded-corners/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch2,
-  cmake,
-  extra-cmake-modules,
-  wrapQtAppsHook,
-  qtbase,
-  kwin,
-  kcmutils,
-  libepoxy,
-  libxcb,
-  lib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "kde-rounded-corners";
-  version = "0.8.5";
-
-  src = fetchFromGitHub {
-    owner = "matinlotfali";
-    repo = "KDE-Rounded-Corners";
-    rev = "v${version}";
-    hash = "sha256-ef63PVG0JOHY4zyq5M5oAAcxtfhm1XOvpsxgSeXvgDo=";
-  };
-
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/matinlotfali/KDE-Rounded-Corners/commit/5d63212e65ed06ca65a2a7f0ad2436045b839ddd.patch";
-      hash = "sha256-wfjxMKRmJu3gflldNvWLghw5oFyyxY2ml1lsl/TVzxI=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    kcmutils
-    kwin
-    libepoxy
-    libxcb
-    qtbase
-  ];
-
-  meta = with lib; {
-    description = "Rounds the corners of your windows";
-    homepage = "https://github.com/matinlotfali/KDE-Rounded-Corners";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ devusb ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2dedc625a731..2798ca448750 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10365,10 +10365,6 @@ with pkgs;
   */
   inherit (callPackage ../data/json-schema/default.nix { }) jsonSchemaCatalogs;
 
-  kde-rounded-corners =
-    kdePackages.callPackage ../data/themes/kwin-decorations/kde-rounded-corners
-      { };
-
   inherit (callPackages ../data/fonts/liberation-fonts { })
     liberation_ttf_v1
     liberation_ttf_v2
