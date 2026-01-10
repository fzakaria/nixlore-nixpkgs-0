From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] xf86-video-openchrome: 0.6.0 -> 0.6.225, refactor, move to pkgs/by-name & rename from xorg.xf86videoopenchrome
Date: Sat, 10 Jan 2026 18:52:36 +0000
Message-ID: <478783.patch.10850b9b3111@nixpkgs.nixlore.dev>
In-Reply-To: <478783@nixpkgs.nixlore.dev>
References: <478783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478783/commits/10850b9b31118e8e1ec16a30e66ebed1bf4bde9f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

relevant changes:
- the version bump also fixes the build that broke somewhere
  in 2025-12
- switch to direct source (weirdly not openchrome is not on
  the freedesktop gitlab)
  - this is also required for the version bump because new
    releases are have not been tagged and tarballed.
    suse has them, so we should too https://packagehub.suse.com/packages/xf86-video-openchrome/
---
 .../xf/xf86-video-openchrome/package.nix      | 64 +++++++++++++++++++
 pkgs/servers/x11/xorg/default.nix             | 50 +--------------
 .../x11/xorg/generate-expr-from-tarballs.pl   |  2 +
 pkgs/servers/x11/xorg/overrides.nix           | 12 ----
 pkgs/servers/x11/xorg/tarballs.list           |  1 -
 5 files changed, 68 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/xf/xf86-video-openchrome/package.nix

diff --git a/pkgs/by-name/xf/xf86-video-openchrome/package.nix b/pkgs/by-name/xf/xf86-video-openchrome/package.nix
new file mode 100644
index 000000000000..9e227ff23d34
--- /dev/null
+++ b/pkgs/by-name/xf/xf86-video-openchrome/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  autoreconfHook,
+  pkg-config,
+  util-macros,
+  libdrm,
+  libpciaccess,
+  libx11,
+  libxext,
+  libxv,
+  libxvmc,
+  udev,
+  xorgproto,
+  xorg-server,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-openchrome";
+  version = "0.6.225";
+
+  src = fetchgit {
+    url = "https://anongit.freedesktop.org/git/openchrome/xf86-video-openchrome.git";
+    # release is unfortunately not tagged so also no automatic updates
+    rev = "ab03de703b91c7e0fd3e4d1ca06ad5add7f077a1";
+    hash = "sha256-Aa0Mhb6miSakAEZKCZ5/+n9oyCp4y4srq9ljRNqP7F4=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    util-macros
+  ];
+
+  buildInputs = [
+    libdrm
+    libpciaccess
+    libx11
+    libxext
+    libxv
+    libxvmc
+    xorgproto
+    xorg-server
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    udev
+  ];
+
+  meta = {
+    description = "VIA Technologies UniChrome and Chrome9 IGP video driver for the Xorg X server";
+    longDescription = ''
+      OpenChrome DDX is an open source implementation of X.Org Server DDX (Device Dependent X)
+      graphics device driver for VIA Technologies UniChrome and Chrome9 IGPs. (Integrated Graphics
+      Processor) OpenChrome DDX handles only 2D and video acceleration.
+    '';
+    homepage = "http://www.freedesktop.org/wiki/Openchrome";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+    broken = stdenv.hostPlatform.isAarch64;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index 1249e05ee808..6ed053db16bc 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -154,6 +154,7 @@
   xf86-video-nouveau,
   xf86-video-nv,
   xf86-video-omap,
+  xf86-video-openchrome,
   xf86-video-qxl,
   xf86-video-r128,
   xf86-video-s3virge,
@@ -411,6 +412,7 @@ self: with self; {
   xf86videonouveau = xf86-video-nouveau;
   xf86videonv = xf86-video-nv;
   xf86videoomap = xf86-video-omap;
+  xf86videoopenchrome = xf86-video-openchrome;
   xf86videoqxl = xf86-video-qxl;
   xf86videor128 = xf86-video-r128;
   xf86videos3virge = xf86-video-s3virge;
@@ -434,52 +436,4 @@ self: with self; {
   xorgserver = xorg-server;
   xorgsgmldoctools = xorg-sgml-doctools;
 
-  # THIS IS A GENERATED FILE.  DO NOT EDIT!
-  xf86videoopenchrome = callPackage (
-    {
-      stdenv,
-      pkg-config,
-      fetchurl,
-      xorgproto,
-      libdrm,
-      udev,
-      libpciaccess,
-      libX11,
-      libXext,
-      xorgserver,
-      libXvMC,
-      testers,
-    }:
-    stdenv.mkDerivation (finalAttrs: {
-      pname = "xf86-video-openchrome";
-      version = "0.6.0";
-      builder = ./builder.sh;
-      src = fetchurl {
-        url = "mirror://xorg/individual/driver/xf86-video-openchrome-0.6.0.tar.bz2";
-        sha256 = "0x9gq3hw6k661k82ikd1y2kkk4dmgv310xr5q59dwn4k6z37aafs";
-      };
-      hardeningDisable = [
-        "bindnow"
-        "relro"
-      ];
-      strictDeps = true;
-      nativeBuildInputs = [ pkg-config ];
-      buildInputs = [
-        xorgproto
-        libdrm
-        udev
-        libpciaccess
-        libX11
-        libXext
-        xorgserver
-        libXvMC
-      ];
-      passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-      meta = {
-        pkgConfigModules = [ ];
-        platforms = lib.platforms.unix;
-      };
-    })
-  ) { };
-
 }
diff --git a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
index ab31d4f787db..755f489112c5 100755
--- a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
+++ b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
@@ -486,6 +486,7 @@ print OUT <<EOF;
   xf86-video-nouveau,
   xf86-video-nv,
   xf86-video-omap,
+  xf86-video-openchrome,
   xf86-video-qxl,
   xf86-video-r128,
   xf86-video-s3virge,
@@ -743,6 +744,7 @@ self: with self; {
   xf86videonouveau = xf86-video-nouveau;
   xf86videonv = xf86-video-nv;
   xf86videoomap = xf86-video-omap;
+  xf86videoopenchrome = xf86-video-openchrome;
   xf86videoqxl = xf86-video-qxl;
   xf86videor128 = xf86-video-r128;
   xf86videos3virge = xf86-video-s3virge;
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 53f06c363e39..3bcb71760ab3 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -115,18 +115,6 @@ self: super:
       nativeBuildInputs = old.nativeBuildInputs ++ [ automake ];
       postPatch = lib.concatStrings (lib.mapAttrsToList patchIn layouts);
     });
-
-  xf86videoopenchrome = super.xf86videoopenchrome.overrideAttrs (attrs: {
-    buildInputs = attrs.buildInputs ++ [ xorg.libXv ];
-    patches = [
-      # Pull upstream fix for -fno-common toolchains.
-      (fetchpatch {
-        name = "fno-common.patch";
-        url = "https://github.com/freedesktop/openchrome-xf86-video-openchrome/commit/edb46574d4686c59e80569ba236d537097dcdd0e.patch";
-        sha256 = "0xqawg9zzwb7x5vaf3in60isbkl3zfjq0wcnfi45s3hiii943sxz";
-      })
-    ];
-  });
 }
 
 # deprecate some packages
diff --git a/pkgs/servers/x11/xorg/tarballs.list b/pkgs/servers/x11/xorg/tarballs.list
index a266f46412c0..e69de29bb2d1 100644
--- a/pkgs/servers/x11/xorg/tarballs.list
+++ b/pkgs/servers/x11/xorg/tarballs.list
@@ -1 +0,0 @@
-mirror://xorg/individual/driver/xf86-video-openchrome-0.6.0.tar.bz2
