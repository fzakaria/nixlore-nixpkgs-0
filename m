From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] magma: cleanup
Date: Wed, 06 Aug 2025 07:45:28 +0000
Message-ID: <431381.patch.68fe47444744@nixpkgs.nixlore.dev>
In-Reply-To: <431381@nixpkgs.nixlore.dev>
References: <431381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431381/commits/68fe474447444aee679af03a63435f7390abdaf2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magma/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ma/magma/package.nix b/pkgs/by-name/ma/magma/package.nix
index d290f3f67c97..2e6a94e91990 100644
--- a/pkgs/by-name/ma/magma/package.nix
+++ b/pkgs/by-name/ma/magma/package.nix
@@ -6,7 +6,6 @@
   cudaPackages,
   cudaSupport ? config.cudaSupport,
   fetchurl,
-  fetchpatch,
   gfortran,
   gpuTargets ? [ ], # Non-CUDA targets, that is HIP
   rocmPackages,
@@ -381,13 +380,13 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Matrix Algebra on GPU and Multicore Architectures";
-    license = licenses.bsd3;
+    license = lib.licenses.bsd3;
     homepage = "https://icl.utk.edu/magma/";
-    changelog = "https://github.com/icl-utk-edu/magma/blob/v${version}/ReleaseNotes";
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ connorbaker ];
+    changelog = "https://github.com/icl-utk-edu/magma/blob/v${finalAttrs.version}/ReleaseNotes";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ connorbaker ];
 
     # Cf. https://github.com/icl-utk-edu/magma/blob/v2.9.0/CMakeLists.txt#L24-L31
     broken =
