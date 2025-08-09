From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] virglrenderer: update `meta` attributes
Date: Sat, 09 Aug 2025 04:51:35 +0000
Message-ID: <432171.patch.4704387db26b@nixpkgs.nixlore.dev>
In-Reply-To: <432171@nixpkgs.nixlore.dev>
References: <432171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432171/commits/4704387db26b048def40eec1bf1564df8b2964c5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/virglrenderer/package.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/vi/virglrenderer/package.nix b/pkgs/by-name/vi/virglrenderer/package.nix
index 9bbd7582d6a7..0456ca04ee1d 100644
--- a/pkgs/by-name/vi/virglrenderer/package.nix
+++ b/pkgs/by-name/vi/virglrenderer/package.nix
@@ -70,15 +70,14 @@ stdenv.mkDerivation rec {
     };
   };
 
-  meta = with lib; {
-    description = "Virtual 3D GPU library that allows a qemu guest to use the host GPU for accelerated 3D rendering";
-    mainProgram = "virgl_test_server";
-    homepage = "https://virgil3d.github.io/";
-    license = licenses.mit;
-    platforms = platforms.unix;
-    maintainers = [
-      maintainers.xeji
-      maintainers.normalcea
+  meta = {
+    description = "Virtual 3D GPU for use inside QEMU virtual machines";
+    homepage = "https://docs.mesa3d.org/drivers/virgl";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      normalcea
     ];
+    mainProgram = "virgl_test_server";
+    platforms = lib.platforms.unix;
   };
 }
