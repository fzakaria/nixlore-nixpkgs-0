From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atool: add desktop item for aunpack
Date: Sat, 04 Apr 2026 06:27:22 +0000
Message-ID: <506515.patch.693565f5b05d@nixpkgs.nixlore.dev>
In-Reply-To: <506515@nixpkgs.nixlore.dev>
References: <506515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506515/commits/693565f5b05daa9706727c34a8a305e9696c1ff1
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: cinereal <cinereal@riseup.net>
---
 pkgs/by-name/at/atool/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/by-name/at/atool/package.nix b/pkgs/by-name/at/atool/package.nix
index d3baea2bb87d..f709d3296a0a 100644
--- a/pkgs/by-name/at/atool/package.nix
+++ b/pkgs/by-name/at/atool/package.nix
@@ -4,6 +4,8 @@
   fetchurl,
   perl,
   bash,
+  makeDesktopItem,
+  copyDesktopItems,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -16,8 +18,33 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   buildInputs = [ perl ];
+  nativeBuildInputs = [ copyDesktopItems ];
   configureScript = "${bash}/bin/bash configure";
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "aunpack";
+      desktopName = "Aunpack";
+      exec = "atool -x %f";
+      terminal = true;
+      noDisplay = true;
+      mimeTypes = [
+        "application/gzip"
+        "application/x-7z-compressed"
+        "application/x-bzip2"
+        "application/x-compressed-tar"
+        "application/x-cpio"
+        "application/x-gtar"
+        "application/x-lha"
+        "application/x-lzop"
+        "application/x-tar"
+        "application/x-xz-compressed-tar"
+        "application/zip"
+        "application/x-rar"
+      ];
+    })
+  ];
+
   meta = {
     homepage = "https://www.nongnu.org/atool";
     description = "Archive command line helper";
