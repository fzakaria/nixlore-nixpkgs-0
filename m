From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/32] libdvdnav{,_4_2_1}: move to pkgs/by-name
Date: Sat, 17 Jan 2026 00:06:39 +0000
Message-ID: <480855.patch.fac100d6fce3@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855/commits/fac100d6fce32a10bc20092259598793c16a518b
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/li/libdvdnav/package.nix         | 30 ++++++++++
 pkgs/by-name/li/libdvdnav_4_2_1/package.nix   | 58 +++++++++++++++++++
 .../development/libraries/libdvdnav/4.2.1.nix | 56 ------------------
 .../libraries/libdvdnav/default.nix           | 30 ----------
 pkgs/top-level/all-packages.nix               |  5 --
 5 files changed, 88 insertions(+), 91 deletions(-)
 create mode 100644 pkgs/by-name/li/libdvdnav/package.nix
 create mode 100644 pkgs/by-name/li/libdvdnav_4_2_1/package.nix
 delete mode 100644 pkgs/development/libraries/libdvdnav/4.2.1.nix
 delete mode 100644 pkgs/development/libraries/libdvdnav/default.nix

diff --git a/pkgs/by-name/li/libdvdnav/package.nix b/pkgs/by-name/li/libdvdnav/package.nix
new file mode 100644
index 000000000000..5c6e4913ac68
--- /dev/null
+++ b/pkgs/by-name/li/libdvdnav/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  libdvdread,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libdvdnav";
+  version = "6.1.1";
+
+  src = fetchurl {
+    url = "http://get.videolan.org/libdvdnav/${version}/libdvdnav-${version}.tar.bz2";
+    sha256 = "sha256-wZGnR1lH0yP/doDPksD7G+gjdwGIXzdlbGTQTpjRjUg=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ libdvdread ];
+
+  meta = {
+    homepage = "http://dvdnav.mplayerhq.hu/";
+    description = "Library that implements DVD navigation features such as DVD menus";
+    license = lib.licenses.gpl2;
+    maintainers = [ lib.maintainers.wmertens ];
+    platforms = lib.platforms.unix;
+  };
+
+  passthru = { inherit libdvdread; };
+}
diff --git a/pkgs/by-name/li/libdvdnav_4_2_1/package.nix b/pkgs/by-name/li/libdvdnav_4_2_1/package.nix
new file mode 100644
index 000000000000..2af5f90057a8
--- /dev/null
+++ b/pkgs/by-name/li/libdvdnav_4_2_1/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  libdvdread_4_9_9,
+}:
+let
+  libdvdread = libdvdread_4_9_9;
+in
+stdenv.mkDerivation rec {
+  pname = "libdvdnav";
+  version = "4.2.1";
+
+  src = fetchurl {
+    url = "http://dvdnav.mplayerhq.hu/releases/libdvdnav-${version}.tar.xz";
+    sha256 = "7fca272ecc3241b6de41bbbf7ac9a303ba25cb9e0c82aa23901d3104887f2372";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ libdvdread ];
+
+  # The upstream supports two configuration workflow:
+  # one is to generate ./configure via `autoconf`,
+  # the other is to run ./configure2.
+  # ./configure2 is a configuration script included in the upstream source
+  # that supports common "--<name>" flags and generates config.mak and config.h.
+  # See INSTALL inside the upstream source for detail.
+  configureScript = "./configure2";
+
+  configureFlags = [
+    "--cc=${stdenv.cc.targetPrefix}cc"
+    # Let's strip the binaries ourselves,
+    # as unprefixed `strip` command is not available during cross compilation.
+    "--disable-strip"
+  ];
+
+  preConfigure = ''
+    mkdir -p $out
+  '';
+
+  makeFlags = [
+    "AR=${stdenv.cc.targetPrefix}ar"
+    "LD=${stdenv.cc.targetPrefix}ld"
+    "RANLIB=${stdenv.cc.targetPrefix}ranlib"
+  ];
+
+  meta = {
+    homepage = "http://dvdnav.mplayerhq.hu/";
+    description = "Library that implements DVD navigation features such as DVD menus";
+    mainProgram = "dvdnav-config";
+    license = lib.licenses.gpl2;
+    maintainers = [ lib.maintainers.wmertens ];
+    platforms = lib.platforms.linux;
+  };
+
+  passthru = { inherit libdvdread; };
+}
diff --git a/pkgs/development/libraries/libdvdnav/4.2.1.nix b/pkgs/development/libraries/libdvdnav/4.2.1.nix
deleted file mode 100644
index 6b72938f7811..000000000000
--- a/pkgs/development/libraries/libdvdnav/4.2.1.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  libdvdread,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libdvdnav";
-  version = "4.2.1";
-
-  src = fetchurl {
-    url = "http://dvdnav.mplayerhq.hu/releases/libdvdnav-${version}.tar.xz";
-    sha256 = "7fca272ecc3241b6de41bbbf7ac9a303ba25cb9e0c82aa23901d3104887f2372";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ libdvdread ];
-
-  # The upstream supports two configuration workflow:
-  # one is to generate ./configure via `autoconf`,
-  # the other is to run ./configure2.
-  # ./configure2 is a configuration script included in the upstream source
-  # that supports common "--<name>" flags and generates config.mak and config.h.
-  # See INSTALL inside the upstream source for detail.
-  configureScript = "./configure2";
-
-  configureFlags = [
-    "--cc=${stdenv.cc.targetPrefix}cc"
-    # Let's strip the binaries ourselves,
-    # as unprefixed `strip` command is not available during cross compilation.
-    "--disable-strip"
-  ];
-
-  preConfigure = ''
-    mkdir -p $out
-  '';
-
-  makeFlags = [
-    "AR=${stdenv.cc.targetPrefix}ar"
-    "LD=${stdenv.cc.targetPrefix}ld"
-    "RANLIB=${stdenv.cc.targetPrefix}ranlib"
-  ];
-
-  meta = {
-    homepage = "http://dvdnav.mplayerhq.hu/";
-    description = "Library that implements DVD navigation features such as DVD menus";
-    mainProgram = "dvdnav-config";
-    license = lib.licenses.gpl2;
-    maintainers = [ lib.maintainers.wmertens ];
-    platforms = lib.platforms.linux;
-  };
-
-  passthru = { inherit libdvdread; };
-}
diff --git a/pkgs/development/libraries/libdvdnav/default.nix b/pkgs/development/libraries/libdvdnav/default.nix
deleted file mode 100644
index 5c6e4913ac68..000000000000
--- a/pkgs/development/libraries/libdvdnav/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  libdvdread,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libdvdnav";
-  version = "6.1.1";
-
-  src = fetchurl {
-    url = "http://get.videolan.org/libdvdnav/${version}/libdvdnav-${version}.tar.bz2";
-    sha256 = "sha256-wZGnR1lH0yP/doDPksD7G+gjdwGIXzdlbGTQTpjRjUg=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ libdvdread ];
-
-  meta = {
-    homepage = "http://dvdnav.mplayerhq.hu/";
-    description = "Library that implements DVD navigation features such as DVD menus";
-    license = lib.licenses.gpl2;
-    maintainers = [ lib.maintainers.wmertens ];
-    platforms = lib.platforms.unix;
-  };
-
-  passthru = { inherit libdvdread; };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8b846dff7d42..7baf6687d940 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7143,11 +7143,6 @@ with pkgs;
   libdbusmenu-gtk2 = libdbusmenu.override { gtkVersion = "2"; };
   libdbusmenu-gtk3 = libdbusmenu.override { gtkVersion = "3"; };
 
-  libdvdnav = callPackage ../development/libraries/libdvdnav { };
-  libdvdnav_4_2_1 = callPackage ../development/libraries/libdvdnav/4.2.1.nix {
-    libdvdread = libdvdread_4_9_9;
-  };
-
   libdvdread = callPackage ../development/libraries/libdvdread { };
   libdvdread_4_9_9 = callPackage ../development/libraries/libdvdread/4.9.9.nix { };
 
