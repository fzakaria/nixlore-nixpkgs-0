From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.cuda-bindings: derive substitutions from each release patch
Date: Wed, 02 Dec 2026 22:09:31 +0000
Message-ID: <596826.patch.aa5c18d95898@nixpkgs.nixlore.dev>
In-Reply-To: <596826@nixpkgs.nixlore.dev>
References: <596826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596826/commits/aa5c18d958989b212ba7730ded49b7738128d31e
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep library paths in the shared package expression and let each patch name the ones it uses. This removes the duplicate lists from the seven release descriptions and keeps unused toolkit libraries lazy.

Assisted-by: Codex
---
 .../python-modules/cuda-bindings/12_9.nix     | 16 +---------
 .../python-modules/cuda-bindings/13_0.nix     | 14 +--------
 .../python-modules/cuda-bindings/13_1.nix     | 15 +---------
 .../python-modules/cuda-bindings/13_2.nix     | 16 +---------
 .../python-modules/cuda-bindings/13_3.nix     | 16 +---------
 .../python-modules/cuda-bindings/13_4.nix     | 17 +----------
 .../python-modules/cuda-bindings/13_5.nix     | 17 +----------
 .../python-modules/cuda-bindings/default.nix  | 29 +++++++++----------
 8 files changed, 21 insertions(+), 119 deletions(-)

diff --git a/pkgs/development/python-modules/cuda-bindings/12_9.nix b/pkgs/development/python-modules/cuda-bindings/12_9.nix
index 9578583e75b4..e743ccf507e8 100644
--- a/pkgs/development/python-modules/cuda-bindings/12_9.nix
+++ b/pkgs/development/python-modules/cuda-bindings/12_9.nix
@@ -1,22 +1,8 @@
-{
-  replaceVars,
-  cudaLibPaths,
-}:
 {
   version = "12.9.7";
   sourceHash = "sha256-782NIynBe3YiBozwt6c/K60wOXwEJlRllLXyC9+XQLc=";
 
-  nvidiaLibsPatch = replaceVars ./patch-nvidia-libs-paths_12_9.patch {
-    inherit (cudaLibPaths)
-      libcudart
-      libcufile
-      libnvfatbin
-      libnvjitlink
-      libnvml
-      libnvrtc
-      libnvvm
-      ;
-  };
+  nvidiaLibsPatch = ./patch-nvidia-libs-paths_12_9.patch;
 
   pythonImportsCheck = [
     "cuda.bindings.nvfatbin"
diff --git a/pkgs/development/python-modules/cuda-bindings/13_0.nix b/pkgs/development/python-modules/cuda-bindings/13_0.nix
index d3cbcc6120cb..08093bb8a431 100644
--- a/pkgs/development/python-modules/cuda-bindings/13_0.nix
+++ b/pkgs/development/python-modules/cuda-bindings/13_0.nix
@@ -1,20 +1,8 @@
-{
-  replaceVars,
-  cudaLibPaths,
-}:
 {
   version = "13.0.3";
   sourceHash = "sha256-Uq1oQWtilocQPh6cZ3P/L/L6caCHv17u1y67sm5fhhA=";
 
-  nvidiaLibsPatch = replaceVars ./patch-nvidia-libs-paths_13_0.patch {
-    inherit (cudaLibPaths)
-      libcudart
-      libcufile
-      libnvjitlink
-      libnvrtc
-      libnvvm
-      ;
-  };
+  nvidiaLibsPatch = ./patch-nvidia-libs-paths_13_0.patch;
 
   postPatch = ''
     substituteInPlace pyproject.toml \
diff --git a/pkgs/development/python-modules/cuda-bindings/13_1.nix b/pkgs/development/python-modules/cuda-bindings/13_1.nix
index 882b1632cec6..7b57820dd8d3 100644
--- a/pkgs/development/python-modules/cuda-bindings/13_1.nix
+++ b/pkgs/development/python-modules/cuda-bindings/13_1.nix
@@ -1,21 +1,8 @@
-{
-  replaceVars,
-  cudaLibPaths,
-}:
 {
   version = "13.1.1";
   sourceHash = "sha256-AvIw2G4EGWsX7PxFGxzECXhwkbwYslHzRdUArTNf7jE=";
 
-  nvidiaLibsPatch = replaceVars ./patch-nvidia-libs-paths_13_1.patch {
-    inherit (cudaLibPaths)
-      libcudart
-      libcufile
-      libnvjitlink
-      libnvml
-      libnvrtc
-      libnvvm
-      ;
-  };
+  nvidiaLibsPatch = ./patch-nvidia-libs-paths_13_1.patch;
 
   pythonImportsCheck = [
     "cuda.bindings._nvml"
diff --git a/pkgs/development/python-modules/cuda-bindings/13_2.nix b/pkgs/development/python-modules/cuda-bindings/13_2.nix
index c120085cd946..27736be3e949 100644
--- a/pkgs/development/python-modules/cuda-bindings/13_2.nix
+++ b/pkgs/development/python-modules/cuda-bindings/13_2.nix
@@ -1,22 +1,8 @@
-{
-  replaceVars,
-  cudaLibPaths,
-}:
 {
   version = "13.2.0";
   sourceHash = "sha256-l3/FleN2MSpEw2g4b+t4qduOHvZWW74D6sv+h/0xmws=";
 
-  nvidiaLibsPatch = replaceVars ./patch-nvidia-libs-paths_13_2.patch {
-    inherit (cudaLibPaths)
-      libcudart
-      libcufile
-      libnvfatbin
-      libnvjitlink
-      libnvml
-      libnvrtc
-      libnvvm
-      ;
-  };
+  nvidiaLibsPatch = ./patch-nvidia-libs-paths_13_2.patch;
 
   pythonImportsCheck = [
     "cuda.bindings.nvfatbin"
diff --git a/pkgs/development/python-modules/cuda-bindings/13_3.nix b/pkgs/development/python-modules/cuda-bindings/13_3.nix
index 84e2144f150b..af59139ac889 100644
--- a/pkgs/development/python-modules/cuda-bindings/13_3.nix
+++ b/pkgs/development/python-modules/cuda-bindings/13_3.nix
@@ -1,22 +1,8 @@
-{
-  replaceVars,
-  cudaLibPaths,
-}:
 {
   version = "13.3.1";
   sourceHash = "sha256-k8ZNWw2ZpNepcWzv8TJfoxSGVn6HUCYfamEDESIcUQY=";
 
-  nvidiaLibsPatch = replaceVars ./patch-nvidia-libs-paths_13_3.patch {
-    inherit (cudaLibPaths)
-      libcudart
-      libcufile
-      libnvfatbin
-      libnvjitlink
-      libnvml
-      libnvrtc
-      libnvvm
-      ;
-  };
+  nvidiaLibsPatch = ./patch-nvidia-libs-paths_13_3.patch;
 
   # Remove cuda-pathfinder from build-system requirements
   postPatch = ''
diff --git a/pkgs/development/python-modules/cuda-bindings/13_4.nix b/pkgs/development/python-modules/cuda-bindings/13_4.nix
index 3c5a9ea4ac6c..73ad4df81405 100644
--- a/pkgs/development/python-modules/cuda-bindings/13_4.nix
+++ b/pkgs/development/python-modules/cuda-bindings/13_4.nix
@@ -1,23 +1,8 @@
-{
-  replaceVars,
-  cudaLibPaths,
-}:
 {
   version = "13.4.4";
   sourceHash = "sha256-XO9yKpae5HfgaEQneSQNgf5Pm8WpS0YNRIi6IZDpiZI=";
 
-  nvidiaLibsPatch = replaceVars ./patch-nvidia-libs-paths_13_4.patch {
-    inherit (cudaLibPaths)
-      libcudart
-      libcudla
-      libcufile
-      libnvfatbin
-      libnvjitlink
-      libnvml
-      libnvrtc
-      libnvvm
-      ;
-  };
+  nvidiaLibsPatch = ./patch-nvidia-libs-paths_13_4.patch;
 
   # Remove cuda-pathfinder from build-system requirements
   postPatch = ''
diff --git a/pkgs/development/python-modules/cuda-bindings/13_5.nix b/pkgs/development/python-modules/cuda-bindings/13_5.nix
index 43281e807c0e..19eb36d0c31b 100644
--- a/pkgs/development/python-modules/cuda-bindings/13_5.nix
+++ b/pkgs/development/python-modules/cuda-bindings/13_5.nix
@@ -1,7 +1,3 @@
-{
-  replaceVars,
-  cudaLibPaths,
-}:
 {
   version = "13.5.0";
   # The CUDA 13 bindings moved to their own source root in 13.5
@@ -9,18 +5,7 @@
   sourceDir = "cuda_bindings_13";
   sourceHash = "sha256-9cQS4WFXkR4BynrfdPaeG3+oFd4DPMJt3E+zPyTixJQ=";
 
-  nvidiaLibsPatch = replaceVars ./patch-nvidia-libs-paths_13_5.patch {
-    inherit (cudaLibPaths)
-      libcudart
-      libcudla
-      libcufile
-      libnvfatbin
-      libnvjitlink
-      libnvml
-      libnvrtc
-      libnvvm
-      ;
-  };
+  nvidiaLibsPatch = ./patch-nvidia-libs-paths_13_5.patch;
 
   # Remove cuda-pathfinder from build-system requirements
   postPatch = ''
diff --git a/pkgs/development/python-modules/cuda-bindings/default.nix b/pkgs/development/python-modules/cuda-bindings/default.nix
index 4f16a584b185..746d9eca2c8a 100644
--- a/pkgs/development/python-modules/cuda-bindings/default.nix
+++ b/pkgs/development/python-modules/cuda-bindings/default.nix
@@ -47,25 +47,24 @@ let
       if cudaOlder "13.0" then "${cudaPackages.cuda_nvcc}/nvvm" else lib.getLib cudaPackages.libnvvm;
   };
 
+  # The bindings and toolkit share a major.minor version. Their patch releases differ.
   versionSpecificAttrs =
-    let
-      args = {
-        inherit replaceVars cudaLibPaths;
-      };
-    in
     {
-      # cuda-bindings patch versions DO NOT correspond to cuda toolkits' own path versions.
-      # Only major.minor is supposed to match
-      "12.9" = import ./12_9.nix args;
-      "13.0" = import ./13_0.nix args;
-      "13.1" = import ./13_1.nix args;
-      "13.2" = import ./13_2.nix args;
-      "13.3" = import ./13_3.nix args;
-      "13.4" = import ./13_4.nix args;
-      "13.5" = import ./13_5.nix args;
+      "12.9" = import ./12_9.nix;
+      "13.0" = import ./13_0.nix;
+      "13.1" = import ./13_1.nix;
+      "13.2" = import ./13_2.nix;
+      "13.3" = import ./13_3.nix;
+      "13.4" = import ./13_4.nix;
+      "13.5" = import ./13_5.nix;
     }
     .${cudaVersion} or (throw "Unsupported cuda-bindings version: ${cudaVersion}");
 
+  # Each release patch names the libraries it uses. replaceVars rejects unknown placeholders.
+  inherit (versionSpecificAttrs) nvidiaLibsPatch;
+  patchText = builtins.readFile nvidiaLibsPatch;
+  patchPaths = lib.filterAttrs (name: _: lib.hasInfix "@${name}@" patchText) cudaLibPaths;
+
   inherit (cudaPackages) cudaOlder cudaAtLeast;
 in
 buildPythonPackage (finalAttrs: {
@@ -94,7 +93,7 @@ buildPythonPackage (finalAttrs: {
   patchFlags = [ "-p2" ];
 
   patches = [
-    versionSpecificAttrs.nvidiaLibsPatch
+    (replaceVars nvidiaLibsPatch patchPaths)
   ];
 
   sourceRoot = "${finalAttrs.src.name}/${versionSpecificAttrs.sourceDir or "cuda_bindings"}";
