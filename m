From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] whisperx: use triton from torch to avoid conflicts when using torch-bin
Date: Sat, 26 Sep 2026 10:51:12 +0000
Message-ID: <567144.patch.a91902496f59@nixpkgs.nixlore.dev>
In-Reply-To: <567144@nixpkgs.nixlore.dev>
References: <567144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567144/commits/a91902496f59be7bcb3f485eef71c547192a6fd7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/bin/default.nix    | 2 +-
 pkgs/development/python-modules/torch/source/default.nix | 1 +
 pkgs/development/python-modules/whisperx/default.nix     | 3 +--
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/torch/bin/default.nix b/pkgs/development/python-modules/torch/bin/default.nix
index a12c853714b0..14a041c2a60f 100644
--- a/pkgs/development/python-modules/torch/bin/default.nix
+++ b/pkgs/development/python-modules/torch/bin/default.nix
@@ -174,7 +174,7 @@ buildPythonPackage {
 
   # Expose mostly the same attrs as the source build to stay compatible
   passthru = {
-    inherit cudaPackages;
+    inherit cudaPackages triton;
     cudaSupport = stdenv.hostPlatform.isLinux;
     rocmSupport = false;
     cudaCapabilities = lib.optionals stdenv.hostPlatform.isLinux cudaPackages.flags.cudaCapabilities;
diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 13a39f523951..38a21e39562d 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -775,6 +775,7 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     cudaCapabilities = if cudaSupport then supportedCudaCapabilities else [ ];
     # At least for 1.10.2 `torch.fft` is unavailable unless BLAS provider is MKL. This attribute allows for easy detection of its availability.
     blasProvider = blas.provider;
+    triton = _tritonEffective;
     # To help debug when a package is broken due to CUDA support
     inherit brokenConditions;
     tests = callPackage ../tests {
diff --git a/pkgs/development/python-modules/whisperx/default.nix b/pkgs/development/python-modules/whisperx/default.nix
index a69600afbce7..980e5160a090 100644
--- a/pkgs/development/python-modules/whisperx/default.nix
+++ b/pkgs/development/python-modules/whisperx/default.nix
@@ -21,7 +21,6 @@
   torchcodec,
   torchvision,
   transformers,
-  triton,
 
   # native packages
   ffmpeg,
@@ -86,7 +85,7 @@ buildPythonPackage (finalAttrs: {
     transformers
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [
-    triton
+    torch.triton
   ];
 
   # No python tests in repository
