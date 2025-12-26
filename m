From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] by-name/various: move overrides to package.nix
Date: Fri, 26 Dec 2025 23:42:11 +0000
Message-ID: <474456.patch.1d96fe4f4108@nixpkgs.nixlore.dev>
In-Reply-To: <474456@nixpkgs.nixlore.dev>
References: <474456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474456/commits/1d96fe4f4108985e0d37e4d5a6c6749403a56d58
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freedv/package.nix           |  5 ++-
 pkgs/by-name/go/gopro-tool/package.nix       |  9 +++-
 pkgs/by-name/my/mysql-workbench/package.nix  |  8 ++--
 pkgs/by-name/ne/neovim-unwrapped/package.nix |  8 +++-
 pkgs/by-name/pl/plausible/package.nix        |  5 ++-
 pkgs/by-name/ra/rabbitmq-server/package.nix  |  5 ++-
 pkgs/by-name/x2/x2t/package.nix              | 12 ++++--
 pkgs/top-level/all-packages.nix              | 44 +-------------------
 8 files changed, 40 insertions(+), 56 deletions(-)

diff --git a/pkgs/by-name/fr/freedv/package.nix b/pkgs/by-name/fr/freedv/package.nix
index 67c0ea5413d7..f1c3cfb78e42 100644
--- a/pkgs/by-name/fr/freedv/package.nix
+++ b/pkgs/by-name/fr/freedv/package.nix
@@ -27,6 +27,7 @@
 }:
 
 let
+  codec2' = codec2.override { freedvSupport = true; };
   ebur128Src = fetchFromGitHub {
     owner = "jiixyj";
     repo = "libebur128";
@@ -125,7 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    codec2
+    codec2'
     libsamplerate
     libsndfile
     lpcnet
@@ -157,7 +158,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "USE_NATIVE_AUDIO" (with stdenv.hostPlatform; isLinux || isDarwin))
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-I${codec2.src}/src";
+  env.NIX_CFLAGS_COMPILE = "-I${codec2'.src}/src";
 
   doCheck = false;
 
diff --git a/pkgs/by-name/go/gopro-tool/package.nix b/pkgs/by-name/go/gopro-tool/package.nix
index a5b848d28b5d..60a56dec8fcb 100644
--- a/pkgs/by-name/go/gopro-tool/package.nix
+++ b/pkgs/by-name/go/gopro-tool/package.nix
@@ -5,9 +5,16 @@
   makeWrapper,
   ffmpeg,
   vlc,
+  x264,
   jq,
 }:
 
+let
+  vlc' = vlc.overrideAttrs (old: {
+    buildInputs = old.buildInputs ++ [ x264 ];
+  });
+in
+
 stdenv.mkDerivation {
   pname = "gopro-tool";
   version = "0-unstable-2024-04-18";
@@ -30,7 +37,7 @@ stdenv.mkDerivation {
       --prefix PATH : ${
         lib.makeBinPath [
           ffmpeg
-          vlc
+          vlc'
           jq
         ]
       }
diff --git a/pkgs/by-name/my/mysql-workbench/package.nix b/pkgs/by-name/my/mysql-workbench/package.nix
index 5f9a3c7ca033..9722b4d66fa0 100644
--- a/pkgs/by-name/my/mysql-workbench/package.nix
+++ b/pkgs/by-name/my/mysql-workbench/package.nix
@@ -20,7 +20,7 @@
   python3Packages,
 
   cairo,
-  mysql,
+  mysql80,
   libiodbc,
   proj,
 
@@ -41,6 +41,8 @@
 }:
 
 let
+  gdal' = gdal.override { libmysqlclient = mysql80; };
+
   # for some reason the package doesn't build with swig 4.3.0
   swig_4_2 = swig.overrideAttrs (prevAttrs: {
     version = "4.2.1";
@@ -106,7 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     antlr4_13.runtime.cpp
     boost
-    gdal
+    gdal'
     gtkmm3
     libiodbc
     libmysqlconnectorcpp
@@ -145,7 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
   );
 
   cmakeFlags = [
-    (lib.cmakeFeature "MySQL_CONFIG_PATH" (lib.getExe' mysql "mysql_config"))
+    (lib.cmakeFeature "MySQL_CONFIG_PATH" (lib.getExe' mysql80 "mysql_config"))
     (lib.cmakeFeature "IODBC_CONFIG_PATH" (lib.getExe' libiodbc "iodbc-config"))
     (lib.cmakeFeature "ANTLR_JAR_PATH" "${antlr4_13.jarLocation}")
     # mysql-workbench 8.0.21 depends on libmysqlconnectorcpp 1.1.8.
diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index 85c231626b10..b480f18a3827 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -5,7 +5,8 @@
   cmake,
   gettext,
   libuv,
-  lua,
+  lua5_1,
+  luajit,
   pkg-config,
   unibilium,
   utf8proc,
@@ -25,6 +26,11 @@
   fish ? null,
   python3 ? null,
 }:
+
+let
+  lua = if lib.meta.availableOn stdenv.hostPlatform luajit then luajit else lua5_1;
+in
+
 stdenv.mkDerivation (
   finalAttrs:
   let
diff --git a/pkgs/by-name/pl/plausible/package.nix b/pkgs/by-name/pl/plausible/package.nix
index 75fdf91ad317..ed170e31d665 100644
--- a/pkgs/by-name/pl/plausible/package.nix
+++ b/pkgs/by-name/pl/plausible/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
-  beamPackages,
+  beam27Packages,
+  elixir_1_18,
   buildNpmPackage,
   rustPlatform,
   fetchFromGitHub,
@@ -111,6 +112,8 @@ let
         done
       '';
 
+  beamPackages = beam27Packages.extend (self: super: { elixir = elixir_1_18; });
+
 in
 beamPackages.mixRelease rec {
   inherit
diff --git a/pkgs/by-name/ra/rabbitmq-server/package.nix b/pkgs/by-name/ra/rabbitmq-server/package.nix
index bebbcfa61ec6..3873771025ce 100644
--- a/pkgs/by-name/ra/rabbitmq-server/package.nix
+++ b/pkgs/by-name/ra/rabbitmq-server/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
-  beamPackages,
+  beam27Packages,
+  elixir_1_18,
   stdenv,
   fetchurl,
   python3,
@@ -39,6 +40,8 @@ let
       systemd # for systemd unit activation check
     ]
   );
+
+  beamPackages = beam27Packages.extend (self: super: { elixir = elixir_1_18; });
 in
 
 stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/by-name/x2/x2t/package.nix b/pkgs/by-name/x2/x2t/package.nix
index 9d619cdfd18e..482c00705f1d 100644
--- a/pkgs/by-name/x2/x2t/package.nix
+++ b/pkgs/by-name/x2/x2t/package.nix
@@ -16,7 +16,6 @@
   jdk,
   lib,
   nodejs_22,
-  # needs to be static and built with MD2 support!
   openssl,
   pkg-config,
   python3,
@@ -30,6 +29,11 @@
 }:
 
 let
+  openssl' = openssl.override {
+    enableMD2 = true;
+    static = true;
+  };
+
   qmake = qt5.qmake;
   fixIcu = writeScript "fix-icu.sh" ''
     substituteInPlace \
@@ -722,9 +726,9 @@ let
 
       echo "== openssl =="
       mkdir -p Common/3dParty/openssl/build/linux_64/lib
-      echo "Including openssl from ${openssl.dev}"
-      ln -s ${openssl.dev}/include Common/3dParty/openssl/build/linux_64/include
-      for i in ${openssl.out}/lib/*; do
+      echo "Including openssl from ${openssl'.dev}"
+      ln -s ${openssl'.dev}/include Common/3dParty/openssl/build/linux_64/include
+      for i in ${openssl'.out}/lib/*; do
         ln -s $i Common/3dParty/openssl/build/linux_64/lib/$(basename $i)
       done
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fa357ead5f9b..b08d2095566c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1078,13 +1078,6 @@ with pkgs;
     wine = wineWowPackages.stable;
   };
 
-  x2t = callPackage ../by-name/x2/x2t/package.nix {
-    openssl = openssl.override {
-      enableMD2 = true;
-      static = true;
-    };
-  };
-
   yabridge = callPackage ../tools/audio/yabridge {
     wine = wineWowPackages.yabridge;
   };
@@ -1559,10 +1552,6 @@ with pkgs;
     stdenv = clangStdenv;
   };
 
-  plausible = callPackage ../by-name/pl/plausible/package.nix {
-    beamPackages = beam27Packages.extend (self: super: { elixir = elixir_1_18; });
-  };
-
   reattach-to-user-namespace = callPackage ../os-specific/darwin/reattach-to-user-namespace { };
 
   xcodeenv = callPackage ../development/mobile/xcodeenv { };
@@ -4528,12 +4517,6 @@ with pkgs;
 
   dotnetPackages = recurseIntoAttrs (callPackage ./dotnet-packages.nix { });
 
-  gopro-tool = callPackage ../by-name/go/gopro-tool/package.nix {
-    vlc = vlc.overrideAttrs (old: {
-      buildInputs = old.buildInputs ++ [ x264 ];
-    });
-  };
-
   gwe = callPackage ../tools/misc/gwe {
     nvidia_x11 = linuxPackages.nvidia_x11;
   };
@@ -8936,10 +8919,6 @@ with pkgs;
 
   qremotecontrol-server = libsForQt5.callPackage ../servers/misc/qremotecontrol-server { };
 
-  rabbitmq-server = callPackage ../by-name/ra/rabbitmq-server/package.nix {
-    beamPackages = beam27Packages.extend (self: super: { elixir = elixir_1_18; });
-  };
-
   rethinkdb = callPackage ../servers/nosql/rethinkdb {
     stdenv = clangStdenv;
     libtool = cctools;
@@ -10285,12 +10264,6 @@ with pkgs;
       inherit buildPythonApplication;
     };
 
-  freedv = callPackage ../by-name/fr/freedv/package.nix {
-    codec2 = codec2.override {
-      freedvSupport = true;
-    };
-  };
-
   inherit
     ({
       freeoffice = callPackage ../applications/office/softmaker/freeoffice.nix { };
@@ -11612,10 +11585,7 @@ with pkgs;
   # more usecases when wrapping neovim. The interface is being actively worked on
   # so expect breakage. use wrapNeovim instead if you want a stable alternative
   wrapNeovimUnstable = callPackage ../applications/editors/neovim/wrapper.nix { };
-  wrapNeovim = neovim-unwrapped: makeOverridable (neovimUtils.legacyWrapper neovim-unwrapped);
-  neovim-unwrapped = callPackage ../by-name/ne/neovim-unwrapped/package.nix {
-    lua = if lib.meta.availableOn stdenv.hostPlatform luajit then luajit else lua5_1;
-  };
+  wrapNeovim = neovim-unwrapped: lib.makeOverridable (neovimUtils.legacyWrapper neovim-unwrapped);
 
   neovimUtils = callPackage ../applications/editors/neovim/utils.nix {
     lua = lua5_1;
@@ -13120,18 +13090,6 @@ with pkgs;
     }
   );
 
-  mysql-workbench = callPackage ../by-name/my/mysql-workbench/package.nix (
-    let
-      mysql = mysql80;
-    in
-    {
-      gdal = gdal.override {
-        libmysqlclient = mysql;
-      };
-      mysql = mysql;
-    }
-  );
-
   pgadmin4-desktopmode = pgadmin4.override { server-mode = false; };
 
   philipstv = with python3Packages; toPythonApplication philipstv;
