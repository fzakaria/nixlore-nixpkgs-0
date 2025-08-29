From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wpaperd: remove with lib
Date: Fri, 29 Aug 2025 02:51:09 +0000
Message-ID: <438101.patch.d9a645707702@nixpkgs.nixlore.dev>
In-Reply-To: <438101@nixpkgs.nixlore.dev>
References: <438101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438101/commits/d9a645707702ec05e39ee1beb630f3708a476886
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wpaperd/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wp/wpaperd/package.nix b/pkgs/by-name/wp/wpaperd/package.nix
index b0579b1ff983..921e6abc113e 100644
--- a/pkgs/by-name/wp/wpaperd/package.nix
+++ b/pkgs/by-name/wp/wpaperd/package.nix
@@ -54,7 +54,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       installManPage ${targetDir}/man/*.1 man/*.5
     '';
 
-  meta = with lib; {
+  meta = {
     description = "Minimal wallpaper daemon for Wayland";
     longDescription = ''
       It allows the user to choose a different image for each output (aka for each monitor)
@@ -63,9 +63,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
       displayed will be changed with another random one.
     '';
     homepage = "https://github.com/danyspin97/wpaperd";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
       DPDmancul
       fsnkty
     ];
