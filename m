From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsnav: fix build
Date: Sat, 14 Nov 2026 18:17:18 +0000
Message-ID: <588267.c6882081865@nixpkgs.nixlore.dev>
In-Reply-To: <588267@nixpkgs.nixlore.dev>
References: <588267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588267#issuecomment-6882081865
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, the problem is that the C++ sources will have std::lerp available, while the C sources do not. So the easiest fix is:
```diff
diff --git a/pkgs/by-name/fs/fsnav/package.nix b/pkgs/by-name/fs/fsnav/package.nix
index 9f23761b157d..7b0851d7e41a 100644
--- a/pkgs/by-name/fs/fsnav/package.nix
+++ b/pkgs/by-name/fs/fsnav/package.nix
@@ -22,6 +22,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Bt1QRqtJkVFR1uMzmB3OUyqyzUyJdQyQdbMOfMyWJOc=";
   };
 
+  patches = [
+    ./gcc-16.patch
+  ];
+
+  postPatch = ''
+    mv src/vmath/vmath.c src/vmath/vmath.cc
+    substituteInPlace Makefile --replace-fail O3 O2
+  '';
+
   nativeBuildInputs = [
     pkg-config
   ];
@@ -43,6 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
     "CXX=${stdenv.cc.targetPrefix}c++"
   ];
 
+  enableParallelBuilding = true;
+
   preInstall = ''
     mkdir -p $out/bin
     mkdir -p $out/share/fsnav
```
With a `gcc-16.patch`:
```
diff --git a/src/vmath/vmath.c b/src/vmath/vmath.c
index 0cb816e..7d113f1 100644
--- a/src/vmath/vmath.c
+++ b/src/vmath/vmath.c
@@ -1,5 +1,6 @@
 #include <stdlib.h>
 #include <math.h>
+#include <cmath>
 #include "vmath.h"
 
 /** Numerical calculation of integrals using simpson's rule */
diff --git a/src/vmath/vmath.h b/src/vmath/vmath.h
index 6046baf..c512dcd 100644
--- a/src/vmath/vmath.h
+++ b/src/vmath/vmath.h
@@ -44,8 +44,6 @@ static inline vec3_t sphrand(scalar_t rad);
 scalar_t integral(scalar_t (*f)(scalar_t), scalar_t low, scalar_t high, int samples);
 scalar_t gaussian(scalar_t x, scalar_t mean, scalar_t sdev);
 
-static inline scalar_t lerp(scalar_t a, scalar_t b, scalar_t t);
-
 scalar_t bspline(scalar_t a, scalar_t b, scalar_t c, scalar_t d, scalar_t t);
 scalar_t catmull_rom_spline(scalar_t a, scalar_t b, scalar_t c, scalar_t d, scalar_t t);
 scalar_t bezier(scalar_t a, scalar_t b, scalar_t c, scalar_t d, scalar_t t);
diff --git a/src/vmath/vmath.inl b/src/vmath/vmath.inl
index e790480..013b3cb 100644
--- a/src/vmath/vmath.inl
+++ b/src/vmath/vmath.inl
@@ -21,9 +21,3 @@ static inline vec3_t sphrand(scalar_t rad)
 	res.z = rad * cos(phi);
 	return res;
 }
-
-/** linear interpolation */
-static inline scalar_t lerp(scalar_t a, scalar_t b, scalar_t t)
-{
-	return a + (b - a) * t;
-}
```
This follows nixpkgs policy to not include unmerged PRs as fetchpatch
