From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zaz: add darwin app bundle
Date: Sat, 05 Dec 2026 07:47:37 +0000
Message-ID: <597835.patch.ac73bb38291b@nixpkgs.nixlore.dev>
In-Reply-To: <597835@nixpkgs.nixlore.dev>
References: <597835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597835/commits/ac73bb38291bf868ad2b24e4769910c85c77e253
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/za/zaz/package.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/by-name/za/zaz/package.nix b/pkgs/by-name/za/zaz/package.nix
index 1dda97080ae3..5c1dc9b9c493 100644
--- a/pkgs/by-name/za/zaz/package.nix
+++ b/pkgs/by-name/za/zaz/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  desktopToDarwinBundle,
   SDL,
   SDL_image,
   libgbm,
@@ -35,6 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    desktopToDarwinBundle
   ];
   buildInputs = [
     (lib.getDev SDL)
@@ -75,6 +79,23 @@ stdenv.mkDerivation (finalAttrs: {
     "ZAZ_LIBS+=-Wl,-framework,Cocoa"
   ];
 
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # desktopToDarwinBundle only looks for icons in share/icons and would blur
+    # the 64x64 icon when scaling it up; point filtering keeps the pixels sharp
+    for size in 16 32 128 256 512; do
+      for scale in 1 2; do
+        dir=''${size}x''${size}
+        [[ $scale == 2 ]] && dir+=@2
+        px=$((size * scale))
+        filter=()
+        if ((px > 64)); then filter=(-filter point); fi
+        mkdir -p $out/share/icons/hicolor/$dir/apps
+        magick $out/share/pixmaps/zaz.xpm "''${filter[@]}" -resize ''${px}x''${px} \
+          $out/share/icons/hicolor/$dir/apps/zaz.png
+      done
+    done
+  '';
+
   meta = {
     description = "Puzzle game about arranging balls in triplets, like Luxor, Zuma, or Puzzle Bobble";
     homepage = "https://zaz.sourceforge.net/";
