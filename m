From: "user.name" <gammieduncan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cudaPackages: patch for issue#434096
Date: Fri, 12 Sep 2025 21:20:27 +0000
Message-ID: <442479.patch.bb3443a8b7dc@nixpkgs.nixlore.dev>
In-Reply-To: <442479@nixpkgs.nixlore.dev>
References: <442479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442479/commits/bb3443a8b7dca10bd2abc928d5dbbc46ba7e20d3
X-GitHub-Login: gammieduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/packages/saxpy/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/saxpy/package.nix b/pkgs/development/cuda-modules/packages/saxpy/package.nix
index 5e3c2bb168ad..cb3d8bcead65 100644
--- a/pkgs/development/cuda-modules/packages/saxpy/package.nix
+++ b/pkgs/development/cuda-modules/packages/saxpy/package.nix
@@ -43,6 +43,15 @@ backendStdenv.mkDerivation {
   cmakeFlags = [
     (lib.cmakeBool "CMAKE_VERBOSE_MAKEFILE" true)
     (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" flags.cmakeCudaArchitecturesString)
+    (lib.cmakeBool "CMAKE_SKIP_INSTALL_RPATH" false)
+    (lib.cmakeBool "CMAKE_SKIP_RPATH" false)
+    (lib.cmakeBool "CMAKE_INSTALL_RPATH_USE_LINK_PATH" true)
+    (lib.cmakeFeature "CMAKE_INSTALL_RPATH" (
+      lib.makeLibraryPath [
+        (getLib libcublas)
+        cuda_cudart
+      ]
+    ))
   ];
 
   passthru.gpuCheck = saxpy.overrideAttrs (_: {
