From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/37] libirc: unstable-2022-10-15 -> 0-unstable-2025-11-09, move to qt6
Date: Wed, 14 Jan 2026 23:21:19 +0000
Message-ID: <480196.patch.c6da7ad6a43d@nixpkgs.nixlore.dev>
In-Reply-To: <480196@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196/commits/c6da7ad6a43d23cadfd929862c929460026bfd2c
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libirc/package.nix            | 50 +++++++++++++++++++
 pkgs/development/libraries/libirc/default.nix | 45 -----------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 50 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/li/libirc/package.nix
 delete mode 100644 pkgs/development/libraries/libirc/default.nix

diff --git a/pkgs/by-name/li/libirc/package.nix b/pkgs/by-name/li/libirc/package.nix
new file mode 100644
index 000000000000..291ec2bedf1d
--- /dev/null
+++ b/pkgs/by-name/li/libirc/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+}:
+
+stdenv.mkDerivation {
+  pname = "libirc";
+  version = "0-unstable-2025-11-09";
+
+  src = fetchFromGitHub {
+    owner = "grumpy-irc";
+    repo = "libirc";
+    rev = "59c6d81242910d8205b94acadf54cec0d2313884";
+    hash = "sha256-C7bO2Dwa6p7/bUh73JJCup2biIm9UShOUSxL9uCShqg=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    qt6.qtbase
+  ];
+
+  dontWrapQtApps = true; # library only
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail 'cmake_minimum_required(VERSION 3.0)' 'cmake_minimum_required(VERSION 3.10)'
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeBool "QT6_BUILD" true)
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "17") # supposedly required for Qt
+  ];
+
+  preFixup = ''
+    mkdir -p $out/libirc/libirc{,client}
+    cp ../libirc/*.h $out/libirc/libirc
+    cp ../libircclient/*.h $out/libirc/libircclient
+  '';
+
+  meta = {
+    description = "C++ IRC library written in Qt with support for data serialization";
+    homepage = "https://github.com/grumpy-irc/libirc";
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ fee1-dead ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/libirc/default.nix b/pkgs/development/libraries/libirc/default.nix
deleted file mode 100644
index 1ef0b14efa48..000000000000
--- a/pkgs/development/libraries/libirc/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  qtbase,
-}:
-
-stdenv.mkDerivation {
-  pname = "libirc";
-  version = "unstable-2022-10-15";
-
-  src = fetchFromGitHub {
-    owner = "grumpy-irc";
-    repo = "libirc";
-    rev = "734082ffffb6d6744070c75587159d927342edea";
-    sha256 = "Qi/YKLlau0rdQ9XCMyreQdv4ctQWHFIoE3YlW6QnbSI=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt --replace-fail 'cmake_minimum_required(VERSION 3.0)' 'cmake_minimum_required(VERSION 3.10)'
-  '';
-
-  cmakeFlags = [
-    "-DQT5_BUILD=1"
-    "-DQt5Core_DIR=${qtbase.dev}/lib/cmake/Qt5Core"
-    "-DQt5Network_DIR=${qtbase.dev}/lib/cmake/Qt5Network"
-  ];
-
-  preFixup = ''
-    mkdir -p $out/libirc/libirc{,client}
-    cp ../libirc/*.h $out/libirc/libirc
-    cp ../libircclient/*.h $out/libirc/libircclient
-  '';
-
-  meta = {
-    description = "C++ IRC library written in Qt with support for data serialization";
-    homepage = "https://github.com/grumpy-irc/libirc";
-    license = lib.licenses.lgpl3;
-    maintainers = with lib.maintainers; [ fee1-dead ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca575294d8bc..ce4c374213ca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2842,8 +2842,6 @@ with pkgs;
     eri3PureSh = false;
   };
 
-  libirc = libsForQt5.callPackage ../development/libraries/libirc { };
-
   libportal-gtk3 = libportal.override { variant = "gtk3"; };
   libportal-gtk4 = libportal.override { variant = "gtk4"; };
   libportal-qt5 = libportal.override { variant = "qt5"; };
