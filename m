From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.cuda-tile: use cudaPackages.cuda_tileiras
Date: Thu, 08 Oct 2026 23:18:04 +0000
Message-ID: <571916.patch.3ee35c8711e8@nixpkgs.nixlore.dev>
In-Reply-To: <571916@nixpkgs.nixlore.dev>
References: <571916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571916/commits/3ee35c8711e8f40f3c01ece8ff7ea40de5dd916d
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cuTile looks for tileiras in the nvidia-cuda-tileiras Python package,
PATH, and $CUDA_HOME/bin, and finally in /usr/local/cuda*. Replace the
last with cudaPackages.cuda_tileiras when it is available (CUDA 13.1+),
so kernels can be compiled without any additional setup, and drop the
empty tileiras extra, which only stood in for that Python package.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../python-modules/cuda-tile/default.nix          | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/cuda-tile/default.nix b/pkgs/development/python-modules/cuda-tile/default.nix
index a47e2bbf8fd2..222c16d2a24e 100644
--- a/pkgs/development/python-modules/cuda-tile/default.nix
+++ b/pkgs/development/python-modules/cuda-tile/default.nix
@@ -71,6 +71,14 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
   # Manually inject the library version
   + ''
     echo "${finalAttrs.version}" >src/cuda/tile/VERSION
+  ''
+  # Use tileiras from Nixpkgs instead of searching for it in /usr/local/cuda*, which is the last place cuTile looks
+  # (after the nvidia-cuda-tileiras Python package, PATH, and $CUDA_HOME/bin).
+  + lib.optionalString cudaPackages.cuda_tileiras.meta.available ''
+    substituteInPlace src/cuda/tile/_compile.py \
+      --replace-fail \
+        "for toolkit_path in _get_default_cuda_toolkit_paths():" \
+        "for toolkit_path in [\"${lib.getBin cudaPackages.cuda_tileiras}\"]:"
   '';
 
   build-system = [
@@ -96,13 +104,6 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     typing-extensions
   ];
 
-  optional-dependencies = {
-    tileiras = [
-      # unpackaged as it doesn't make sense to have it in nixpkgs
-      # cuda-toolkit
-    ];
-  };
-
   pythonImportsCheck = [ "cuda.tile" ];
 
   nativeCheckInputs = [
