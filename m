From: "Elliot Berman" <eberman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cuda-samples: Add driver runpath to samples
Date: Wed, 12 Nov 2025 17:26:52 +0000
Message-ID: <460987.patch.cb1f7a1afab6@nixpkgs.nixlore.dev>
In-Reply-To: <460987@nixpkgs.nixlore.dev>
References: <460987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460987/commits/cb1f7a1afab6787094a76073c8eb6c95d1514f17
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some CUDA samples dlopen the userspace drivers instead of going through
libcuda (as part of being a sample/demo). Ensure these samples run by
patchelf'ing in the driver runpath.
---
 pkgs/development/cuda-modules/packages/cuda-samples.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/cuda-samples.nix b/pkgs/development/cuda-modules/packages/cuda-samples.nix
index ff231c8c8c89..37b87a9747d4 100644
--- a/pkgs/development/cuda-modules/packages/cuda-samples.nix
+++ b/pkgs/development/cuda-modules/packages/cuda-samples.nix
@@ -1,4 +1,5 @@
 {
+  autoAddDriverRunpath,
   backendStdenv,
   _cuda,
   cmake,
@@ -176,6 +177,7 @@ backendStdenv.mkDerivation (finalAttrs: {
     '';
 
   nativeBuildInputs = [
+    autoAddDriverRunpath
     cmake
     cuda_nvcc
   ];
