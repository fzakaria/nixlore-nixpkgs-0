From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Revert "libxau: refactor, move to pkgs/by-name and rename from xorg.libXau"
Date: Wed, 06 Aug 2025 11:06:54 +0000
Message-ID: <431418.patch.442c0b41318a@nixpkgs.nixlore.dev>
In-Reply-To: <431418@nixpkgs.nixlore.dev>
References: <431418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431418/commits/442c0b41318af09dd91602964d985cd9ff876023
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 6ef2762479702f681bc030b3ee62ec56cb18310f.
---
 pkgs/by-name/li/libxau/package.nix            | 48 -------------------
 pkgs/servers/x11/xorg/default.nix             | 34 ++++++++++++-
 .../x11/xorg/generate-expr-from-tarballs.pl   |  3 --
 pkgs/servers/x11/xorg/overrides.nix           |  8 ++++
 pkgs/servers/x11/xorg/tarballs.list           |  1 +
 5 files changed, 41 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/by-name/li/libxau/package.nix

diff --git a/pkgs/by-name/li/libxau/package.nix b/pkgs/by-name/li/libxau/package.nix
deleted file mode 100644
index e9c67d2beb87..000000000000
--- a/pkgs/by-name/li/libxau/package.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  xorgproto,
-  writeScript,
-  testers,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libxau";
-  version = "1.0.12";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchurl {
-    url = "mirror://xorg/individual/lib/libXau-${finalAttrs.version}.tar.xz";
-    hash = "sha256-dNDk36PTmtiTnpm9o39ZZ6ulKCEQdoKEZNJ3fUd/wPs=";
-  };
-
-  strictDeps = true;
-  nativeBuildInputs = [ pkg-config ];
-  propagatedBuildInputs = [ xorgproto ];
-
-  passthru = {
-    updateScript = writeScript "update-${finalAttrs.pname}" ''
-      #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p common-updater-scripts
-      version="$(list-directory-versions --pname libXau \
-        --url https://xorg.freedesktop.org/releases/individual/lib/ \
-        | sort -V | tail -n1)"
-      update-source-version ${finalAttrs.pname} "$version"
-    '';
-    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-  };
-
-  meta = {
-    description = "Functions for handling Xauthority files and entries.";
-    homepage = "https://gitlab.freedesktop.org/xorg/lib/libxau";
-    license = lib.licenses.mitOpenGroup;
-    maintainers = [ ];
-    pkgConfigModules = [ "xau" ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index 43d59e70f75e..8e1363d7c91e 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -8,7 +8,6 @@
   imake,
   libpciaccess,
   libpthread-stubs,
-  libxau,
   libxcvt,
   libxdmcp,
   lndir,
@@ -47,7 +46,6 @@ self: with self; {
   fontalias = font-alias;
   fontutil = font-util;
   libpthreadstubs = libpthread-stubs;
-  libXau = libxau;
   libXdmcp = libxdmcp;
   utilmacros = util-macros;
   xcbproto = xcb-proto;
@@ -2034,6 +2032,38 @@ self: with self; {
     })
   ) { };
 
+  # THIS IS A GENERATED FILE.  DO NOT EDIT!
+  libXau = callPackage (
+    {
+      stdenv,
+      pkg-config,
+      fetchurl,
+      xorgproto,
+      testers,
+    }:
+    stdenv.mkDerivation (finalAttrs: {
+      pname = "libXau";
+      version = "1.0.12";
+      builder = ./builder.sh;
+      src = fetchurl {
+        url = "mirror://xorg/individual/lib/libXau-1.0.12.tar.xz";
+        sha256 = "1yy0gx3psxyjcj284xhh44labav7b5zs7gcrks9xi6nklggy9l3l";
+      };
+      hardeningDisable = [
+        "bindnow"
+        "relro"
+      ];
+      strictDeps = true;
+      nativeBuildInputs = [ pkg-config ];
+      buildInputs = [ xorgproto ];
+      passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+      meta = {
+        pkgConfigModules = [ "xau" ];
+        platforms = lib.platforms.unix;
+      };
+    })
+  ) { };
+
   # THIS IS A GENERATED FILE.  DO NOT EDIT!
   libXaw = callPackage (
     {
diff --git a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
index ecb8522beda5..d21e0ec7b4a8 100755
--- a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
+++ b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
@@ -39,7 +39,6 @@ $pcMap{"hwdata"} = "hwdata";
 $pcMap{"fontutil"} = "fontutil";
 $pcMap{"pciaccess"} = "libpciaccess";
 $pcMap{"pthread-stubs"} = "libpthreadstubs";
-$pcMap{"xau"} = "libXau";
 $pcMap{"xbitmaps"} = "xbitmaps";
 $pcMap{"xcb-proto"} = "xcbproto";
 $pcMap{"xdmcp"} = "libXdmcp";
@@ -284,7 +283,6 @@ print OUT <<EOF;
   imake,
   libpciaccess,
   libpthread-stubs,
-  libxau,
   libxcvt,
   libxdmcp,
   lndir,
@@ -323,7 +321,6 @@ self: with self; {
   fontalias = font-alias;
   fontutil = font-util;
   libpthreadstubs = libpthread-stubs;
-  libXau = libxau;
   libXdmcp = libxdmcp;
   utilmacros = util-macros;
   xcbproto = xcb-proto;
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 6d479bcb6ec2..f67fe6a350d8 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -235,6 +235,14 @@ self: super:
     };
   });
 
+  libXau = super.libXau.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+    ];
+    propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ xorg.xorgproto ];
+  });
+
   libXtst = super.libXtst.overrideAttrs (attrs: {
     meta = attrs.meta // {
       pkgConfigModules = [ "xtst" ];
diff --git a/pkgs/servers/x11/xorg/tarballs.list b/pkgs/servers/x11/xorg/tarballs.list
index 736181c63440..167c03fda65b 100644
--- a/pkgs/servers/x11/xorg/tarballs.list
+++ b/pkgs/servers/x11/xorg/tarballs.list
@@ -162,6 +162,7 @@ mirror://xorg/individual/lib/libICE-1.1.2.tar.xz
 mirror://xorg/individual/lib/libSM-1.2.6.tar.xz
 mirror://xorg/individual/lib/libWindowsWM-1.0.1.tar.bz2
 mirror://xorg/individual/lib/libX11-1.8.12.tar.xz
+mirror://xorg/individual/lib/libXau-1.0.12.tar.xz
 mirror://xorg/individual/lib/libXaw-1.0.16.tar.xz
 mirror://xorg/individual/lib/libxcb-1.17.0.tar.xz
 mirror://xorg/individual/lib/libXcomposite-0.4.6.tar.xz
