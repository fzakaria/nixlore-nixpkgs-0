From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycuda: remove cudatoolkit
Date: Mon, 28 Sep 2026 06:04:22 +0000
Message-ID: <567748.patch.481d93426461@nixpkgs.nixlore.dev>
In-Reply-To: <567748@nixpkgs.nixlore.dev>
References: <567748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567748/commits/481d934264615be75bcd3e949eda0c0ba8687b75
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/pycuda/default.nix         | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pycuda/default.nix b/pkgs/development/python-modules/pycuda/default.nix
index c2a3c43c9289..d05b24b45ba7 100644
--- a/pkgs/development/python-modules/pycuda/default.nix
+++ b/pkgs/development/python-modules/pycuda/default.nix
@@ -15,11 +15,21 @@
   python,
   mkDerivation,
   lib,
+  symlinkJoin,
 }:
 let
   compyte = import ./compyte.nix { inherit mkDerivation fetchFromGitHub; };
 
-  inherit (cudaPackages) cudatoolkit;
+  cudaRoot = symlinkJoin {
+    name = "pycuda-cuda-root";
+    paths = with cudaPackages; [
+      cuda_cudart
+      cuda_nvcc
+      (lib.getInclude cuda_profiler_api)
+      (lib.getInclude libcurand)
+      (lib.getLib libcurand)
+    ];
+  };
 in
 buildPythonPackage rec {
   pname = "pycuda";
@@ -36,7 +46,7 @@ buildPythonPackage rec {
                           --boost-lib-dir=${boost}/lib \
                           --no-use-shipped-boost \
                           --boost-python-libname=boost_python${major python.version}${minor python.version} \
-                          --cuda-root=${cudatoolkit}
+                          --cuda-root=${cudaRoot}
   '';
 
   postInstall = ''
@@ -66,7 +76,10 @@ buildPythonPackage rec {
     decorator
     appdirs
     six
-    cudatoolkit
+    cudaPackages.cuda_cudart
+    cudaPackages.cuda_nvcc
+    (lib.getInclude cudaPackages.cuda_profiler_api)
+    cudaPackages.libcurand
     compyte
     python
     mako
