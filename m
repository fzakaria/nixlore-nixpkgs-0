From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cudaPackages.cuda_compat: add missing openssl on x86_64
Date: Mon, 28 Sep 2026 07:48:32 +0000
Message-ID: <567765.patch.a8fb7a7eb1e3@nixpkgs.nixlore.dev>
In-Reply-To: <567765@nixpkgs.nixlore.dev>
References: <567765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567765/commits/a8fb7a7eb1e32cd8296564b9a719ab0b2dfb3883
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/cuda-modules/packages/cuda_compat.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/cuda_compat.nix b/pkgs/development/cuda-modules/packages/cuda_compat.nix
index 76239b729cb2..4e6f0aab18db 100644
--- a/pkgs/development/cuda-modules/packages/cuda_compat.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_compat.nix
@@ -2,6 +2,8 @@
   buildRedist,
   config,
   lib,
+  openssl,
+  stdenv,
 }:
 buildRedist {
   redistName = "cuda";
@@ -11,10 +13,19 @@ buildRedist {
   # To avoid that (and troubleshooting why), we just use a single output.
   outputs = [ "out" ];
 
+  # libnvidia-pkcs11{-openssl3}.so is only shipped on x86_64-linux
+  buildInputs = lib.optionals stdenv.hostPlatform.isx86_64 [
+    openssl
+  ];
+
   autoPatchelfIgnoreMissingDeps = [
     "libnvdla_runtime.so"
     "libnvrm_gpu.so"
     "libnvrm_mem.so"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isx86_64 [
+    # Used by libnvidia-pkcs11.so but openssl_1_1 has been removed from nixpkgs (EoL)
+    "libcrypto.so.1.1"
   ];
 
   meta = {
