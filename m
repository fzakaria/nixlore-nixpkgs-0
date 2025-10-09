From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/60] cudaPackages.cudatoolkit: use all outputs but static from constituents
Date: Thu, 09 Oct 2025 22:41:17 +0000
Message-ID: <450477.patch.f86e9cb46ac6@nixpkgs.nixlore.dev>
In-Reply-To: <450477@nixpkgs.nixlore.dev>
References: <450477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450477/commits/f86e9cb46ac6f0ce0f4dd4cf243bf9880b24f6d9
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a bug where include and other outputs were not made available.

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/cuda-modules/packages/cudatoolkit.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cudatoolkit.nix b/pkgs/development/cuda-modules/packages/cudatoolkit.nix
index d122e6312d14..4df552d048cc 100644
--- a/pkgs/development/cuda-modules/packages/cudatoolkit.nix
+++ b/pkgs/development/cuda-modules/packages/cudatoolkit.nix
@@ -26,11 +26,10 @@
 }:
 
 let
-  getAllOutputs = p: [
-    (lib.getBin p)
-    (lib.getLib p)
-    (lib.getDev p)
-  ];
+  # Retrieve all the outputs of a package except for the "static" output.
+  getAllOutputs =
+    p: lib.concatMap (output: lib.optionals (output != "static") [ p.${output} ]) p.outputs;
+
   hostPackages = [
     cuda_cuobjdump
     cuda_gdb
