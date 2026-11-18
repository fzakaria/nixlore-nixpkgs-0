From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytorch3d: unbreak
Date: Wed, 18 Nov 2026 15:39:15 +0000
Message-ID: <589965.patch.a2c1319b9a13@nixpkgs.nixlore.dev>
In-Reply-To: <589965@nixpkgs.nixlore.dev>
References: <589965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589965/commits/a2c1319b9a13577e7a6b60f1472260ed65c74a36
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cxx broke after a pytorch bump which now requires c++20 or later.
I left nvcc stuff at `-std=c++17`.

fixes https://hydra.nixos.org/build/353191341
---
 .../python-modules/pytorch3d/default.nix         | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytorch3d/default.nix b/pkgs/development/python-modules/pytorch3d/default.nix
index 40dbfd754a58..1c0c0cff535b 100644
--- a/pkgs/development/python-modules/pytorch3d/default.nix
+++ b/pkgs/development/python-modules/pytorch3d/default.nix
@@ -30,6 +30,14 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     hash = "sha256-k+hqAy0T5ZReJ8jWuKJ/VTzjqd4qo8rrcFo8y4LJhhY=";
   };
 
+  # pytorch3d assumes c++17, pytorch now requires c++20 or later
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail \
+        'extra_compile_args = {"cxx": ["-std=c++17"]}' \
+        'extra_compile_args = {"cxx": ["-std=c++20"]}'
+  '';
+
   nativeBuildInputs = lib.optionals cudaSupport [
     cudaPackages.cuda_nvcc
   ];
@@ -62,7 +70,13 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pythonImportsCheck = [ "pytorch3d" ];
 
   passthru.tests.rotations-cuda =
-    cudaPackages.writeGpuTestPython { libraries = ps: [ ps.pytorch3d ]; }
+    cudaPackages.writeGpuTestPython
+      {
+        libraries = ps: [
+          ps.numpy
+          ps.pytorch3d
+        ];
+      }
       ''
         import pytorch3d.transforms as p3dt
 
