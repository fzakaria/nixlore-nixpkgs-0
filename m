From: "Mihai Fufezan" <mihai@fufexan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] hyprpaper: remove propagated deps
Date: Tue, 10 Nov 2026 17:53:04 +0000
Message-ID: <586289.patch.64328270ad52@nixpkgs.nixlore.dev>
In-Reply-To: <586289@nixpkgs.nixlore.dev>
References: <586289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586289/commits/64328270ad52053197ace1412accc08fe7b6abb7
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprpaper/package.nix | 18 +-----------------
 1 file changed, 1 insertion(+), 17 deletions(-)

diff --git a/pkgs/by-name/hy/hyprpaper/package.nix b/pkgs/by-name/hy/hyprpaper/package.nix
index 70f9252f8963..044867a41f67 100644
--- a/pkgs/by-name/hy/hyprpaper/package.nix
+++ b/pkgs/by-name/hy/hyprpaper/package.nix
@@ -7,18 +7,12 @@
   hyprwire,
   pkg-config,
   wayland-scanner,
-  aquamarine,
-  cairo,
   expat,
   file,
   fribidi,
-  hyprgraphics,
   hyprlang,
-  hyprutils,
   hyprtoolkit,
-  libGL,
   libdatrie,
-  libdrm,
   libjpeg,
   libjxl,
   libselinux,
@@ -26,9 +20,7 @@
   libthai,
   libwebp,
   libxdmcp,
-  pango,
   pcre2,
-  wayland,
   wayland-protocols,
   util-linux,
   versionCheckHook,
@@ -59,18 +51,12 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    aquamarine
-    cairo
     expat
     file
     fribidi
-    hyprgraphics
     hyprlang
-    hyprutils
     hyprtoolkit
-    libGL
     libdatrie
-    libdrm
     libjpeg
     libjxl
     libselinux
@@ -78,9 +64,7 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
     libthai
     libwebp
     libxdmcp
-    pango
     pcre2
-    wayland
     wayland-protocols
     util-linux
   ];
@@ -96,7 +80,7 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
     description = "Blazing fast wayland wallpaper utility";
     license = lib.licenses.bsd3;
     teams = [ lib.teams.hyprland ];
-    inherit (wayland.meta) platforms;
+    inherit (hyprtoolkit.meta) platforms;
     broken = gcc16Stdenv.hostPlatform.isDarwin;
     mainProgram = "hyprpaper";
   };
