From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtorch-bin: fix the passthru test with cudaSupport
Date: Mon, 07 Dec 2026 22:40:41 +0000
Message-ID: <598986.patch.951236d2e3a5@nixpkgs.nixlore.dev>
In-Reply-To: <598986@nixpkgs.nixlore.dev>
References: <598986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598986/commits/951236d2e3a5556e3afc727bf6f27deaf8cc6800
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/by-name/li/libtorch-bin/test/default.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libtorch-bin/test/default.nix b/pkgs/by-name/li/libtorch-bin/test/default.nix
index 01ae0e7d2c97..cd573e405eb1 100644
--- a/pkgs/by-name/li/libtorch-bin/test/default.nix
+++ b/pkgs/by-name/li/libtorch-bin/test/default.nix
@@ -10,7 +10,12 @@
   cudaPackages ? { },
 }:
 let
-  inherit (cudaPackages) cudatoolkit cudnn;
+  inherit (cudaPackages)
+    cuda_cudart
+    cuda_nvcc
+    cudatoolkit
+    cudnn
+    ;
 
   cudatoolkit_joined = symlinkJoin {
     name = "${cudatoolkit.name}-unsplit";
@@ -42,9 +47,15 @@ stdenv.mkDerivation {
     ];
   };
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [ cmake ] ++ lib.optionals cudaSupport [ cuda_nvcc ];
 
-  buildInputs = [ libtorch-bin ] ++ lib.optionals cudaSupport [ cudnn ];
+  buildInputs = [
+    libtorch-bin
+  ]
+  ++ lib.optionals cudaSupport [
+    cuda_cudart
+    cudnn
+  ];
 
   cmakeFlags = lib.optionals cudaSupport [ "-DCUDA_TOOLKIT_ROOT_DIR=${cudatoolkit_joined}" ];
 
