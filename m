From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.triton: move env vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 22:10:51 +0000
Message-ID: <492269.patch.26f4ee1e7361@nixpkgs.nixlore.dev>
In-Reply-To: <492269@nixpkgs.nixlore.dev>
References: <492269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492269/commits/26f4ee1e7361c088015e334d72219ecb738cebf9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/triton/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
index fcc9e19d3dc8..8ac1ee801182 100644
--- a/pkgs/development/python-modules/triton/default.nix
+++ b/pkgs/development/python-modules/triton/default.nix
@@ -151,12 +151,6 @@ buildPythonPackage (finalAttrs: {
     setuptools
   ];
 
-  NIX_CFLAGS_COMPILE = lib.optionals cudaSupport [
-    # Pybind11 started generating strange errors since python 3.12. Observed only in the CUDA branch.
-    # https://gist.github.com/SomeoneSerge/7d390b2b1313957c378e99ed57168219#file-gistfile0-txt-L1042
-    "-Wno-stringop-overread"
-  ];
-
   preConfigure =
     # Ensure that the build process uses the requested number of cores
     ''
@@ -171,6 +165,12 @@ buildPythonPackage (finalAttrs: {
     CC = lib.getExe' cudaPackages.backendStdenv.cc "cc";
     CXX = lib.getExe' cudaPackages.backendStdenv.cc "c++";
 
+    NIX_CFLAGS_COMPILE = toString [
+      # Pybind11 started generating strange errors since python 3.12. Observed only in the CUDA branch.
+      # https://gist.github.com/SomeoneSerge/7d390b2b1313957c378e99ed57168219#file-gistfile0-txt-L1042
+      "-Wno-stringop-overread"
+    ];
+
     # TODO: Unused because of how TRITON_OFFLINE_BUILD currently works (subject to change)
     TRITON_PTXAS_PATH = lib.getExe' cudaPackages.cuda_nvcc "ptxas"; # Make sure cudaPackages is the right version each update (See python/setup.py)
     TRITON_CUOBJDUMP_PATH = lib.getExe' cudaPackages.cuda_cuobjdump "cuobjdump";
