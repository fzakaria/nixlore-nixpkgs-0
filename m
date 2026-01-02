From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libjxl: fix MinGW cross build
Date: Fri, 02 Jan 2026 20:15:22 +0000
Message-ID: <476355.patch.ee54da80f845@nixpkgs.nixlore.dev>
In-Reply-To: <476355@nixpkgs.nixlore.dev>
References: <476355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476355/commits/ee54da80f8456818d1be1f7c736b4b4207580675
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use build-machine tooling in nativeBuildInputs for cross builds and avoid running target executables directly.

When an emulator (wine) is available, update the gdk-pixbuf loaders cache via the emulator and make the step non-fatal.
---
 pkgs/by-name/li/libjxl/package.nix | 43 ++++++++++++++++++++----------
 1 file changed, 29 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/li/libjxl/package.nix b/pkgs/by-name/li/libjxl/package.nix
index baafab3033bf..d95412b10a08 100644
--- a/pkgs/by-name/li/libjxl/package.nix
+++ b/pkgs/by-name/li/libjxl/package.nix
@@ -16,12 +16,12 @@
   gdk-pixbuf,
   openexr,
   pkg-config,
-  makeWrapper,
   zlib,
   asciidoc,
   graphviz,
   doxygen,
   python3,
+  buildPackages,
   lcms2,
   enablePlugins ? true,
 }:
@@ -51,17 +51,19 @@ stdenv.mkDerivation rec {
   strictDeps = true;
 
   nativeBuildInputs = [
-    cmake
-    pkg-config
-    gdk-pixbuf
-    makeWrapper
-    asciidoc
-    doxygen
-    python3
+    buildPackages.cmake
+    buildPackages.pkg-config
+    buildPackages.asciidoc
+    buildPackages.doxygen
+    buildPackages.python3
+  ]
+  ++ lib.optionals (enablePlugins && stdenv.hostPlatform == stdenv.buildPlatform) [
+    # Provides the `makeWrapper` shell function (no $out/bin/makeWrapper).
+    buildPackages.makeWrapper
   ];
 
   depsBuildBuild = [
-    graphviz
+    buildPackages.graphviz
   ];
 
   # Functionality not currently provided by this package
@@ -163,11 +165,24 @@ stdenv.mkDerivation rec {
   '';
 
   postInstall =
-    lib.optionalString enablePlugins ''
-      GDK_PIXBUF_MODULEDIR="$out/${gdk-pixbuf.moduleDir}" \
-      GDK_PIXBUF_MODULE_FILE="$out/${loadersPath}" \
-        gdk-pixbuf-query-loaders --update-cache
-    ''
+    lib.optionalString enablePlugins (
+      lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
+        GDK_PIXBUF_MODULEDIR="$out/${gdk-pixbuf.moduleDir}" \
+        GDK_PIXBUF_MODULE_FILE="$out/${loadersPath}" \
+          ${gdk-pixbuf.dev}/bin/gdk-pixbuf-query-loaders --update-cache
+      ''
+      + lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
+        # Cross builds can't run target executables directly; try via emulator.
+        # In our environment wine may still be incomplete, so don't hard-fail.
+        export HOME="$TMPDIR/home"
+        export WINEPREFIX="$TMPDIR/wineprefix"
+        mkdir -p "$HOME" "$WINEPREFIX"
+
+        GDK_PIXBUF_MODULEDIR="$out/${gdk-pixbuf.moduleDir}" \
+        GDK_PIXBUF_MODULE_FILE="$out/${loadersPath}" \
+          ${stdenv.hostPlatform.emulator buildPackages} ${gdk-pixbuf.dev}/bin/gdk-pixbuf-query-loaders --update-cache || true
+      ''
+    )
     # Cross-compiled gdk-pixbuf doesn't support thumbnailers
     + lib.optionalString (enablePlugins && stdenv.hostPlatform == stdenv.buildPlatform) ''
       mkdir -p "$out/bin"
