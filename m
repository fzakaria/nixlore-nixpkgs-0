From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] xf86-video-intel: 2024-05-06 -> 2025-03-21, refactor, move to pkgs/by-name & rename from xorg.xf86videointel
Date: Sat, 10 Jan 2026 11:21:34 +0000
Message-ID: <478705.patch.875c3ada5d65@nixpkgs.nixlore.dev>
In-Reply-To: <478705@nixpkgs.nixlore.dev>
References: <478705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478705/commits/875c3ada5d65a27d6aeace6fdaf08f4f3667a2a2
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

relevant changes:
- switch to GitLab source instead of release tarball
- switch to meson build system
---
 pkgs/by-name/xf/xf86-video-intel/package.nix  | 111 ++++++++++++++++++
 .../use_crocus_and_iris.patch                 |  28 +++++
 pkgs/servers/x11/xorg/default.nix             |  72 +-----------
 .../x11/xorg/generate-expr-from-tarballs.pl   |   2 +
 pkgs/servers/x11/xorg/overrides.nix           |  35 ------
 pkgs/servers/x11/xorg/tarballs.list           |   1 -
 .../x11/xorg/use_crocus_and_iris.patch        |  28 -----
 7 files changed, 143 insertions(+), 134 deletions(-)
 create mode 100644 pkgs/by-name/xf/xf86-video-intel/package.nix
 create mode 100644 pkgs/by-name/xf/xf86-video-intel/use_crocus_and_iris.patch
 delete mode 100644 pkgs/servers/x11/xorg/use_crocus_and_iris.patch

diff --git a/pkgs/by-name/xf/xf86-video-intel/package.nix b/pkgs/by-name/xf/xf86-video-intel/package.nix
new file mode 100644
index 000000000000..27064ca6ea71
--- /dev/null
+++ b/pkgs/by-name/xf/xf86-video-intel/package.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  dri-pkgconfig-stub,
+  libdrm,
+  libpciaccess,
+  libpng,
+  libx11,
+  libxcb,
+  libxcb-util,
+  libxcursor,
+  libxdamage,
+  libxfixes,
+  libxinerama,
+  libxrandr,
+  libxrender,
+  libxscrnsaver,
+  libxshmfence,
+  libxtst,
+  libxv,
+  libxvmc,
+  libxxf86vm,
+  pixman,
+  valgrind,
+  xorgproto,
+  xorg-server,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xf86-video-intel";
+  version = "unstable-2025-03-21";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "driver";
+    repo = "xf86-video-intel";
+    rev = "4a64400ec6a7d8c0aba0e6a39b16a5e86d0af843";
+    hash = "sha256-bwyNVHSTnbyxU6059nITk4TNBEly39xPB67gGOPkmYU=";
+  };
+
+  patches = [
+    # Comment from 037167ae17fefe6b5dc86dc05f0dd168031c3c68:
+    #
+    # The i965 driver was removed in Mesa 22, but the xf86videointel driver
+    # hasn't been updated to reflect this. This leads to the following error
+    # when used with the affected hardware:
+    #
+    # (EE) AIGLX error: dlopen of /run/opengl-driver/lib/dri/i965_dri.so failed
+    #                   (/run/opengl-driver/lib/dri/i965_dri.so: cannot open
+    #                   shared object file: No such file or directory)
+    # (EE) AIGLX error: unable to load driver i965
+    ./use_crocus_and_iris.patch
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    dri-pkgconfig-stub
+    libdrm
+    libpciaccess
+    libpng
+    libx11
+    libxcb
+    libxcb-util
+    libxcursor
+    libxdamage
+    libxfixes
+    libxinerama
+    libxrandr
+    libxrender
+    libxscrnsaver
+    libxshmfence
+    libxtst
+    libxv
+    libxvmc
+    libxxf86vm
+    pixman
+    valgrind
+    xorgproto
+    xorg-server
+  ];
+
+  configureFlags = [
+    "--with-default-dri=3"
+    "--enable-tools"
+  ];
+
+  meta = {
+    description = "Open-source Xorg graphics driver for Intel graphics";
+    homepage = "https://gitlab.freedesktop.org/xorg/driver/xf86-video-intel";
+    license = with lib.licenses; [
+      mit
+      hpndSellVariant
+    ];
+    maintainers = [ ];
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
+  };
+})
diff --git a/pkgs/by-name/xf/xf86-video-intel/use_crocus_and_iris.patch b/pkgs/by-name/xf/xf86-video-intel/use_crocus_and_iris.patch
new file mode 100644
index 000000000000..52c693380983
--- /dev/null
+++ b/pkgs/by-name/xf/xf86-video-intel/use_crocus_and_iris.patch
@@ -0,0 +1,28 @@
+--- a/src/uxa/intel_dri.c
++++ b/src/uxa/intel_dri.c
+@@ -1540,8 +1540,10 @@
+ 			return has_i830_dri() ? "i830" : "i915";
+ 		else if (INTEL_INFO(intel)->gen < 040)
+ 			return "i915";
++		else if (INTEL_INFO(intel)->gen < 0100)
++			return "crocus";
+ 		else
+-			return "i965";
++			return "iris";
+ 	}
+
+ 	return s;
+--- a/src/sna/sna_dri2.c
++++ b/src/sna/sna_dri2.c
+@@ -3707,8 +3707,10 @@
+ 			return has_i830_dri() ? "i830" : "i915";
+ 		else if (sna->kgem.gen < 040)
+ 			return "i915";
++		else if (sna->kgem.gen < 0100)
++			return "crocus";
+ 		else
+-			return "i965";
++			return "iris";
+ 	}
+
+ 	return s;
diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index 87f6b644995f..cfb3e2a1b99e 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -148,6 +148,7 @@
   xf86-video-geode,
   xf86-video-i128,
   xf86-video-i740,
+  xf86-video-intel,
   xf86-video-mga,
   xf86-video-neomagic,
   xf86-video-nouveau,
@@ -397,6 +398,7 @@ self: with self; {
   xf86videogeode = xf86-video-geode;
   xf86videoi128 = xf86-video-i128;
   xf86videoi740 = xf86-video-i740;
+  xf86videointel = xf86-video-intel;
   xf86videomga = xf86-video-mga;
   xf86videoneomagic = xf86-video-neomagic;
   xf86videonouveau = xf86-video-nouveau;
@@ -418,76 +420,6 @@ self: with self; {
   xorgserver = xorg-server;
   xorgsgmldoctools = xorg-sgml-doctools;
 
-  # THIS IS A GENERATED FILE.  DO NOT EDIT!
-  xf86videointel = callPackage (
-    {
-      stdenv,
-      pkg-config,
-      fetchurl,
-      cairo,
-      xorgproto,
-      libdrm,
-      libpng,
-      udev,
-      libpciaccess,
-      libX11,
-      xcbutil,
-      libxcb,
-      libXcursor,
-      libXdamage,
-      libXext,
-      libXfixes,
-      xorgserver,
-      libXrandr,
-      libXrender,
-      libxshmfence,
-      libXtst,
-      libXvMC,
-      testers,
-    }:
-    stdenv.mkDerivation (finalAttrs: {
-      pname = "xf86-video-intel";
-      version = "2.99.917";
-      builder = ./builder.sh;
-      src = fetchurl {
-        url = "mirror://xorg/individual/driver/xf86-video-intel-2.99.917.tar.bz2";
-        sha256 = "1jb7jspmzidfixbc0gghyjmnmpqv85i7pi13l4h2hn2ml3p83dq0";
-      };
-      hardeningDisable = [
-        "bindnow"
-        "relro"
-      ];
-      strictDeps = true;
-      nativeBuildInputs = [ pkg-config ];
-      buildInputs = [
-        cairo
-        xorgproto
-        libdrm
-        libpng
-        udev
-        libpciaccess
-        libX11
-        xcbutil
-        libxcb
-        libXcursor
-        libXdamage
-        libXext
-        libXfixes
-        xorgserver
-        libXrandr
-        libXrender
-        libxshmfence
-        libXtst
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
   # THIS IS A GENERATED FILE.  DO NOT EDIT!
   xf86videonv = callPackage (
     {
diff --git a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
index 918b297f21cd..9e73f3ab5542 100755
--- a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
+++ b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
@@ -480,6 +480,7 @@ print OUT <<EOF;
   xf86-video-geode,
   xf86-video-i128,
   xf86-video-i740,
+  xf86-video-intel,
   xf86-video-mga,
   xf86-video-neomagic,
   xf86-video-nouveau,
@@ -729,6 +730,7 @@ self: with self; {
   xf86videogeode = xf86-video-geode;
   xf86videoi128 = xf86-video-i128;
   xf86videoi740 = xf86-video-i740;
+  xf86videointel = xf86-video-intel;
   xf86videomga = xf86-video-mga;
   xf86videoneomagic = xf86-video-neomagic;
   xf86videonouveau = xf86-video-nouveau;
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 81b9f5e9d96d..5074dc33131d 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -139,41 +139,6 @@ self: super:
       postPatch = lib.concatStrings (lib.mapAttrsToList patchIn layouts);
     });
 
-  xf86videointel = super.xf86videointel.overrideAttrs (attrs: {
-    # the update script only works with released tarballs :-/
-    name = "xf86-video-intel-2024-05-06";
-    src = fetchFromGitLab {
-      domain = "gitlab.freedesktop.org";
-      group = "xorg";
-      owner = "driver";
-      repo = "xf86-video-intel";
-      rev = "ce811e78882d9f31636351dfe65351f4ded52c74";
-      sha256 = "sha256-PKCxFHMwxgbew0gkxNBKiezWuqlFG6bWLkmtUNyoF8Q=";
-    };
-    buildInputs = attrs.buildInputs ++ [
-      xorg.libXScrnSaver
-      xorg.libXv
-      xorg.pixman
-    ];
-    nativeBuildInputs = attrs.nativeBuildInputs ++ [
-      autoreconfHook
-      xorg.utilmacros
-      xorg.xorgserver
-    ];
-    configureFlags = [
-      "--with-default-dri=3"
-      "--enable-tools"
-    ];
-    patches = [ ./use_crocus_and_iris.patch ];
-
-    meta = attrs.meta // {
-      platforms = [
-        "i686-linux"
-        "x86_64-linux"
-      ];
-    };
-  });
-
   xf86videoopenchrome = super.xf86videoopenchrome.overrideAttrs (attrs: {
     buildInputs = attrs.buildInputs ++ [ xorg.libXv ];
     patches = [
diff --git a/pkgs/servers/x11/xorg/tarballs.list b/pkgs/servers/x11/xorg/tarballs.list
index 81e79bb8f99c..de8a4c155aab 100644
--- a/pkgs/servers/x11/xorg/tarballs.list
+++ b/pkgs/servers/x11/xorg/tarballs.list
@@ -1,4 +1,3 @@
-mirror://xorg/individual/driver/xf86-video-intel-2.99.917.tar.bz2
 mirror://xorg/individual/driver/xf86-video-nv-2.1.23.tar.xz
 mirror://xorg/individual/driver/xf86-video-omap-0.4.5.tar.bz2
 mirror://xorg/individual/driver/xf86-video-openchrome-0.6.0.tar.bz2
diff --git a/pkgs/servers/x11/xorg/use_crocus_and_iris.patch b/pkgs/servers/x11/xorg/use_crocus_and_iris.patch
deleted file mode 100644
index 52c693380983..000000000000
--- a/pkgs/servers/x11/xorg/use_crocus_and_iris.patch
+++ /dev/null
@@ -1,28 +0,0 @@
---- a/src/uxa/intel_dri.c
-+++ b/src/uxa/intel_dri.c
-@@ -1540,8 +1540,10 @@
- 			return has_i830_dri() ? "i830" : "i915";
- 		else if (INTEL_INFO(intel)->gen < 040)
- 			return "i915";
-+		else if (INTEL_INFO(intel)->gen < 0100)
-+			return "crocus";
- 		else
--			return "i965";
-+			return "iris";
- 	}
-
- 	return s;
---- a/src/sna/sna_dri2.c
-+++ b/src/sna/sna_dri2.c
-@@ -3707,8 +3707,10 @@
- 			return has_i830_dri() ? "i830" : "i915";
- 		else if (sna->kgem.gen < 040)
- 			return "i915";
-+		else if (sna->kgem.gen < 0100)
-+			return "crocus";
- 		else
--			return "i965";
-+			return "iris";
- 	}
-
- 	return s;
