From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Revert "libxdmcp: refactor, move to pkgs/by-name and rename from xorg.libXdmcp"
Date: Wed, 06 Aug 2025 11:06:55 +0000
Message-ID: <431418.patch.b0a115211cbd@nixpkgs.nixlore.dev>
In-Reply-To: <431418@nixpkgs.nixlore.dev>
References: <431418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431418/commits/b0a115211cbdc69fe0a327571afae196e37ba2ce
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 50b5017b2b410d6759caaba6b703f90ef0965cf1.
---
 pkgs/by-name/li/libxdmcp/package.nix          | 50 -------------------
 pkgs/servers/x11/xorg/default.nix             | 34 ++++++++++++-
 .../x11/xorg/generate-expr-from-tarballs.pl   |  3 --
 pkgs/servers/x11/xorg/overrides.nix           | 11 ++++
 pkgs/servers/x11/xorg/tarballs.list           |  1 +
 5 files changed, 44 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/by-name/li/libxdmcp/package.nix

diff --git a/pkgs/by-name/li/libxdmcp/package.nix b/pkgs/by-name/li/libxdmcp/package.nix
deleted file mode 100644
index 974b02424756..000000000000
--- a/pkgs/by-name/li/libxdmcp/package.nix
+++ /dev/null
@@ -1,50 +0,0 @@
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
-  pname = "libxdmcp";
-  version = "1.1.5";
-
-  outputs = [
-    "out"
-    "dev"
-    "doc"
-  ];
-
-  src = fetchurl {
-    url = "mirror://xorg/individual/lib/libXdmcp-${finalAttrs.version}.tar.xz";
-    hash = "sha256-2KUiKCjDratwrfaaVYPx0y617OBDBPf4OStqNTqiIow=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ xorgproto ];
-
-  passthru = {
-    updateScript = writeScript "update-${finalAttrs.pname}" ''
-      #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p common-updater-scripts
-      version="$(list-directory-versions --pname libXdmcp \
-        --url https://xorg.freedesktop.org/releases/individual/lib/ \
-        | sort -V | tail -n1)"
-      update-source-version ${finalAttrs.pname} "$version"
-    '';
-    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-  };
-
-  meta = {
-    description = "X Display Manager Control Protocol library";
-    homepage = "https://gitlab.freedesktop.org/xorg/lib/libxdmcp";
-    license = lib.licenses.mitOpenGroup;
-    maintainers = [ ];
-    pkgConfigModules = [ "xdmcp" ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index 8e1363d7c91e..72fa8f20b1b5 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -9,7 +9,6 @@
   libpciaccess,
   libpthread-stubs,
   libxcvt,
-  libxdmcp,
   lndir,
   luit,
   makedepend,
@@ -46,7 +45,6 @@ self: with self; {
   fontalias = font-alias;
   fontutil = font-util;
   libpthreadstubs = libpthread-stubs;
-  libXdmcp = libxdmcp;
   utilmacros = util-macros;
   xcbproto = xcb-proto;
   xkeyboardconfig = xkeyboard-config;
@@ -2227,6 +2225,38 @@ self: with self; {
     })
   ) { };
 
+  # THIS IS A GENERATED FILE.  DO NOT EDIT!
+  libXdmcp = callPackage (
+    {
+      stdenv,
+      pkg-config,
+      fetchurl,
+      xorgproto,
+      testers,
+    }:
+    stdenv.mkDerivation (finalAttrs: {
+      pname = "libXdmcp";
+      version = "1.1.5";
+      builder = ./builder.sh;
+      src = fetchurl {
+        url = "mirror://xorg/individual/lib/libXdmcp-1.1.5.tar.xz";
+        sha256 = "1312l8x3asib77wgf123w3nbabnky61mb6pnmmqapbf350l259fq";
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
+        pkgConfigModules = [ "xdmcp" ];
+        platforms = lib.platforms.unix;
+      };
+    })
+  ) { };
+
   # THIS IS A GENERATED FILE.  DO NOT EDIT!
   libXext = callPackage (
     {
diff --git a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
index d21e0ec7b4a8..025c6e9e253d 100755
--- a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
+++ b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
@@ -41,7 +41,6 @@ $pcMap{"pciaccess"} = "libpciaccess";
 $pcMap{"pthread-stubs"} = "libpthreadstubs";
 $pcMap{"xbitmaps"} = "xbitmaps";
 $pcMap{"xcb-proto"} = "xcbproto";
-$pcMap{"xdmcp"} = "libXdmcp";
 $pcMap{"xtrans"} = "xtrans";
 $pcMap{"\$PIXMAN"} = "pixman";
 $pcMap{"\$RENDERPROTO"} = "xorgproto";
@@ -284,7 +283,6 @@ print OUT <<EOF;
   libpciaccess,
   libpthread-stubs,
   libxcvt,
-  libxdmcp,
   lndir,
   luit,
   makedepend,
@@ -321,7 +319,6 @@ self: with self; {
   fontalias = font-alias;
   fontutil = font-util;
   libpthreadstubs = libpthread-stubs;
-  libXdmcp = libxdmcp;
   utilmacros = util-macros;
   xcbproto = xcb-proto;
   xkeyboardconfig = xkeyboard-config;
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index f67fe6a350d8..7752afca8594 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -243,6 +243,17 @@ self: super:
     propagatedBuildInputs = attrs.propagatedBuildInputs or [ ] ++ [ xorg.xorgproto ];
   });
 
+  libXdmcp = super.libXdmcp.overrideAttrs (attrs: {
+    outputs = [
+      "out"
+      "dev"
+      "doc"
+    ];
+    meta = attrs.meta // {
+      pkgConfigModules = [ "xdmcp" ];
+    };
+  });
+
   libXtst = super.libXtst.overrideAttrs (attrs: {
     meta = attrs.meta // {
       pkgConfigModules = [ "xtst" ];
diff --git a/pkgs/servers/x11/xorg/tarballs.list b/pkgs/servers/x11/xorg/tarballs.list
index 167c03fda65b..ab2622766043 100644
--- a/pkgs/servers/x11/xorg/tarballs.list
+++ b/pkgs/servers/x11/xorg/tarballs.list
@@ -168,6 +168,7 @@ mirror://xorg/individual/lib/libxcb-1.17.0.tar.xz
 mirror://xorg/individual/lib/libXcomposite-0.4.6.tar.xz
 mirror://xorg/individual/lib/libXcursor-1.2.3.tar.xz
 mirror://xorg/individual/lib/libXdamage-1.1.6.tar.xz
+mirror://xorg/individual/lib/libXdmcp-1.1.5.tar.xz
 mirror://xorg/individual/lib/libXext-1.3.6.tar.xz
 mirror://xorg/individual/lib/libXfixes-6.0.1.tar.xz
 mirror://xorg/individual/lib/libXfont-1.5.4.tar.bz2
