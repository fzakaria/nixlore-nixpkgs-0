From: "DeimElias" <deimelias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] freerdp: add wayland flag option
Date: Tue, 06 Jan 2026 06:53:24 +0000
Message-ID: <477371.patch.b0f74ec3d39e@nixpkgs.nixlore.dev>
In-Reply-To: <477371@nixpkgs.nixlore.dev>
References: <477371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477371/commits/b0f74ec3d39ec981d9da4aa3d3c47103d6794bf7
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 27bd47bd5ba3885b701fe5b290c5070b87f2a49b)
---
 pkgs/by-name/fr/freerdp/package.nix | 47 +++++++++++++++++------------
 1 file changed, 27 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index 5849c95d5838..6fbed14ff9dc 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -56,6 +56,7 @@
   buildServer ? true,
   nocaps ? false,
   withUnfree ? false,
+  withWaylandSupport ? false,
   withSDL2 ? false,
 
   # tries to compile and run generate_argument_docbook.c
@@ -166,26 +167,32 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
     (lib.cmakeFeature "DOCBOOKXSL_DIR" "${docbook-xsl-nons}/xml/xsl/docbook")
   ]
-  ++ lib.mapAttrsToList lib.cmakeBool {
-    BUILD_TESTING = false; # false is recommended by upstream
-    WITH_CAIRO = cairo != null;
-    WITH_CUPS = cups != null;
-    WITH_FAAC = withUnfree && faac != null;
-    WITH_FAAD2 = faad2 != null;
-    WITH_FUSE = stdenv.hostPlatform.isLinux && fuse3 != null;
-    WITH_JPEG = libjpeg_turbo != null;
-    WITH_KRB5 = libkrb5 != null;
-    WITH_OPENH264 = openh264 != null;
-    WITH_OPUS = libopus != null;
-    WITH_OSS = false;
-    WITH_MANPAGES = withManPages;
-    WITH_PCSC = pcsclite != null;
-    WITH_PULSE = libpulseaudio != null;
-    WITH_SERVER = buildServer;
-    WITH_WEBVIEW = false; # avoid introducing webkit2gtk-4.0
-    WITH_VAAPI = false; # false is recommended by upstream
-    WITH_X11 = true;
-  }
+  ++ lib.mapAttrsToList lib.cmakeBool (
+    {
+      BUILD_TESTING = false; # false is recommended by upstream
+      WITH_CAIRO = cairo != null;
+      WITH_CUPS = cups != null;
+      WITH_FAAC = withUnfree && faac != null;
+      WITH_FAAD2 = faad2 != null;
+      WITH_FUSE = stdenv.hostPlatform.isLinux && fuse3 != null;
+      WITH_JPEG = libjpeg_turbo != null;
+      WITH_KRB5 = libkrb5 != null;
+      WITH_OPENH264 = openh264 != null;
+      WITH_OPUS = libopus != null;
+      WITH_OSS = false;
+      WITH_MANPAGES = withManPages;
+      WITH_PCSC = pcsclite != null;
+      WITH_PULSE = libpulseaudio != null;
+      WITH_SERVER = buildServer;
+      WITH_WEBVIEW = false; # avoid introducing webkit2gtk-4.0
+      WITH_VAAPI = false; # false is recommended by upstream
+    }
+    // lib.filterAttrs (name: value: value) {
+      # Only select one
+      WITH_X11 = !withWaylandSupport;
+      WITH_WAYLAND = withWaylandSupport;
+    }
+  )
   ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     (lib.cmakeBool "SDL_USE_COMPILED_RESOURCES" false)
   ];
