From: "neutralinsomniac" <neutralinsomniac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethack: 3.6.7 -> 5.0.0
Date: Thu, 04 Jun 2026 11:43:50 +0000
Message-ID: <516017.c4621819302@nixpkgs.nixlore.dev>
In-Reply-To: <516017@nixpkgs.nixlore.dev>
References: <516017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516017#issuecomment-4621819302
X-GitHub-Login: neutralinsomniac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks great! Just a couple things:
1. We can keep ENHANCED_SYMBOLS enabled if we make the 2 fonts that nethack-x11 wants available to it.
2. Currently this outputs all three nethack variants as `bin/nethack` instead of `bin/nethack-x11` and `bin/nethack-qt` which prevents us from installing multiple variants at the same time (the old package maintained this split).

Here's a diff that addresses both issues, meant to be applied on top of @DaGenix's `nethack-cross-compile` branch (since those changes are legitimately required to fix cross compilation):
```
diff --git a/pkgs/by-name/ne/nethack/package.nix b/pkgs/by-name/ne/nethack/package.nix
index 0ecec40a11..37e5507a37 100644
--- a/pkgs/by-name/ne/nethack/package.nix
+++ b/pkgs/by-name/ne/nethack/package.nix
@@ -16,6 +16,9 @@
   libxpm,
   bdftopcf,
   mkfontdir,
+  xset,
+  font-misc-misc,
+  font-adobe-75dpi,
   pkg-config,
   qt5,
   copyDesktopItems,
@@ -35,6 +38,16 @@
     coreutils
     less
   ];
+
+  # The X11 interface loads core X bitmap fonts by XLFD: the "fixed" font for
+  # the map and menus (the iso10646-1 variant is used for ENHANCED_SYMBOLS) and
+  # adobe "times" for the tombstone. NixOS's X server doesn't have these on its
+  # font path by default, so we make the launcher add them at startup, the same
+  # way upstream's nethack.sh does for its own bundled font.
+  x11FontPath = lib.concatStringsSep "," [
+    "${font-misc-misc}/share/fonts/X11/misc"
+    "${font-adobe-75dpi}/share/fonts/X11/75dpi"
+  ];
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -135,7 +148,6 @@
         -DCOMPRESS_EXTENSION=\\".gz\\",' \
       -i sys/unix/hints/macOS.500
     sed -e '/define CHDIR/d' \
-        -e '/define ENHANCED_SYMBOLS/d' \
         -i include/config.h
     sed \
       -e 's,AR=.*,AR := $(AR) rcu,' \
@@ -144,8 +156,7 @@
     sed \
       -e 's,AR =.*,AR := $(AR),' \
       -i sys/unix/Makefile.src
-    ${lib.optionalString qtMode
-      ''
+    ${lib.optionalString qtMode ''
       sed \
         -e 's,^QTDIR *=.*,QTDIR=${qt5.qtbase.dev},' \
         -e 's,PKG_CONFIG_PATH=$(QTDIR)/lib/pkgconfig,,' \
@@ -155,8 +166,7 @@
               QTDIR=${qt5.qtbase.dev},' \
         -e 's,PKG_CONFIG_PATH=$(QTDIR)/lib/pkgconfig,,' \
         -i sys/unix/hints/macOS.500
-      ''
-    }
+    ''}
     ${lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform)
       # If we're cross-compiling, replace the paths to the data generation tools
       # with the ones from the build platform's nethack package, since we can't
@@ -209,10 +219,15 @@
     RUNDIR=\$(mktemp -d)
 
     cleanup() {
-      rm -rf \$RUNDIR
+      rm -rf \$RUNDIR${lib.optionalString x11Mode ''
+
+        ${xset}/bin/xset -fp ${x11FontPath} >/dev/null 2>&1 || true''}
     }
     trap cleanup EXIT
-
+    ${lib.optionalString x11Mode ''
+      ${xset}/bin/xset +fp ${x11FontPath} >/dev/null 2>&1 || true
+      ${xset}/bin/xset fp rehash >/dev/null 2>&1 || true
+    ''}
     cd \$RUNDIR
     for i in ${userDir}/*; do
       ln -s \$i \$(basename \$i)
@@ -228,12 +243,12 @@
     fi
     EOF
     chmod +x $out/bin/nethack
-    ${lib.optionalString (!x11Mode && !qtMode && (stdenv.buildPlatform == stdenv.hostPlatform))
-      ''
+    ${lib.optionalString x11Mode "mv $out/bin/nethack $out/bin/nethack-x11"}
+    ${lib.optionalString qtMode "mv $out/bin/nethack $out/bin/nethack-qt"}
+    ${lib.optionalString (!x11Mode && !qtMode && (stdenv.buildPlatform == stdenv.hostPlatform)) ''
       install -Dm 555 util/makedefs -t $out/libexec/nethack/
       install -Dm 555 util/dlb -t $out/libexec/nethack/
-      ''
-    }
+    ''}
   '';
 
   desktopItems = lib.optionals (x11Mode || qtMode) [
@@ -262,6 +277,12 @@
     license = lib.licenses.ngpl;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ olduser101 ];
-    mainProgram = "nethack";
+    mainProgram =
+      if x11Mode then
+        "nethack-x11"
+      else if qtMode then
+        "nethack-qt"
+      else
+        "nethack";
   };
 })
```
