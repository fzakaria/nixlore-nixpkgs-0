From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/99] cudaPackages.cudatoolkit: use all outputs but static from constituents
Date: Thu, 28 Aug 2025 00:24:01 +0000
Message-ID: <437723.patch.c71700689bd1@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/c71700689bd11e2b08af1b1563d180e1070c318e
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
