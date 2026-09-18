From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umpire: fix rocm build support
Date: Fri, 18 Sep 2026 08:11:45 +0000
Message-ID: <564480.patch.775fad6afed0@nixpkgs.nixlore.dev>
In-Reply-To: <564480@nixpkgs.nixlore.dev>
References: <564480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564480/commits/775fad6afed0a8a3572804387ac3e5e8235b80a6
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umpire/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/um/umpire/package.nix b/pkgs/by-name/um/umpire/package.nix
index bc06de5c1d0f..862e916fde63 100644
--- a/pkgs/by-name/um/umpire/package.nix
+++ b/pkgs/by-name/um/umpire/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   config,
+  symlinkJoin,
   cudaSupport ? config.cudaSupport,
   cudaPackages ? null,
   rocmSupport ? config.rocmSupport,
@@ -12,6 +13,17 @@
 
 assert cudaSupport -> cudaPackages != null;
 
+let
+  rocm-sdk = symlinkJoin {
+    name = "rocm-merged";
+    paths = with rocmPackages; [
+      clr
+      rocm-comgr
+      rocm-device-libs
+      rocm-runtime
+    ];
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "umpire";
   version = "2025.12.0";
@@ -34,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     cudaPackages.cuda_nvcc
   ]
   ++ lib.optionals rocmSupport [
-    rocmPackages.clr
+    rocm-sdk
   ];
 
   buildInputs = lib.optionals cudaSupport (
@@ -52,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optionals rocmSupport [
       "-DENABLE_HIP=ON"
+      "-DROCM_ROOT_DIR=${rocm-sdk}"
     ];
 
   passthru = { inherit rocmSupport; };
