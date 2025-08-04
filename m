From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nfft: fix build
Date: Mon, 04 Aug 2025 12:49:43 +0000
Message-ID: <430915.patch.de3f5b7cb724@nixpkgs.nixlore.dev>
In-Reply-To: <430915@nixpkgs.nixlore.dev>
References: <430915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430915/commits/de3f5b7cb72479b0780f5c90b3d67eae51d9d76f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfft/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/nf/nfft/package.nix b/pkgs/by-name/nf/nfft/package.nix
index 3d3bdb47eec6..01347c93c79b 100644
--- a/pkgs/by-name/nf/nfft/package.nix
+++ b/pkgs/by-name/nf/nfft/package.nix
@@ -8,6 +8,7 @@
   libtool,
   llvmPackages,
   stdenv,
+  bash,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -26,6 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     automake
     cunit
     libtool
+    bash
   ];
 
   preConfigure = ''
@@ -38,6 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-portable-binary"
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
+  enableParalleBuilding = true;
+
   buildInputs = lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ];
 
   propagatedBuildInputs = [ fftw ];
