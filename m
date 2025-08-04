From: "SomeoneSerge" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] cudaPackages_11_0.autoAddCudaCompatRunpath.libcudaPath: fix the eval
Date: Mon, 04 Aug 2025 21:19:53 +0000
Message-ID: <431030.patch.e7db916a8ab7@nixpkgs.nixlore.dev>
In-Reply-To: <431030@nixpkgs.nixlore.dev>
References: <431030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431030/commits/e7db916a8ab7bb5fff49eb0824419bb17828ef94
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6a84a15c869a886517bd8320b4e2ba91a3c5adcd)
---
 pkgs/top-level/cuda-packages.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 8db2f74d09f3..464912d7092a 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -27,6 +27,7 @@
   lib,
   pkgs,
   stdenv,
+  runCommand,
 }:
 let
   inherit (lib)
@@ -171,7 +172,10 @@ let
     [
       (
         final: _:
-        lib.packagesFromDirectoryRecursive {
+        {
+          cuda_compat = runCommand "cuda_compat" { meta.platforms = [ ]; } "false"; # Prevent missing attribute errors
+        }
+        // lib.packagesFromDirectoryRecursive {
           inherit (final) callPackage;
           directory = ../development/cuda-modules/packages;
         }
