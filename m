From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mvapich: modernize
Date: Sun, 04 Oct 2026 15:56:20 +0000
Message-ID: <570206.patch.cfa1dcf6c5b4@nixpkgs.nixlore.dev>
In-Reply-To: <570206@nixpkgs.nixlore.dev>
References: <570206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570206/commits/cfa1dcf6c5b4f74dcb200b041f1dea4ef2ff76ce
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/mv/mvapich/package.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mv/mvapich/package.nix b/pkgs/by-name/mv/mvapich/package.nix
index cd180edb0808..8f2f0b25fd2e 100644
--- a/pkgs/by-name/mv/mvapich/package.nix
+++ b/pkgs/by-name/mv/mvapich/package.nix
@@ -10,6 +10,7 @@
   perl,
   gfortran,
   slurm,
+  testers,
   openssh,
   hwloc,
   zlib,
@@ -43,9 +44,12 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "mvapich";
   version = "4.1";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
     url = "https://mvapich.cse.ohio-state.edu/download/mvapich/mv2/mvapich-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-JaU9NyW2aeLGSBWPt8n8WxOIlT86L5SXSFhsRH0OQ+4=";
+    hash = "sha256-JaU9NyW2aeLGSBWPt8n8WxOIlT86L5SXSFhsRH0OQ+4=";
   };
 
   outputs = [
@@ -59,6 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     bison
     makeWrapper
     gfortran
+    perl
     python3
     removeReferencesTo
   ]
@@ -81,8 +86,11 @@ stdenv.mkDerivation (finalAttrs: {
     rdma-core
     libfabric
   ]
-  ++ lib.optional useSlurm slurm
-  ++ lib.optionals cudaSupport [ cudaPackages.cuda_cudart ]
+  ++ lib.optionals useSlurm [ slurm ]
+  ++ lib.optionals cudaSupport [
+    cudaPackages.cuda_cudart
+    cudaPackages.cuda_nvcc
+  ]
   ++ lib.optionals rocmSupport (
     with rocmPackages;
     [
@@ -152,12 +160,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit cudaSupport rocmSupport;
+    tests = {
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+    };
   };
 
   meta = {
     description = "MPI-3.1 implementation optimized for Infiband and OmniPath transport";
     homepage = "https://mvapich.cse.ohio-state.edu";
     license = lib.licenses.bsd3;
+    pkgConfigModules = [ "mvapich" ];
     maintainers = [ lib.maintainers.markuskowa ];
     platforms = lib.platforms.linux;
   };
