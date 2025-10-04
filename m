From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] skrooge: migrate to by-name
Date: Sat, 04 Oct 2025 16:24:58 +0000
Message-ID: <448571.patch.56c1eb11d813@nixpkgs.nixlore.dev>
In-Reply-To: <448571@nixpkgs.nixlore.dev>
References: <448571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448571/commits/56c1eb11d81369876581cc3945019bb4292ed432
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/skrooge/default.nix | 89 --------------------
 pkgs/by-name/sk/skrooge/package.nix          | 71 ++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 71 insertions(+), 91 deletions(-)
 delete mode 100644 pkgs/applications/office/skrooge/default.nix
 create mode 100644 pkgs/by-name/sk/skrooge/package.nix

diff --git a/pkgs/applications/office/skrooge/default.nix b/pkgs/applications/office/skrooge/default.nix
deleted file mode 100644
index 884f2ff7bc77..000000000000
--- a/pkgs/applications/office/skrooge/default.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  cmake,
-  extra-cmake-modules,
-  pkg-config,
-  qtbase,
-  wrapQtAppsHook,
-  qtwebengine,
-  grantlee,
-  kxmlgui,
-  kwallet,
-  kparts,
-  kdoctools,
-  kjobwidgets,
-  kiconthemes,
-  knewstuff,
-  sqlcipher,
-  qca,
-  plasma-activities,
-  karchive,
-  kguiaddons,
-  knotifyconfig,
-  krunner,
-  ktexttemplate,
-  kwindowsystem,
-  libofx,
-  shared-mime-info,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "skrooge";
-  version = "25.4.0";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/skrooge/skrooge-${version}.tar.xz";
-    hash = "sha256-HNui/SjCN9LWxUxHDae59n5qPIwYWHX1uFSlVnwBlL8=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    kdoctools
-    pkg-config
-    shared-mime-info
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    qtwebengine
-    grantlee
-    kxmlgui
-    kwallet
-    kparts
-    kjobwidgets
-    kiconthemes
-    knewstuff
-    sqlcipher
-    qca
-    plasma-activities
-    karchive
-    kguiaddons
-    knotifyconfig
-    krunner
-    ktexttemplate
-    kwindowsystem
-    libofx
-  ];
-
-  cmakeFlags = [
-    "-DQT_MAJOR_VERSION=6"
-    # SKG_DESIGNER must be used to generate the needed library for QtDesigner.
-    # This is needed ONLY for developers. So NOT NEEDED for end user.
-    # Source: https://forum.kde.org/viewtopic.php?f=210&t=143375#p393675
-    "-DSKG_DESIGNER=OFF"
-    "-DSKG_WEBENGINE=ON"
-    "-DSKG_WEBKIT=OFF"
-    "-DBUILD_TESTS=ON"
-  ];
-
-  meta = with lib; {
-    description = "Personal finances manager, powered by KDE";
-    license = with licenses; [ gpl3 ];
-    maintainers = with maintainers; [ joko ];
-    homepage = "https://skrooge.org/";
-  };
-}
diff --git a/pkgs/by-name/sk/skrooge/package.nix b/pkgs/by-name/sk/skrooge/package.nix
new file mode 100644
index 000000000000..6bd4487b1531
--- /dev/null
+++ b/pkgs/by-name/sk/skrooge/package.nix
@@ -0,0 +1,71 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  cmake,
+  pkg-config,
+  grantlee,
+  sqlcipher,
+  libofx,
+  shared-mime-info,
+  kdePackages,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "skrooge";
+  version = "25.4.0";
+
+  src = fetchurl {
+    url = "mirror://kde/stable/skrooge/skrooge-${version}.tar.xz";
+    hash = "sha256-HNui/SjCN9LWxUxHDae59n5qPIwYWHX1uFSlVnwBlL8=";
+  };
+
+  nativeBuildInputs = with kdePackages; [
+    cmake
+    extra-cmake-modules
+    kdoctools
+    pkg-config
+    shared-mime-info
+    wrapQtAppsHook
+  ];
+
+  buildInputs = with kdePackages; [
+    qtbase
+    qtwebengine
+    grantlee
+    kxmlgui
+    kwallet
+    kparts
+    kjobwidgets
+    kiconthemes
+    knewstuff
+    sqlcipher
+    qca
+    plasma-activities
+    karchive
+    kguiaddons
+    knotifyconfig
+    krunner
+    ktexttemplate
+    kwindowsystem
+    libofx
+  ];
+
+  cmakeFlags = [
+    "-DQT_MAJOR_VERSION=6"
+    # SKG_DESIGNER must be used to generate the needed library for QtDesigner.
+    # This is needed ONLY for developers. So NOT NEEDED for end user.
+    # Source: https://forum.kde.org/viewtopic.php?f=210&t=143375#p393675
+    "-DSKG_DESIGNER=OFF"
+    "-DSKG_WEBENGINE=ON"
+    "-DSKG_WEBKIT=OFF"
+    "-DBUILD_TESTS=ON"
+  ];
+
+  meta = with lib; {
+    description = "Personal finances manager, powered by KDE";
+    license = with licenses; [ gpl3 ];
+    maintainers = with maintainers; [ joko ];
+    homepage = "https://skrooge.org/";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 25ba47ff97ac..97e2ef853014 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12694,8 +12694,6 @@ with pkgs;
 
   super-slicer-latest = super-slicer.latest;
 
-  skrooge = kdePackages.callPackage ../applications/office/skrooge { };
-
   soci = callPackage ../development/libraries/soci { };
 
   socialscan = with python3.pkgs; toPythonApplication socialscan;
