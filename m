From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enblend-enfuse: fix version, clean up
Date: Thu, 30 Jul 2026 00:35:24 +0000
Message-ID: <547260.patch.00bd694555cd@nixpkgs.nixlore.dev>
In-Reply-To: <547260@nixpkgs.nixlore.dev>
References: <547260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547260/commits/00bd694555cdb0a674f277051345b24a4c025dab
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enblend-enfuse/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/enblend-enfuse/package.nix b/pkgs/by-name/en/enblend-enfuse/package.nix
index 4991a48059cc..33996aabba69 100644
--- a/pkgs/by-name/en/enblend-enfuse/package.nix
+++ b/pkgs/by-name/en/enblend-enfuse/package.nix
@@ -22,12 +22,15 @@
 
 stdenv.mkDerivation {
   pname = "enblend-enfuse";
-  version = "unstable-2022-03-06";
+  version = "4.3-unstable-2022-03-06";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchhg {
     url = "http://hg.code.sf.net/p/enblend/code";
     rev = "0f423c72e51872698fe2985ca3bd453961ffe4e0";
-    sha256 = "sha256-0gCUSdg3HR3YeIbOByEBCZh2zGlYur6DeCOzUM53fdc=";
+    hash = "sha256-0gCUSdg3HR3YeIbOByEBCZh2zGlYur6DeCOzUM53fdc=";
   };
 
   buildInputs = [
@@ -60,6 +63,6 @@ stdenv.mkDerivation {
     homepage = "https://enblend.sourceforge.net/";
     description = "Blends away the seams in a panoramic image mosaic using a multiresolution spline";
     license = lib.licenses.gpl2Plus;
-    platforms = with lib.platforms; linux;
+    platforms = lib.platforms.linux;
   };
 }
