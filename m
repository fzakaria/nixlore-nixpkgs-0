From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] tecnoballz: add desktop entry and darwin app bundle
Date: Sat, 05 Dec 2026 10:47:41 +0000
Message-ID: <597884.patch.79b6fbcca4ab@nixpkgs.nixlore.dev>
In-Reply-To: <597884@nixpkgs.nixlore.dev>
References: <597884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597884/commits/79b6fbcca4ab2db5a9ddd1cf7bf44c60204cc299
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/te/tecnoballz/package.nix | 54 +++++++++++++++++++++++++-
 1 file changed, 53 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/tecnoballz/package.nix b/pkgs/by-name/te/tecnoballz/package.nix
index c9bdd9f51784..dc2b4d1dc3cc 100644
--- a/pkgs/by-name/te/tecnoballz/package.nix
+++ b/pkgs/by-name/te/tecnoballz/package.nix
@@ -2,8 +2,12 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchurl,
   autoconf,
   automake,
+  copyDesktopItems,
+  desktopToDarwinBundle,
+  makeDesktopItem,
   pkg-config,
   SDL,
   SDL_mixer,
@@ -13,6 +17,13 @@
   unstableGitUpdater,
 }:
 
+let
+  # upstream has no icon; Debian's is GPL-3+ like the game
+  icon = fetchurl {
+    url = "https://salsa.debian.org/games-team/tecnoballz/-/raw/5dc24424bacf06f69daf428963cd59f0d87d8145/debian/tecnoballz.xpm";
+    hash = "sha256-2i5mDXxZNWx8Gh58g6oh6lLHlqt4fzMHr9Y4/YqcAuM=";
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "tecnoballz";
   version = "0.93.1-unstable-2016-05-14";
@@ -27,7 +38,11 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     autoconf
     automake
+    copyDesktopItems
     pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    desktopToDarwinBundle
   ];
 
   buildInputs = [
@@ -60,10 +75,47 @@ stdenv.mkDerivation (finalAttrs: {
     "scoredir=$(TMPDIR)"
   ];
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+  postInstall = ''
+    install -Dm644 ${icon} $out/share/icons/hicolor/32x32/apps/tecnoballz.xpm
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
     mv $out/bin/tecnoballz-bin $out/bin/tecnoballz
+
+    # desktopToDarwinBundle skips scaling once it finds the 32x32 icon, so
+    # give it every size; point filtering keeps the pixel art sharp
+    for size in 16 32 128 256 512; do
+      for scale in 1 2; do
+        [[ $size$scale == 321 ]] && continue
+        dir=''${size}x''${size}
+        [[ $scale == 2 ]] && dir+=@2
+        px=$((size * scale))
+        mkdir -p $out/share/icons/hicolor/$dir/apps
+        magick ${icon} -filter point -resize ''${px}x''${px} \
+          $out/share/icons/hicolor/$dir/apps/tecnoballz.png
+      done
+    done
   '';
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "tecnoballz";
+      exec = "tecnoballz";
+      icon = "tecnoballz";
+      desktopName = "TecnoballZ";
+      comment = "Play an Arkanoid-like game";
+      categories = [
+        "Game"
+        "ArcadeGame"
+      ];
+      keywords = [
+        "arkanoid"
+        "arcade"
+        "futuristic"
+        "amiga"
+      ];
+    })
+  ];
+
   passthru.updateScript = unstableGitUpdater { };
 
   meta = {
