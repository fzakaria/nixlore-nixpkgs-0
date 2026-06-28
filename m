From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flashinfer: fix build error
Date: Sun, 28 Jun 2026 11:34:50 +0000
Message-ID: <536267.patch.e6fd3763f791@nixpkgs.nixlore.dev>
In-Reply-To: <536267@nixpkgs.nixlore.dev>
References: <536267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536267/commits/e6fd3763f791f7140f395e27000f12db9e0f7aa2
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flashinfer/default.nix       | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/flashinfer/default.nix b/pkgs/development/python-modules/flashinfer/default.nix
index 674de1be6b1e..114e34421791 100644
--- a/pkgs/development/python-modules/flashinfer/default.nix
+++ b/pkgs/development/python-modules/flashinfer/default.nix
@@ -21,6 +21,7 @@
 
   # dependencies
   click,
+  cuda-tile,
   einops,
   numpy,
   nvidia-cutlass-dsl,
@@ -60,12 +61,14 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
 
   dontUseCmakeConfigure = true;
 
-  buildInputs = with cudaPackages; [
-    cccl
-    cuda_cudart
-    libcublas
-    libcurand
-  ];
+  buildInputs =
+    (with cudaPackages; [
+      cccl
+      cuda_cudart
+      libcublas
+      libcurand
+    ])
+    ++ [ cuda-tile ];
 
   # FlashInfer offers two installation modes:
   #
@@ -104,7 +107,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     tqdm
   ];
 
-  doCheck = "TODO";
+  doCheck = true;
 
   meta = {
     broken = !cudaSupport;
