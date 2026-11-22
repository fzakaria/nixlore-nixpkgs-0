From: "Ferran Aran Domingo" <ferran@aranferran.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firecracker: use system aws-lc
Date: Sun, 22 Nov 2026 20:20:30 +0000
Message-ID: <591832.patch.0e3b4adea2f5@nixpkgs.nixlore.dev>
In-Reply-To: <591832@nixpkgs.nixlore.dev>
References: <591832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591832/commits/0e3b4adea2f5bdf81a10ea04034a483ec13f041d
X-GitHub-Login: FerranAD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firecracker/package.nix | 21 +++++----------------
 1 file changed, 5 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/fi/firecracker/package.nix b/pkgs/by-name/fi/firecracker/package.nix
index 1bc137957c60..2544d2b9a3df 100644
--- a/pkgs/by-name/fi/firecracker/package.nix
+++ b/pkgs/by-name/fi/firecracker/package.nix
@@ -2,10 +2,10 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  cmake,
+  aws-lc,
   gcc,
   libseccomp,
-  rust-bindgen,
+  pkg-config,
   rustPlatform,
   versionCheckHook,
 }:
@@ -23,22 +23,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-rqKOD/4cqOLAOIRAdHvxurMB7JPQktWb6fr9KTs84RI=";
 
-  # For aws-lc-sys@0.22.0: use external bindgen.
-  env.AWS_LC_SYS_EXTERNAL_BINDGEN = "true";
-
-  # For aws-lc-sys@0.22.0: fix gcc error:
-  # In function 'memcpy',
-  #   inlined from 'OPENSSL_memcpy' at aws-lc/crypto/asn1/../internal.h
-  #   inlined from 'aws_lc_0_22_0_i2c_ASN1_BIT_STRING' at aws-lc/crypto/asn1/a_bitstr.c
-  # glibc/.../string_fortified.h: error: '__builtin_memcpy' specified bound exceeds maximum object size [-Werror=stringop-overflow=]
-  #
   # For cpu-template-helper: patch build.rs to use stdenv's cc which ensures the correct compiler is used across all stdenv's.
   #
   # For seccompiler: fix hardcoded /usr/local/lib path to libseccomp.lib, this makes sure rustc can find seccomp across stdenv's(including pkgsStatic).
   postPatch = ''
-    substituteInPlace $cargoDepsCopy/*/aws-lc-sys-*/aws-lc/crypto/asn1/a_bitstr.c \
-      --replace-warn '(len > INT_MAX - 1)' '(len < 0 || len > INT_MAX - 1)'
-
     substituteInPlace src/cpu-template-helper/build.rs \
       --replace-warn '"gcc"' "\"$CC\""
 
@@ -47,12 +35,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   nativeBuildInputs = [
-    cmake
     gcc
-    rust-bindgen # for aws-lc-sys@0.22.0
+    pkg-config
     rustPlatform.bindgenHook
   ];
 
+  buildInputs = [ aws-lc ];
+
   cargoBuildFlags = [ "--workspace" ];
   cargoTestFlags = [
     "--package"
