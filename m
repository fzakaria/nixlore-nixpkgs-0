From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ale-py: add missing nvcc to fix CUDA build
Date: Mon, 06 Jul 2026 15:52:30 +0000
Message-ID: <538995.patch.f844f24dc59d@nixpkgs.nixlore.dev>
In-Reply-To: <538995@nixpkgs.nixlore.dev>
References: <538995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538995/commits/f844f24dc59dd43f1c8dc03c228b31ec646dfbd3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ale-py/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/ale-py/default.nix b/pkgs/development/python-modules/ale-py/default.nix
index ec10c5decc26..e10dd2713436 100644
--- a/pkgs/development/python-modules/ale-py/default.nix
+++ b/pkgs/development/python-modules/ale-py/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  config,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -17,6 +18,9 @@
   opencv,
   zlib,
 
+  # nativeBuildInputs
+  cudaPackages,
+
   # dependencies
   numpy,
 
@@ -49,6 +53,11 @@ buildPythonPackage (finalAttrs: {
     jax
   ];
 
+  nativeBuildInputs = lib.optionals config.cudaSupport [
+    # Required by opencv's cmake
+    cudaPackages.cuda_nvcc
+  ];
+
   # disable lto on darwin, cmake cannot find llvm-ar
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace src/ale/CMakeLists.txt \
