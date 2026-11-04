From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] feh: add desktop item
Date: Wed, 04 Nov 2026 06:25:09 +0000
Message-ID: <583017.patch.36fdf70be24b@nixpkgs.nixlore.dev>
In-Reply-To: <583017@nixpkgs.nixlore.dev>
References: <583017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583017/commits/36fdf70be24b8b8513470a7415a0b277b568737c
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feh/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/by-name/fe/feh/package.nix b/pkgs/by-name/fe/feh/package.nix
index 7ec25a91d322..5ed91c0ef031 100644
--- a/pkgs/by-name/fe/feh/package.nix
+++ b/pkgs/by-name/fe/feh/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  makeDesktopItem,
   makeWrapper,
   libxt,
   libxinerama,
@@ -54,6 +55,32 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional stdenv.hostPlatform.isDarwin "verscmp=0"
   ++ lib.optional enableAutoreload "inotify=1";
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "feh";
+      desktopName = "feh";
+      comment = "Light-weight image viewer";
+      exec = "feh %F";
+      icon = "feh";
+      noDisplay = true;
+      terminal = false;
+      mimeTypes = [
+        "image/avif"
+        "image/bmp"
+        "image/gif"
+        "image/heic"
+        "image/heif"
+        "image/jpeg"
+        "image/jxl"
+        "image/png"
+        "image/svg+xml"
+        "image/tiff"
+        "image/webp"
+      ];
+      categories = [ "Utility" ];
+    })
+  ];
+
   installTargets = [ "install" ];
   postInstall = ''
     wrapProgram "$out/bin/feh" --prefix PATH : "${
