From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/99] tests.cuda: fixup
Date: Thu, 28 Aug 2025 00:24:05 +0000
Message-ID: <437723.patch.3c216c9ed209@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/3c216c9ed20938a6c04d2c511f3454b429e11eed
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/test/cuda/default.nix | 49 ++++++++++++++++++--------------------
 1 file changed, 23 insertions(+), 26 deletions(-)

diff --git a/pkgs/test/cuda/default.nix b/pkgs/test/cuda/default.nix
index 242d3c71b273..88c58169d2a6 100644
--- a/pkgs/test/cuda/default.nix
+++ b/pkgs/test/cuda/default.nix
@@ -1,31 +1,28 @@
 {
   lib,
+  pkgs,
   recurseIntoAttrs,
-
-  cudaPackages,
-
-  cudaPackages_12_6,
-  cudaPackages_12_8,
-  cudaPackages_12_9,
-  cudaPackages_12,
-}@args:
-
+}:
 let
-  isTest =
-    name: package:
-    builtins.elem (package.pname or null) [
-      "cuda-library-samples"
-      "saxpy"
-    ];
+  getTests =
+    cps:
+    recurseIntoAttrs {
+      inherit (cps) saxpy;
+      inherit (cps.tests) cuda-library-samples;
+    };
 in
-(lib.trivial.pipe args [
-  (lib.filterAttrs (name: _: lib.hasPrefix "cudaPackages" name))
-  (lib.mapAttrs (
-    _: ps:
-    lib.pipe ps [
-      (lib.filterAttrs isTest)
-      recurseIntoAttrs
-    ]
-  ))
-  recurseIntoAttrs
-])
+recurseIntoAttrs (
+  lib.mapAttrs (_: getTests) {
+    inherit (pkgs)
+      cudaPackages
+
+      cudaPackages_12
+      cudaPackages_12_6
+      cudaPackages_12_8
+      cudaPackages_12_9
+
+      cudaPackages_13
+      cudaPackages_13_0
+      ;
+  }
+)
