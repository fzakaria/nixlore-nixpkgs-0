From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gsl: 2.8 -> 2.9
Date: Wed, 02 Dec 2026 17:57:18 +0000
Message-ID: <596730.patch.c356f2c191d1@nixpkgs.nixlore.dev>
In-Reply-To: <596730@nixpkgs.nixlore.dev>
References: <596730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596730/commits/c356f2c191d109f4339d5f7f025137a69f9e01c6
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gsl/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/gs/gsl/package.nix b/pkgs/by-name/gs/gsl/package.nix
index 222eb3678d15..76b78e47bc3a 100644
--- a/pkgs/by-name/gs/gsl/package.nix
+++ b/pkgs/by-name/gs/gsl/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gsl";
-  version = "2.8";
+  version = "2.9";
 
   outputs = [
     "out"
@@ -16,17 +16,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnu/gsl/gsl-${finalAttrs.version}.tar.gz";
-    hash = "sha256-apnu7RVjLGNUiVsd1ULtWoVcDxXZrRMmxv4rLJ5CMZA=";
+    hash = "sha256-mvdM2fLd6C8265urErbFbkCPL2NfVuCxF8spum3Rsx4=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/macports/macports-ports/raw/90be777d2ce451d3c23783cb2be0efab9732e4d0/math/gsl/files/patch-fix-linking.diff";
-      extraPrefix = "";
-      hash = "sha256-lweYndIxcM5+4ckIUubkD9XbJbqkfdK+y9c3aRzmq0M=";
-    })
-  ];
-
   preConfigure =
     if
       (lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11" && stdenv.hostPlatform.isDarwin)
