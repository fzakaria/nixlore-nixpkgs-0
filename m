From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ratpoints: 2.1.3.p4 -> 2.2.2
Date: Sat, 18 Oct 2025 05:37:28 +0000
Message-ID: <453125.patch.3343a0087523@nixpkgs.nixlore.dev>
In-Reply-To: <453125@nixpkgs.nixlore.dev>
References: <453125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453125/commits/3343a0087523bb631b7949f5c07ee033db4a49a7
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ratpoints/package.nix | 30 +++++++++++++++++----------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ra/ratpoints/package.nix b/pkgs/by-name/ra/ratpoints/package.nix
index 8caba2276334..0481b3935aef 100644
--- a/pkgs/by-name/ra/ratpoints/package.nix
+++ b/pkgs/by-name/ra/ratpoints/package.nix
@@ -2,25 +2,33 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
+  texliveSmall,
+  writableTmpDirAsHomeHook,
   gmp,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ratpoints";
-  version = "2.1.3.p4";
+  version = "2.2.2";
 
   src = fetchurl {
-    url = "http://www.mathe2.uni-bayreuth.de/stoll/programs/ratpoints-${version}.tar.gz";
-    sha256 = "0zhad84sfds7izyksbqjmwpfw4rvyqk63yzdjd3ysd32zss5bgf4";
+    url = "https://www.mathe2.uni-bayreuth.de/stoll/programs/ratpoints-${finalAttrs.version}.tar.gz";
+    hash = "sha256-2A4VIhkKHhIvey3i78Je+qyQf1XzdjXY2t3Q0Yqv/ZM=";
   };
 
   enableParallelBuilding = true;
 
-  patches = [
-    (fetchpatch {
-      url = "https://raw.githubusercontent.com/sagemath/sage/1615f58890e8f9881c4228c78a6b39b9aab1303a/build/pkgs/ratpoints/patches/sturm_and_rp_private.patch";
-      sha256 = "0q3wajncyfr3gahd8gwk9x7g56zw54lpywrl63lqk7drkf60mrcl";
-    })
+  nativeBuildInputs = [
+    (texliveSmall.withPackages (
+      ps: with ps; [
+        charter
+        comment
+        cyrillic
+        preprint
+        titlesec
+        xypic
+      ]
+    ))
+    writableTmpDirAsHomeHook
   ];
 
   buildInputs = [ gmp ];
@@ -42,4 +50,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     homepage = "http://www.mathe2.uni-bayreuth.de/stoll/programs/";
   };
-}
+})
