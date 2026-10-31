From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/32] soapybladerf: move patches uppwards a bit
Date: Sat, 31 Oct 2026 12:31:29 +0000
Message-ID: <581390.patch.16c9ccb3932d@nixpkgs.nixlore.dev>
In-Reply-To: <581390@nixpkgs.nixlore.dev>
References: <581390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581390/commits/16c9ccb3932df5f110946e9fb7f43e279fd8928b
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make version bumps that include patches addition / removal have
a diff hunk that includes both changes together. Also, make it
easier for reviewers to spot that a patch is kept as included
when it should have in fact disappear along with the version
bump.
---
 pkgs/by-name/so/soapybladerf/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/so/soapybladerf/package.nix b/pkgs/by-name/so/soapybladerf/package.nix
index 86dc7aa84b92..518409559758 100644
--- a/pkgs/by-name/so/soapybladerf/package.nix
+++ b/pkgs/by-name/so/soapybladerf/package.nix
@@ -20,6 +20,13 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-lhTiu+iCdlLTY5ceND+F8HzKf2K9afuTi3cme6nGEMo=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/pothosware/SoapyBladeRF/commit/f141b61624f24a56aa3bdf7b0cc61c9fa65c26a3.patch";
+      hash = "sha256-szqHbSAHiK0F83bxYnrblEBi/U7tpD0AXotYV1eTFxU=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -29,13 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
     soapysdr
   ];
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/pothosware/SoapyBladeRF/commit/f141b61624f24a56aa3bdf7b0cc61c9fa65c26a3.patch";
-      hash = "sha256-szqHbSAHiK0F83bxYnrblEBi/U7tpD0AXotYV1eTFxU=";
-    })
-  ];
-
   cmakeFlags = [ "-DSoapySDR_DIR=${soapysdr}/share/cmake/SoapySDR/" ];
 
   meta = {
