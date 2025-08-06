From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Revert "libxcb: refactor and move to pkgs/by-name from xorg namespace"
Date: Wed, 06 Aug 2025 11:06:53 +0000
Message-ID: <431418.patch.7b85e5794221@nixpkgs.nixlore.dev>
In-Reply-To: <431418@nixpkgs.nixlore.dev>
References: <431418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431418/commits/7b85e5794221a55631c5adce35d8f6d1637eea79
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 316108c9d524d62991fe716475b58f3d931e1776.
---
 pkgs/servers/x11/xorg/default.nix             | 78 ++++++++++++++++++-
 .../x11/xorg/generate-expr-from-tarballs.pl   |  8 --
 pkgs/servers/x11/xorg/overrides.nix           | 47 +++++++++++
 pkgs/servers/x11/xorg/tarballs.list           |  1 +
 4 files changed, 124 insertions(+), 10 deletions(-)

diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index 54ddae2f371e..43d59e70f75e 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -9,7 +9,6 @@
   libpciaccess,
   libpthread-stubs,
   libxau,
-  libxcb,
   libxcvt,
   libxdmcp,
   lndir,
@@ -35,7 +34,6 @@ self: with self; {
     gccmakedep
     imake
     libpciaccess
-    libxcb
     libxcvt
     lndir
     luit
@@ -3107,6 +3105,82 @@ self: with self; {
     })
   ) { };
 
+  # THIS IS A GENERATED FILE.  DO NOT EDIT!
+  libxcb = callPackage (
+    {
+      stdenv,
+      pkg-config,
+      fetchurl,
+      libxslt,
+      libpthreadstubs,
+      libXau,
+      xcbproto,
+      libXdmcp,
+      python3,
+      testers,
+    }:
+    stdenv.mkDerivation (finalAttrs: {
+      pname = "libxcb";
+      version = "1.17.0";
+      builder = ./builder.sh;
+      src = fetchurl {
+        url = "mirror://xorg/individual/lib/libxcb-1.17.0.tar.xz";
+        sha256 = "0mbdkajqhg0j0zjc9a2z1qyv9mca797ihvifc9qyl3vijscvz7jr";
+      };
+      hardeningDisable = [
+        "bindnow"
+        "relro"
+      ];
+      strictDeps = true;
+      nativeBuildInputs = [
+        pkg-config
+        python3
+      ];
+      buildInputs = [
+        libxslt
+        libpthreadstubs
+        libXau
+        xcbproto
+        libXdmcp
+      ];
+      passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+      meta = {
+        pkgConfigModules = [
+          "xcb"
+          "xcb-composite"
+          "xcb-damage"
+          "xcb-dbe"
+          "xcb-dpms"
+          "xcb-dri2"
+          "xcb-dri3"
+          "xcb-ge"
+          "xcb-glx"
+          "xcb-present"
+          "xcb-randr"
+          "xcb-record"
+          "xcb-render"
+          "xcb-res"
+          "xcb-screensaver"
+          "xcb-shape"
+          "xcb-shm"
+          "xcb-sync"
+          "xcb-xevie"
+          "xcb-xf86dri"
+          "xcb-xfixes"
+          "xcb-xinerama"
+          "xcb-xinput"
+          "xcb-xkb"
+          "xcb-xprint"
+          "xcb-xselinux"
+          "xcb-xtest"
+          "xcb-xv"
+          "xcb-xvmc"
+        ];
+        platforms = lib.platforms.unix;
+      };
+    })
+  ) { };
+
   # THIS IS A GENERATED FILE.  DO NOT EDIT!
   libxkbfile = callPackage (
     {
diff --git a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
index b33959252afb..ecb8522beda5 100755
--- a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
+++ b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
@@ -49,12 +49,6 @@ $pcMap{"\$RENDERPROTO"} = "xorgproto";
 $pcMap{"\$DRI3PROTO"} = "xorgproto";
 $pcMap{"\$DRI2PROTO"} = "xorgproto";
 $pcMap{"\${XKBMODULE}"} = "libxkbfile";
-foreach my $mod ("xcb", "xcb-composite", "xcb-damage", "xcb-dpms", "xcb-dri2", "xcb-dri3",
-    "xcb-glx", "xcb-present", "xcb-randr", "xcb-record", "xcb-render", "xcb-res", "xcb-screensaver",
-    "xcb-shape", "xcb-shm", "xcb-sync", "xcb-xf86dri", "xcb-xfixes", "xcb-xinerama", "xcb-xinput",
-    "xcb-xkb", "xcb-xtest", "xcb-xv", "xcb-xvmc") {
-    $pcMap{$mod} = "libxcb";
-}
 foreach my $mod ("applewmproto", "bigreqsproto", "compositeproto", "damageproto", "dmxproto",
     "dpmsproto", "dri2proto", "dri3proto", "evieproto", "fixesproto", "fontcacheproto",
     "fontsproto", "glproto", "inputproto", "kbproto", "lg3dproto", "presentproto",
@@ -291,7 +285,6 @@ print OUT <<EOF;
   libpciaccess,
   libpthread-stubs,
   libxau,
-  libxcb,
   libxcvt,
   libxdmcp,
   lndir,
@@ -317,7 +310,6 @@ self: with self; {
     gccmakedep
     imake
     libpciaccess
-    libxcb
     libxcvt
     lndir
     luit
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index e89c1e152604..6d479bcb6ec2 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -151,6 +151,53 @@ self: super:
 
   mkfontdir = xorg.mkfontscale;
 
+  libxcb = super.libxcb.overrideAttrs (attrs: {
+    # $dev/include/xcb/xcb.h includes pthread.h
+    propagatedBuildInputs =
+      attrs.propagatedBuildInputs or [ ]
+      ++ lib.optional stdenv.hostPlatform.isMinGW windows.mingw_w64_pthreads;
+    configureFlags = [
+      "--enable-xkb"
+      "--enable-xinput"
+    ]
+    ++ lib.optional stdenv.hostPlatform.isStatic "--disable-shared";
+    outputs = [
+      "out"
+      "dev"
+      "man"
+      "doc"
+    ];
+    meta = attrs.meta // {
+      pkgConfigModules = [
+        "xcb-composite"
+        "xcb-damage"
+        "xcb-dpms"
+        "xcb-dri2"
+        "xcb-dri3"
+        "xcb-glx"
+        "xcb-present"
+        "xcb-randr"
+        "xcb-record"
+        "xcb-render"
+        "xcb-res"
+        "xcb-screensaver"
+        "xcb-shape"
+        "xcb-shm"
+        "xcb-sync"
+        "xcb-xf86dri"
+        "xcb-xfixes"
+        "xcb-xinerama"
+        "xcb-xinput"
+        "xcb-xkb"
+        "xcb-xtest"
+        "xcb-xv"
+        "xcb-xvmc"
+        "xcb"
+      ];
+      platforms = lib.platforms.unix ++ lib.platforms.windows;
+    };
+  });
+
   libX11 = super.libX11.overrideAttrs (attrs: {
     outputs = [
       "out"
diff --git a/pkgs/servers/x11/xorg/tarballs.list b/pkgs/servers/x11/xorg/tarballs.list
index ca289c94754a..736181c63440 100644
--- a/pkgs/servers/x11/xorg/tarballs.list
+++ b/pkgs/servers/x11/xorg/tarballs.list
@@ -163,6 +163,7 @@ mirror://xorg/individual/lib/libSM-1.2.6.tar.xz
 mirror://xorg/individual/lib/libWindowsWM-1.0.1.tar.bz2
 mirror://xorg/individual/lib/libX11-1.8.12.tar.xz
 mirror://xorg/individual/lib/libXaw-1.0.16.tar.xz
+mirror://xorg/individual/lib/libxcb-1.17.0.tar.xz
 mirror://xorg/individual/lib/libXcomposite-0.4.6.tar.xz
 mirror://xorg/individual/lib/libXcursor-1.2.3.tar.xz
 mirror://xorg/individual/lib/libXdamage-1.1.6.tar.xz
