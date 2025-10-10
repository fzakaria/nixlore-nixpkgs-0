From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qt6.qtbase: build with jemalloc
Date: Fri, 10 Oct 2025 07:04:37 +0000
Message-ID: <450577.patch.5e17ad6c3542@nixpkgs.nixlore.dev>
In-Reply-To: <450577@nixpkgs.nixlore.dev>
References: <450577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450577/commits/5e17ad6c354224a152121dec8799ce5856a4325e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/default.nix           |  5 ++++-
 .../libraries/qt-6/modules/qtbase/default.nix         | 11 ++++++++++-
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index e24c2c825240..a2fe13fd1640 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -161,7 +161,10 @@ let
       qttools = callPackage ./modules/qttools { };
       qttranslations = callPackage ./modules/qttranslations.nix {
         qttools = self.qttools.override {
-          qtbase = self.qtbase.override { qttranslations = null; };
+          qtbase = self.qtbase.override {
+            qttranslations = null;
+            withJemalloc = false;
+          };
           qtdeclarative = null;
         };
       };
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index ab35d1906f73..2c0128be477a 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -39,6 +39,8 @@
   glib,
   harfbuzz,
   icu,
+  withJemalloc ? true,
+  jemalloc,
   libX11,
   libXcomposite,
   libXext,
@@ -115,6 +117,12 @@ stdenv.mkDerivation rec {
     md4c
     double-conversion
   ]
+  ++ lib.optional withJemalloc (
+    jemalloc.override {
+      # pyside explodes otherwise
+      disableInitExecTls = true;
+    }
+  )
   ++ lib.optionals (!stdenv.hostPlatform.isMinGW) [
     libproxy
     dbus
@@ -183,7 +191,6 @@ stdenv.mkDerivation rec {
     gperf
     lndir
     perl
-    pkg-config
     which
     cmake
     ninja
@@ -192,6 +199,7 @@ stdenv.mkDerivation rec {
 
   propagatedNativeBuildInputs = [
     lndir
+    pkg-config
   ]
   # I’m not sure if this is necessary, but the macOS mkspecs stuff
   # tries to call `xcrun xcodebuild`, so better safe than sorry.
@@ -297,6 +305,7 @@ stdenv.mkDerivation rec {
     "-DQT_HOST_PATH=${pkgsBuildBuild.qt6.qtbase}"
     "-DQt6HostInfo_DIR=${pkgsBuildBuild.qt6.qtbase}/lib/cmake/Qt6HostInfo"
   ]
+  ++ lib.optional withJemalloc "-DQT_FEATURE_jemalloc=ON"
   ++ lib.optional (
     qttranslations != null && !isCrossBuild
   ) "-DINSTALL_TRANSLATIONSDIR=${qttranslations}/translations";
