From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] openblas: test pkg-config and cmake module presence
Date: Sat, 07 Mar 2026 09:02:01 +0000
Message-ID: <497493.patch.02d96bd27789@nixpkgs.nixlore.dev>
In-Reply-To: <497493@nixpkgs.nixlore.dev>
References: <497493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497493/commits/02d96bd27789ee782db5d6183cc66de4f5b7feea
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/openblas/default.nix    | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index 77af9fe00cbd..89a6e3a4a90b 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -37,6 +37,7 @@
   opencv,
   python3,
   openmp ? null,
+  testers,
 }:
 
 let
@@ -334,6 +335,13 @@ stdenv.mkDerivation (finalAttrs: {
       octave
       opencv
       ;
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+    cmake = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+      moduleNames = [ "OpenBLAS" ];
+    };
   };
 
   meta = {
@@ -342,5 +350,11 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/OpenMathLib/OpenBLAS";
     platforms = lib.attrNames configs;
     maintainers = with lib.maintainers; [ ttuegel ];
+    pkgConfigModules = [
+      "openblas"
+      "blas"
+      "cblas"
+      "lapack"
+    ];
   };
 })
