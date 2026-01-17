From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbox-menu: migrate to pkgs/by-name
Date: Sat, 17 Jan 2026 16:37:44 +0000
Message-ID: <481086.patch.4cac24df2a0c@nixpkgs.nixlore.dev>
In-Reply-To: <481086@nixpkgs.nixlore.dev>
References: <481086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481086/commits/4cac24df2a0cf5492593f5a3b7dc711c047db9b6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This moves openbox-menu to the by-name directory structure:

  pkgs/applications/misc/openbox-menu → pkgs/by-name/op/openbox-menu

Changes included in this migration:

- switch from stdenv.mkDerivation to gccStdenv.mkDerivation
  (matching the previous override in all-packages.nix)
- update to finalAttrs style
- convert sha256 to hash = "sha256-…"
- update references from stdenv.* to gccStdenv.*
- remove the old all-packages.nix entry
---
 .../misc/openbox-menu/000-enable-svg.patch    | 11 ----
 .../misc/openbox-menu/default.nix             | 52 -------------------
 .../op/openbox-menu/000-enable-svg.patch      | 11 ++++
 pkgs/by-name/op/openbox-menu/package.nix      | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 63 insertions(+), 67 deletions(-)
 delete mode 100644 pkgs/applications/misc/openbox-menu/000-enable-svg.patch
 delete mode 100644 pkgs/applications/misc/openbox-menu/default.nix
 create mode 100644 pkgs/by-name/op/openbox-menu/000-enable-svg.patch
 create mode 100644 pkgs/by-name/op/openbox-menu/package.nix

diff --git a/pkgs/applications/misc/openbox-menu/000-enable-svg.patch b/pkgs/applications/misc/openbox-menu/000-enable-svg.patch
deleted file mode 100644
index dd6710f5cfc9..000000000000
--- a/pkgs/applications/misc/openbox-menu/000-enable-svg.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/Makefile.old	2013-12-11 06:39:44.397358610 +0100
-+++ b/Makefile	2013-12-11 06:39:51.082275037 +0100
-@@ -7,7 +7,7 @@
- CFLAGS+=-DWITH_ICONS
- # Uncomment this line if Openbox can display SVG icons 
- # Check SVG support with '$ ldd /usr/bin/openbox | grep svg', librsvg must appear..
--# CFLAGS+=-DWITH_SVG
-+CFLAGS+=-DWITH_SVG
- 
- prefix= /usr/local
- DESTDIR ?= $(prefix)
diff --git a/pkgs/applications/misc/openbox-menu/default.nix b/pkgs/applications/misc/openbox-menu/default.nix
deleted file mode 100644
index d55359b66401..000000000000
--- a/pkgs/applications/misc/openbox-menu/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  glib,
-  gtk2,
-  menu-cache,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "openbox-menu";
-  version = "0.8.0";
-
-  src = fetchurl {
-    url = "https://bitbucket.org/fabriceT/openbox-menu/downloads/${pname}-${version}.tar.bz2";
-    sha256 = "1hi4b6mq97y6ajq4hhsikbkk23aha7ikaahm92djw48mgj2f1w8l";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    glib
-    gtk2
-    menu-cache
-  ];
-
-  # Enables SVG support by uncommenting the Makefile
-  patches = [ ./000-enable-svg.patch ];
-
-  # The strip options are not recognized by Darwin.
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    sed -i -e '/strip -s/d' Makefile
-  '';
-
-  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
-
-  installFlags = [ "prefix=${placeholder "out"}" ];
-
-  meta = {
-    homepage = "http://fabrice.thiroux.free.fr/openbox-menu_en.html";
-    description = "Dynamic XDG menu generator for Openbox";
-    longDescription = ''
-      Openbox-menu is a pipemenu for Openbox window manager. It provides a
-      dynamic menu listing installed applications. Most of the work is done by
-      the LXDE library menu-cache.
-    '';
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.romildo ];
-    platforms = lib.platforms.unix;
-    mainProgram = "openbox-menu";
-  };
-}
diff --git a/pkgs/by-name/op/openbox-menu/000-enable-svg.patch b/pkgs/by-name/op/openbox-menu/000-enable-svg.patch
new file mode 100644
index 000000000000..dd6710f5cfc9
--- /dev/null
+++ b/pkgs/by-name/op/openbox-menu/000-enable-svg.patch
@@ -0,0 +1,11 @@
+--- a/Makefile.old	2013-12-11 06:39:44.397358610 +0100
++++ b/Makefile	2013-12-11 06:39:51.082275037 +0100
+@@ -7,7 +7,7 @@
+ CFLAGS+=-DWITH_ICONS
+ # Uncomment this line if Openbox can display SVG icons 
+ # Check SVG support with '$ ldd /usr/bin/openbox | grep svg', librsvg must appear..
+-# CFLAGS+=-DWITH_SVG
++CFLAGS+=-DWITH_SVG
+ 
+ prefix= /usr/local
+ DESTDIR ?= $(prefix)
diff --git a/pkgs/by-name/op/openbox-menu/package.nix b/pkgs/by-name/op/openbox-menu/package.nix
new file mode 100644
index 000000000000..cb2995c4146b
--- /dev/null
+++ b/pkgs/by-name/op/openbox-menu/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  gccStdenv,
+  fetchurl,
+  pkg-config,
+  glib,
+  gtk2,
+  menu-cache,
+}:
+
+gccStdenv.mkDerivation (finalAttrs: {
+  pname = "openbox-menu";
+  version = "0.8.0";
+
+  src = fetchurl {
+    url = "https://bitbucket.org/fabriceT/openbox-menu/downloads/openbox-menu-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-FPHghHwVES6bSBUqNeNRUA0x55pRQ0iwVMafhKtZJMI=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    glib
+    gtk2
+    menu-cache
+  ];
+
+  # Enables SVG support by uncommenting the Makefile
+  patches = [ ./000-enable-svg.patch ];
+
+  # The strip options are not recognized by Darwin.
+  postPatch = lib.optionalString gccStdenv.hostPlatform.isDarwin ''
+    sed -i -e '/strip -s/d' Makefile
+  '';
+
+  makeFlags = [ "CC=${gccStdenv.cc.targetPrefix}cc" ];
+
+  installFlags = [ "prefix=${placeholder "out"}" ];
+
+  meta = {
+    homepage = "http://fabrice.thiroux.free.fr/openbox-menu_en.html";
+    description = "Dynamic XDG menu generator for Openbox";
+    longDescription = ''
+      Openbox-menu is a pipemenu for Openbox window manager. It provides a
+      dynamic menu listing installed applications. Most of the work is done by
+      the LXDE library menu-cache.
+    '';
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.romildo ];
+    platforms = lib.platforms.unix;
+    mainProgram = "openbox-menu";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 566cb5480b7c..52daaab4b810 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11290,10 +11290,6 @@ with pkgs;
 
   openambit = qt5.callPackage ../applications/misc/openambit { };
 
-  openbox-menu = callPackage ../applications/misc/openbox-menu {
-    stdenv = gccStdenv;
-  };
-
   openbrf = libsForQt5.callPackage ../applications/misc/openbrf { };
 
   opencpn = callPackage ../applications/misc/opencpn {
