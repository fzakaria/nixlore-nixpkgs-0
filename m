From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] cgal: propagate boost
Date: Sat, 04 Oct 2025 14:59:01 +0000
Message-ID: <448555.patch.9b48e6f7ccb3@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/9b48e6f7ccb31be01d8bdb164d3da794cd44bc20
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cg/cgal/package.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cg/cgal/package.nix b/pkgs/by-name/cg/cgal/package.nix
index 8ccae7b37b7e..e475e253adeb 100644
--- a/pkgs/by-name/cg/cgal/package.nix
+++ b/pkgs/by-name/cg/cgal/package.nix
@@ -6,6 +6,7 @@
   boost,
   gmp,
   mpfr,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -17,19 +18,32 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-8wxb58JaKj6iS8y6q1z2P6/aY8AnnzTX5/izISgh/tY=";
   };
 
+  patches = [ ./cgal_path.patch ];
+
+  nativeBuildInputs = [ cmake ];
+
   # note: optional component libCGAL_ImageIO would need zlib and opengl;
   #   there are also libCGAL_Qt{3,4} omitted ATM
   buildInputs = [
-    boost
     gmp
     mpfr
   ];
-  nativeBuildInputs = [ cmake ];
 
-  patches = [ ./cgal_path.patch ];
+  propagatedBuildInputs = [
+    boost
+  ];
 
   doCheck = false;
 
+  passthru = {
+    tests = {
+      cmake-config = testers.hasCmakeConfigModules {
+        moduleNames = [ "CGAL" ];
+        package = finalAttrs.finalPackage;
+      };
+    };
+  };
+
   meta = {
     description = "Computational Geometry Algorithms Library";
     homepage = "http://cgal.org";
