From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] image_optim: qualify lib attributes
Date: Tue, 04 Nov 2025 14:39:21 +0000
Message-ID: <458489.patch.7f66bad3fa6c@nixpkgs.nixlore.dev>
In-Reply-To: <458489@nixpkgs.nixlore.dev>
References: <458489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458489/commits/7f66bad3fa6cef2d551d65a5e8b69a712dd2214b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/image_optim/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/im/image_optim/package.nix b/pkgs/by-name/im/image_optim/package.nix
index 28d8b62a1864..adfd5b2b4c3a 100644
--- a/pkgs/by-name/im/image_optim/package.nix
+++ b/pkgs/by-name/im/image_optim/package.nix
@@ -75,7 +75,7 @@ bundlerApp {
 
   passthru.updateScript = bundlerUpdateScript "image_optim";
 
-  meta = with lib; {
+  meta = {
     description = "Optimize images using multiple utilities";
     longDescription = ''
       Command line tool and ruby interface to optimize (lossless compress,
@@ -84,11 +84,11 @@ bundlerApp {
       jpegtran, optipng, oxipng, pngcrush, pngout, pngquant, svgo)
     '';
     homepage = "https://github.com/toy/image_optim";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       nicknovitski
     ];
-    platforms = platforms.all;
+    platforms = lib.platforms.all;
     mainProgram = "image_optim";
   };
 }
