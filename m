From: "DeimElias" <deimelias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] freerdp: wrap SDL2 client to use native wayland
Date: Sat, 17 Jan 2026 18:27:06 +0000
Message-ID: <481111.patch.40fb154fb9f8@nixpkgs.nixlore.dev>
In-Reply-To: <481111@nixpkgs.nixlore.dev>
References: <481111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481111/commits/40fb154fb9f8149cb3935bc013910a2704912d82
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since X11 is the default https://wiki.libsdl.org/SDL2/FAQUsingSDL

(cherry picked from commit 045fecff99630ec381f8c271356aa04ac622c64e)
---
 pkgs/by-name/fr/freerdp/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index abd837005833..ed58757fa33f 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -58,6 +58,7 @@
   withUnfree ? false,
   withWaylandSupport ? false,
   withSDL2 ? false,
+  makeWrapper,
 
   # tries to compile and run generate_argument_docbook.c
   withManPages ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
@@ -104,6 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     wayland-scanner
     writableTmpDirAsHomeHook
+    makeWrapper
   ];
 
   buildInputs = [
@@ -206,6 +208,11 @@ stdenv.mkDerivation (finalAttrs: {
     ]
   );
 
+  postFixup = lib.optionalString (withWaylandSupport && withSDL2) ''
+    wrapProgram $out/bin/sdl2-freerdp \
+      --set SDL_VIDEODRIVER wayland
+  '';
+
   passthru.tests = {
     inherit remmina;
     inherit gnome-remote-desktop;
