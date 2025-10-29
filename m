From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] saga: fix build with cudaSupport
Date: Wed, 29 Oct 2025 22:44:19 +0000
Message-ID: <456840.patch.ac8ee5518fde@nixpkgs.nixlore.dev>
In-Reply-To: <456840@nixpkgs.nixlore.dev>
References: <456840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456840/commits/ac8ee5518fdebe5d04e773b6ad48eb6535270fe9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saga/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/sa/saga/package.nix b/pkgs/by-name/sa/saga/package.nix
index 8b6062988af4..533797675ed8 100644
--- a/pkgs/by-name/sa/saga/package.nix
+++ b/pkgs/by-name/sa/saga/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  config,
   fetchurl,
 
   # nativeBuildInputs
@@ -8,6 +9,8 @@
   dos2unix,
   pkg-config,
   wrapGAppsHook3,
+  # cuda-specific
+  cudaPackages,
   # darwin-specific
   desktopToDarwinBundle,
 
@@ -34,6 +37,8 @@
   poppler,
   sqlite,
   unixODBC,
+
+  cudaSupport ? config.cudaSupport,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -57,6 +62,9 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     wrapGAppsHook3
   ]
+  ++ lib.optionals cudaSupport [
+    cudaPackages.cuda_nvcc
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     desktopToDarwinBundle
   ];
