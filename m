From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dislocker: switch to openssl
Date: Sat, 17 Oct 2026 07:50:54 +0000
Message-ID: <575164.patch.c2b286887f24@nixpkgs.nixlore.dev>
In-Reply-To: <575164@nixpkgs.nixlore.dev>
References: <575164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575164/commits/c2b286887f242009fd9b62be84b27e052aa18db2
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dislocker/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/dislocker/package.nix b/pkgs/by-name/di/dislocker/package.nix
index 8c827b22419d..345e8d2b1a6b 100644
--- a/pkgs/by-name/di/dislocker/package.nix
+++ b/pkgs/by-name/di/dislocker/package.nix
@@ -5,7 +5,7 @@
   cmake,
   pkg-config,
   fuse3,
-  mbedtls,
+  openssl,
   nix-update-script,
 }:
 
@@ -27,7 +27,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     fuse3
-    mbedtls
+    openssl
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CRYPTO_BACKEND" "openssl")
   ];
 
   doCheck = true; # runs some sanity checks against crypto library bindings
