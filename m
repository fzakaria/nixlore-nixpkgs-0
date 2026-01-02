From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picoscope: use wrapGAppsHook3 instead of manual wrapping
Date: Fri, 02 Jan 2026 01:24:31 +0000
Message-ID: <476093.patch.c6e7c2844420@nixpkgs.nixlore.dev>
In-Reply-To: <476093@nixpkgs.nixlore.dev>
References: <476093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476093/commits/c6e7c2844420c35b2ae862299b6f9d11a99cf646
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picoscope/package.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/pi/picoscope/package.nix b/pkgs/by-name/pi/picoscope/package.nix
index faa6999bdbd4..cfb7551e2aa5 100644
--- a/pkgs/by-name/pi/picoscope/package.nix
+++ b/pkgs/by-name/pi/picoscope/package.nix
@@ -11,12 +11,12 @@
   libcap,
   librsvg,
   libusb1,
-  makeWrapper,
   openssl,
   patchelf,
   stdenv,
   systemdMinimal,
   onetbb,
+  wrapGAppsHook3,
   writeTextDir,
 }:
 
@@ -27,6 +27,7 @@ let
   libraryPath = lib.makeLibraryPath libraries;
   libraries = [
     gdk-pixbuf
+    glib
     glibc
     gtk3
     icu
@@ -39,8 +40,6 @@ let
     onetbb
   ];
 
-  gdkLoadersCache = "${gdk-pixbuf.out}/${gdk-pixbuf.moduleDir}.cache";
-
 in
 stdenv.mkDerivation {
   pname = "picoscope";
@@ -56,9 +55,11 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     dpkg
-    makeWrapper
+    wrapGAppsHook3
   ];
 
+  dontWrapGApps = true;
+
   buildInputs = libraries;
 
   installPhase = ''
@@ -78,17 +79,13 @@ stdenv.mkDerivation {
 
     # LD_LIBRARY_PATH: not strictly needed for the main exe (rpath already covers it), but required
     # for dlopened plugins that ignore rpath or use absolute sonames.
-    # GDK_PIXBUF_MODULE_FILE: points gdk-pixbuf to Nix’s loader cache so image loaders (gif/svg/png)
-    # come from our matched version, not the host. This fixes the “g_module_*” symbol errors.
-    # GIO_MODULE_DIR: restricts GIO to GLib’s core modules only (no dconf/gvfs host bleed-through).
     # SSL_CERT_DIR/SSL_CERT_FILE: Gives OpenSSL a known CA bundle so any HTTPS inside the app works
     # without querying host paths.
     makeWrapper $out/lib/PicoScope.GTK $out/bin/picoscope \
       --set LD_LIBRARY_PATH "$out/lib:${libraryPath}" \
-      --set GDK_PIXBUF_MODULE_FILE "${gdkLoadersCache}" \
-      --set GIO_MODULE_DIR "${glib.out}/lib/gio/modules" \
       --set SSL_CERT_DIR "${cacert}/etc/ssl/certs" \
-      --set SSL_CERT_FILE "${cacert}/etc/ssl/certs/ca-bundle.crt"
+      --set SSL_CERT_FILE "${cacert}/etc/ssl/certs/ca-bundle.crt" \
+      ''${gappsWrapperArgs[@]}
     runHook postInstall
   '';
 
