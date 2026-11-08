From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdvdnav_4_2_1,libdvdread_4_9_9: drop
Date: Sun, 08 Nov 2026 00:37:28 +0000
Message-ID: <584772.patch.0dc919d37ef5@nixpkgs.nixlore.dev>
In-Reply-To: <584772@nixpkgs.nixlore.dev>
References: <584772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584772/commits/0dc919d37ef5f21335b774c46b7b752b6612b510
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdvdnav_4_2_1/package.nix  | 58 --------------------
 pkgs/by-name/li/libdvdread_4_9_9/package.nix | 32 -----------
 pkgs/by-name/mp/mplayer/package.nix          |  4 +-
 pkgs/top-level/aliases.nix                   |  2 +
 4 files changed, 4 insertions(+), 92 deletions(-)
 delete mode 100644 pkgs/by-name/li/libdvdnav_4_2_1/package.nix
 delete mode 100644 pkgs/by-name/li/libdvdread_4_9_9/package.nix

diff --git a/pkgs/by-name/li/libdvdnav_4_2_1/package.nix b/pkgs/by-name/li/libdvdnav_4_2_1/package.nix
deleted file mode 100644
index 26582ae8e7ce..000000000000
--- a/pkgs/by-name/li/libdvdnav_4_2_1/package.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  libdvdread_4_9_9,
-}:
-let
-  libdvdread = libdvdread_4_9_9;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libdvdnav";
-  version = "4.2.1";
-
-  src = fetchurl {
-    url = "http://dvdnav.mplayerhq.hu/releases/libdvdnav-${finalAttrs.version}.tar.xz";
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
-})
diff --git a/pkgs/by-name/li/libdvdread_4_9_9/package.nix b/pkgs/by-name/li/libdvdread_4_9_9/package.nix
deleted file mode 100644
index 0fd58ee464ae..000000000000
--- a/pkgs/by-name/li/libdvdread_4_9_9/package.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libdvdcss,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libdvdread";
-  version = "4.9.9";
-
-  src = fetchurl {
-    url = "http://dvdnav.mplayerhq.hu/releases/libdvdread-${finalAttrs.version}.tar.xz";
-    sha256 = "d91275471ef69d488b05cf15c60e1cd65e17648bfc692b405787419f47ca424a";
-  };
-
-  buildInputs = [ libdvdcss ];
-
-  env.NIX_LDFLAGS = "-ldvdcss";
-
-  postInstall = ''
-    ln -s dvdread $out/include/libdvdread
-  '';
-
-  meta = {
-    homepage = "http://dvdnav.mplayerhq.hu/";
-    description = "Library for reading DVDs";
-    license = lib.licenses.gpl2;
-    maintainers = [ lib.maintainers.wmertens ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/mp/mplayer/package.nix b/pkgs/by-name/mp/mplayer/package.nix
index 9d201f53d441..03c5481b179e 100644
--- a/pkgs/by-name/mp/mplayer/package.nix
+++ b/pkgs/by-name/mp/mplayer/package.nix
@@ -33,7 +33,7 @@
   cddaSupport ? !stdenv.hostPlatform.isDarwin,
   cdparanoia,
   dvdnavSupport ? !stdenv.hostPlatform.isDarwin,
-  libdvdnav_4_2_1,
+  libdvdnav,
   dvdreadSupport ? config.mplayer.dvdreadSupport or true,
   libdvdread,
   bluraySupport ? config.mplayer.bluraySupport or true,
@@ -161,7 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional theoraSupport libtheora
   ++ lib.optional cacaSupport libcaca
   ++ lib.optional xineramaSupport libxinerama
-  ++ lib.optional dvdnavSupport libdvdnav_4_2_1
+  ++ lib.optional dvdnavSupport libdvdnav
   ++ lib.optional dvdreadSupport libdvdread
   ++ lib.optional bluraySupport libbluray
   ++ lib.optional cddaSupport cdparanoia
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2d351f01132a..55c361bb1b42 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1449,6 +1449,8 @@ mapAliases {
   libdevil = throw "libdevil has been removed, as it was unmaintained in Nixpkgs and upstream since 2017"; # Added 2025-09-16
   libdevil-nox = throw "libdevil has been removed, as it was unmaintained in Nixpkgs and upstream since 2017"; # Added 2025-09-16
   libdisplay-info_0_2 = throw "`libdisplay-info_0_2` has been removed as it is was unused in Nixpkgs. Consider upgrading to `libdisplay-info_0_3` or `libdisplay-info` instead"; # Added 2026-08-04
+  libdvdnav_4_2_1 = throw "`libdvdnav_4_2_1` has been removed. Consider upgrading to `libdvdnav`"; # Added 2026-11-08
+  libdvdread_4_9_9 = throw "`libdvdread_4_9_9` has been removed. Consider upgrading to `libdvdread`"; # Added 2026-11-08
   libdwarf-lite = throw "`libdwarf-lite` has been replaced by `libdwarf` as it's mostly a mirror"; # Added 2025-06-16
   libdynd = throw "'libdynd' has been removed due to lack of maintenance"; # Added 2026-03-24
   libepc = throw "'libepc' has been removed as it was archived upstream and depended on libsoup 2.4"; # Added 2026-06-07
