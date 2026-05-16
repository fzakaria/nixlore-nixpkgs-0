From: "Lennart Kolmodin" <kolmodin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librsvg: fix gdk-pixbuf SVG loader on Darwin
Date: Sat, 16 May 2026 13:06:16 +0000
Message-ID: <520909.patch.8712fba8b817@nixpkgs.nixlore.dev>
In-Reply-To: <520909@nixpkgs.nixlore.dev>
References: <520909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520909/commits/8712fba8b817ce32f25a07a0e3d9b2010517d4d1
X-GitHub-Login: kolmodin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meson installs the loader as a .dylib but gdk-pixbuf-query-loaders
only scans *.so, so the generated cache silently has no SVG entry.
Mirror the workaround in gdk-pixbuf's own derivation: patch the
binary, rename to .so, then regenerate the cache before merging.

Fixes inkscape on macOS, which crashed on startup when GTK tried to
render an SVG icon and gdk-pixbuf had no SVG loader registered.
---
 pkgs/by-name/li/librsvg/package.nix | 31 +++++++++++++++++++++++------
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/librsvg/package.nix b/pkgs/by-name/li/librsvg/package.nix
index 333015e1927c..c8c8c2030204 100644
--- a/pkgs/by-name/li/librsvg/package.nix
+++ b/pkgs/by-name/li/librsvg/package.nix
@@ -156,12 +156,31 @@ stdenv.mkDerivation (finalAttrs: {
     let
       emulator = stdenv.hostPlatform.emulator buildPackages;
     in
-    lib.optionalString withPixbufLoader ''
-      # Merge gdkpixbuf and librsvg loaders
-      GDK_PIXBUF=$out/${gdk-pixbuf.binaryDir}
-      cat ${lib.getLib gdk-pixbuf}/${gdk-pixbuf.binaryDir}/loaders.cache $GDK_PIXBUF/loaders.cache > $GDK_PIXBUF/loaders.cache.tmp
-      mv $GDK_PIXBUF/loaders.cache.tmp $GDK_PIXBUF/loaders.cache
-    ''
+    lib.optionalString withPixbufLoader (
+      lib.optionalString stdenv.hostPlatform.isDarwin ''
+        # meson installs the SVG loader as a .dylib with a stale @rpath/build-dir
+        # install_name, and gdk-pixbuf-query-loaders only scans *.so — so the
+        # generated cache silently has no SVG entry on Darwin. Mirror the
+        # workaround in gdk-pixbuf's package.nix: patch the binary, rename it
+        # to .so, then regenerate librsvg's cache before merging it.
+        for f in $out/${gdk-pixbuf.binaryDir}/loaders/*.dylib; do
+          install_name_tool \
+            -id $f \
+            -change @rpath/librsvg-2.2.dylib $out/lib/librsvg-2.2.dylib \
+            $f
+          mv $f ''${f%.dylib}.so
+        done
+        GDK_PIXBUF_MODULEDIR=$out/${gdk-pixbuf.binaryDir}/loaders \
+          ${emulator} ${lib.getDev gdk-pixbuf}/bin/gdk-pixbuf-query-loaders \
+          > $out/${gdk-pixbuf.binaryDir}/loaders.cache
+      ''
+      + ''
+        # Merge gdkpixbuf and librsvg loaders
+        GDK_PIXBUF=$out/${gdk-pixbuf.binaryDir}
+        cat ${lib.getLib gdk-pixbuf}/${gdk-pixbuf.binaryDir}/loaders.cache $GDK_PIXBUF/loaders.cache > $GDK_PIXBUF/loaders.cache.tmp
+        mv $GDK_PIXBUF/loaders.cache.tmp $GDK_PIXBUF/loaders.cache
+      ''
+    )
     + lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
       installShellCompletion --cmd rsvg-convert \
         --bash <(${emulator} $out/bin/rsvg-convert --completion bash) \
