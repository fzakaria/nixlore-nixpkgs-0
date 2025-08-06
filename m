From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Revert "libx11: refactor, move to pkgs/by-name and rename from xorg.libX11"
Date: Wed, 06 Aug 2025 11:06:52 +0000
Message-ID: <431418.patch.e657630792f4@nixpkgs.nixlore.dev>
In-Reply-To: <431418@nixpkgs.nixlore.dev>
References: <431418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431418/commits/e657630792f40da6bee1d8440b5259274ff1ff70
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 3c1d6186b099969e1f9817dd9ca0711b61a69a79.
---
 lib/licenses.nix                              | 18 ----
 pkgs/by-name/li/libx11/package.nix            | 93 -------------------
 pkgs/servers/x11/xorg/default.nix             | 45 ++++++++-
 .../x11/xorg/generate-expr-from-tarballs.pl   |  4 -
 pkgs/servers/x11/xorg/overrides.nix           | 27 ++++++
 pkgs/servers/x11/xorg/tarballs.list           |  1 +
 6 files changed, 71 insertions(+), 117 deletions(-)
 delete mode 100644 pkgs/by-name/li/libx11/package.nix

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 4ef966e57168..7204e5e539c6 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -719,16 +719,6 @@ lib.mapAttrs mkLicense (
       spdxId = "HPND-sell-variant";
     };
 
-    hpndDoc = {
-      fullName = "Historical Permission Notice and Disclaimer - documentation variant";
-      spdxId = "HPND-doc";
-    };
-
-    hpndDocSell = {
-      fullName = "Historical Permission Notice and Disclaimer - documentation sell variant";
-      spdxId = "HPND-doc-sell";
-    };
-
     hpndUc = {
       spdxId = "HPND-UC";
       fullName = "Historical Permission Notice and Disclaimer - University of California variant";
@@ -1321,14 +1311,6 @@ lib.mapAttrs mkLicense (
       # Marc Weber (small nix contributor)
     };
 
-    tekHvcLicense = {
-      fullName = "TekHVC License";
-      url = "https://gitlab.freedesktop.org/xorg/lib/libx11/-/blob/7f8305c779ac6948d7261764f5ffb8ae9aa975b1/COPYING#L138-171";
-      # TODO: add spdxId when it gets accepted to spdx
-      # https://tools.spdx.org/app/license_requests/458
-      # https://github.com/spdx/license-list-XML/issues/2757
-    };
-
     tsl = {
       shortName = "TSL";
       fullName = "Timescale License Agreegment";
diff --git a/pkgs/by-name/li/libx11/package.nix b/pkgs/by-name/li/libx11/package.nix
deleted file mode 100644
index 6405cbd46274..000000000000
--- a/pkgs/by-name/li/libx11/package.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  buildPackages,
-  pkg-config,
-  xorgproto,
-  libpthread-stubs,
-  libxcb,
-  xtrans,
-  writeScript,
-  testers,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libx11";
-  version = "1.8.12";
-
-  outputs = [
-    "out"
-    "dev"
-    "man"
-  ];
-
-  src = fetchurl {
-    url = "mirror://xorg/individual/lib/libX11-${finalAttrs.version}.tar.xz";
-    hash = "sha256-+gJvm7AST01sgI+a70BXqtZeezXY/0OVHO8Kvga7mpo=";
-  };
-
-  strictDeps = true;
-
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    xorgproto
-    libpthread-stubs
-    libxcb
-    xtrans
-  ];
-
-  propagatedBuildInputs = [ xorgproto ];
-
-  configureFlags =
-    lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "--enable-malloc0returnsnull"
-    ++ lib.optional (stdenv.targetPlatform.useLLVM or false) "ac_cv_path_RAWCPP=cpp";
-
-  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin { CPP = "clang -E -"; };
-
-  postInstall = ''
-    # Remove useless DocBook XML files.
-    rm -r $out/share/doc
-  '';
-
-  passthru = {
-    updateScript = writeScript "update-${finalAttrs.pname}" ''
-      #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p common-updater-scripts
-      version="$(list-directory-versions --pname libX11 \
-        --url https://xorg.freedesktop.org/releases/individual/lib/ \
-        | sort -V | tail -n1)"
-      update-source-version ${finalAttrs.pname} "$version"
-    '';
-    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-  };
-
-  meta = {
-    description = "Core X11 protocol client library (aka \"Xlib\")";
-    homepage = "https://gitlab.freedesktop.org/xorg/lib/libx11";
-    license = with lib.licenses; [
-      mit
-      mitOpenGroup
-      x11
-      hpndDoc
-      hpndSellVariant
-      tekHvcLicense
-      hpndDocSell
-      hpnd
-      bsd1
-      isc
-      # The "source code modified by FUJITSU LIMITED under the Joint Development Agreement for the
-      # CDE/Motif PST" is possibly unfree.
-      # upstream issue: https://gitlab.freedesktop.org/xorg/lib/libx11/-/issues/217
-      # unfree
-    ];
-    maintainers = [ ];
-    pkgConfigModules = [
-      "x11"
-      "x11-xcb"
-    ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index 7117aa1efcd5..54ddae2f371e 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -8,7 +8,6 @@
   imake,
   libpciaccess,
   libpthread-stubs,
-  libx11,
   libxau,
   libxcb,
   libxcvt,
@@ -50,7 +49,6 @@ self: with self; {
   fontalias = font-alias;
   fontutil = font-util;
   libpthreadstubs = libpthread-stubs;
-  libX11 = libx11;
   libXau = libxau;
   libXdmcp = libxdmcp;
   utilmacros = util-macros;
@@ -1917,6 +1915,49 @@ self: with self; {
     })
   ) { };
 
+  # THIS IS A GENERATED FILE.  DO NOT EDIT!
+  libX11 = callPackage (
+    {
+      stdenv,
+      pkg-config,
+      fetchurl,
+      xorgproto,
+      libpthreadstubs,
+      libxcb,
+      xtrans,
+      testers,
+    }:
+    stdenv.mkDerivation (finalAttrs: {
+      pname = "libX11";
+      version = "1.8.12";
+      builder = ./builder.sh;
+      src = fetchurl {
+        url = "mirror://xorg/individual/lib/libX11-1.8.12.tar.xz";
+        sha256 = "16lspc3bw2pg3jal7zyq6mxmxmmaax0fz6lgh1n4skqjn2dny0ps";
+      };
+      hardeningDisable = [
+        "bindnow"
+        "relro"
+      ];
+      strictDeps = true;
+      nativeBuildInputs = [ pkg-config ];
+      buildInputs = [
+        xorgproto
+        libpthreadstubs
+        libxcb
+        xtrans
+      ];
+      passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+      meta = {
+        pkgConfigModules = [
+          "x11"
+          "x11-xcb"
+        ];
+        platforms = lib.platforms.unix;
+      };
+    })
+  ) { };
+
   # THIS IS A GENERATED FILE.  DO NOT EDIT!
   libXScrnSaver = callPackage (
     {
diff --git a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
index 583c6edfbb35..b33959252afb 100755
--- a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
+++ b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
@@ -39,8 +39,6 @@ $pcMap{"hwdata"} = "hwdata";
 $pcMap{"fontutil"} = "fontutil";
 $pcMap{"pciaccess"} = "libpciaccess";
 $pcMap{"pthread-stubs"} = "libpthreadstubs";
-$pcMap{"x11"} = "libX11";
-$pcMap{"x11-xcb"} = "libX11";
 $pcMap{"xau"} = "libXau";
 $pcMap{"xbitmaps"} = "xbitmaps";
 $pcMap{"xcb-proto"} = "xcbproto";
@@ -292,7 +290,6 @@ print OUT <<EOF;
   imake,
   libpciaccess,
   libpthread-stubs,
-  libx11,
   libxau,
   libxcb,
   libxcvt,
@@ -334,7 +331,6 @@ self: with self; {
   fontalias = font-alias;
   fontutil = font-util;
   libpthreadstubs = libpthread-stubs;
-  libX11 = libx11;
   libXau = libxau;
   libXdmcp = libxdmcp;
   utilmacros = util-macros;
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 2ac477c0776c..e89c1e152604 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -151,6 +151,33 @@ self: super:
 
   mkfontdir = xorg.mkfontscale;
 
+  libX11 = super.libX11.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+      "man"
+    ];
+    configureFlags =
+      attrs.configureFlags or [ ]
+      ++ malloc0ReturnsNullCrossFlag
+      ++ lib.optional (stdenv.targetPlatform.useLLVM or false) "ac_cv_path_RAWCPP=cpp";
+    depsBuildBuild = [
+      buildPackages.stdenv.cc
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isStatic [
+      (xorg.buildPackages.libc.static or null)
+    ];
+    preConfigure = ''
+      sed 's,^as_dummy.*,as_dummy="\$PATH",' -i configure
+    '';
+    postInstall = ''
+      # Remove useless DocBook XML files.
+      rm -rf $out/share/doc
+    '';
+    CPP = lib.optionalString stdenv.hostPlatform.isDarwin "clang -E -";
+    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ xorg.xorgproto ];
+  });
+
   libAppleWM = super.libAppleWM.overrideAttrs (attrs: {
     nativeBuildInputs = attrs.nativeBuildInputs ++ [
       autoreconfHook
diff --git a/pkgs/servers/x11/xorg/tarballs.list b/pkgs/servers/x11/xorg/tarballs.list
index b4fb4492d9e4..ca289c94754a 100644
--- a/pkgs/servers/x11/xorg/tarballs.list
+++ b/pkgs/servers/x11/xorg/tarballs.list
@@ -161,6 +161,7 @@ mirror://xorg/individual/lib/libFS-1.0.10.tar.xz
 mirror://xorg/individual/lib/libICE-1.1.2.tar.xz
 mirror://xorg/individual/lib/libSM-1.2.6.tar.xz
 mirror://xorg/individual/lib/libWindowsWM-1.0.1.tar.bz2
+mirror://xorg/individual/lib/libX11-1.8.12.tar.xz
 mirror://xorg/individual/lib/libXaw-1.0.16.tar.xz
 mirror://xorg/individual/lib/libXcomposite-0.4.6.tar.xz
 mirror://xorg/individual/lib/libXcursor-1.2.3.tar.xz
