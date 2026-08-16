From: "Guillaume Fournier" <me@guif.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qlcplus: 4.14.4 -> 5.2.2
Date: Sun, 16 Aug 2026 19:25:32 +0000
Message-ID: <553412.patch.3b7f343b4fae@nixpkgs.nixlore.dev>
In-Reply-To: <553412@nixpkgs.nixlore.dev>
References: <553412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553412/commits/3b7f343b4fae8b4c365032b0012d21a74f444b25
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md |  2 +
 pkgs/by-name/ql/qlcplus/package.nix  | 60 +++++++++++++++++-----------
 2 files changed, 39 insertions(+), 23 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 1645b739c913..60e60c33e4a2 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -296,6 +296,8 @@
 
 - `electrs` has been updated to 0.12.0 introducing new index format which requires reindexing! It also uses new bitcoind REST API endpoints (bitcoind>=31). See upstream changelog for details: [0.12.0](https://github.com/romanz/electrs/releases/tag/v0.12.0).
 
+- `qlcplus` has been updated to 5.2.2 and now uses its new Qt 6 based interface.
+
 ## Other Notable Changes {#sec-nixpkgs-release-26.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/by-name/ql/qlcplus/package.nix b/pkgs/by-name/ql/qlcplus/package.nix
index 2c3d79f1716f..565e06f3f723 100644
--- a/pkgs/by-name/ql/qlcplus/package.nix
+++ b/pkgs/by-name/ql/qlcplus/package.nix
@@ -2,63 +2,77 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  cmake,
+  ninja,
   pkg-config,
   udevCheckHook,
   udev,
-  libsForQt5,
+  qt6,
   alsa-lib,
   ola,
   libftdi1,
-  libusb-compat-0_1,
+  libusb1,
   libsndfile,
-  libmad,
+  fftw,
 }:
 
 stdenv.mkDerivation rec {
   pname = "qlcplus";
-  version = "5.0.0";
+  version = "5.2.2";
 
   src = fetchFromGitHub {
     owner = "mcallegari";
     repo = "qlcplus";
     rev = "QLC+_${version}";
-    hash = "sha256-gEwcTIJhY78Ts0lUn4MVciV7sPIBkqlxPMa9I1nTHO0=";
+    hash = "sha256-e8KyuCnzTUz/f6cfT7LyUQ9snaFBnE5WTc4FP7jhdRY=";
   };
 
   nativeBuildInputs = [
-    libsForQt5.qmake
+    cmake
+    ninja
     pkg-config
     udevCheckHook
-    libsForQt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
   ];
   buildInputs = [
     udev
-    libsForQt5.qtmultimedia
-    libsForQt5.qtscript
-    libsForQt5.qtserialport
-    libsForQt5.qtwebsockets
     alsa-lib
     ola
     libftdi1
-    libusb-compat-0_1
+    libusb1
     libsndfile
-    libmad
-  ];
-
-  qmakeFlags = [ "INSTALLROOT=$(out)" ];
+    fftw
+  ]
+  ++ (with qt6; [
+    qtbase
+    qtdeclarative
+    qtmultimedia
+    qtserialport
+    qtsvg
+    qttools
+    qtwebsockets
+    qt3d
+  ]);
 
   postPatch = ''
     patchShebangs .
-    sed -i -e '/unix:!macx:INSTALLROOT += \/usr/d' \
-            -e "s@\$\$LIBSDIR/qt4/plugins@''${qtPluginPrefix}@" \
-            -e "s@/etc/udev/rules.d@''${out}/lib/udev/rules.d@" \
-      variables.pri
 
-    # Fix gcc-13 build failure by removing blanket -Werror.
-    fgrep Werror variables.pri
-    substituteInPlace variables.pri --replace-fail "QMAKE_CXXFLAGS += -Werror" ""
+    # Drop -Werror; newer Qt/compilers emit new warnings (e.g. [[nodiscard]] QFile::open)
+    substituteInPlace variables.cmake --replace-fail 'set(CMAKE_CXX_FLAGS "''${CMAKE_CXX_FLAGS} -Werror")' ""
+
+    # Drop hardcoded "/usr" prefix so files install to $out instead of $out/usr
+    substituteInPlace variables.cmake --replace-fail 'set(INSTALLROOT "/usr")' 'set(INSTALLROOT "")'
   '';
 
+  cmakeFlags = [
+    # Use the QML UI instead of the legacy Qt Widgets UI
+    (lib.cmakeBool "qmlui" true)
+    # Install prefix, prepended to INSTALLROOT and paths like the udev rules dir
+    (lib.cmakeFeature "INSTALL_ROOT" (placeholder "out"))
+    # Keep libdir relative, otherwise INSTALLROOT doubles up the absolute $out/lib
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+  ];
+
   enableParallelBuilding = true;
 
   doInstallCheck = true;
