From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hmcl: add wayland support (via gtk3)
Date: Wed, 28 Jan 2026 16:12:36 +0000
Message-ID: <484770.patch.004f68787649@nixpkgs.nixlore.dev>
In-Reply-To: <484770@nixpkgs.nixlore.dev>
References: <484770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484770/commits/004f68787649ea44278a52fe6690b34604f7070b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6b64768821c9d53bd7185cc7fcac0e151a717853)
---
 pkgs/by-name/hm/hmcl/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix
index 12b4f490c425..7517d06373bb 100644
--- a/pkgs/by-name/hm/hmcl/package.nix
+++ b/pkgs/by-name/hm/hmcl/package.nix
@@ -35,8 +35,8 @@
   libpulseaudio,
   gobject-introspection,
   callPackage,
+  gtk3,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "hmcl";
   version = "3.9.2";
@@ -147,6 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpulseaudio
     wayland
     alsa-lib
+    gtk3
   ];
 
   installPhase = ''
@@ -175,6 +176,7 @@ stdenv.mkDerivation (finalAttrs: {
   postFixup = ''
     makeShellWrapper ${hmclJdk}/bin/java $out/bin/hmcl \
       --add-flags "-jar $out/lib/hmcl/hmcl-terracotta-patch.jar" \
+      --add-flags "-Djdk.gtk.version=3" \
       --set LD_LIBRARY_PATH ${lib.makeLibraryPath finalAttrs.runtimeDeps} \
       --prefix PATH : "${
         lib.makeBinPath (minecraftJdks ++ lib.optional stdenv.hostPlatform.isLinux xorg.xrandr)
