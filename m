From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/32] soapyairspy: move patches uppwards a bit
Date: Sat, 31 Oct 2026 12:31:21 +0000
Message-ID: <581390.patch.89a8f89a54ba@nixpkgs.nixlore.dev>
In-Reply-To: <581390@nixpkgs.nixlore.dev>
References: <581390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581390/commits/89a8f89a54ba1b78b551bfa23897b349a34d43b5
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
 pkgs/by-name/so/soapyairspy/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/so/soapyairspy/package.nix b/pkgs/by-name/so/soapyairspy/package.nix
index ced6592678da..d4db33d887b6 100644
--- a/pkgs/by-name/so/soapyairspy/package.nix
+++ b/pkgs/by-name/so/soapyairspy/package.nix
@@ -19,12 +19,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "0g23yybnmq0pg2m8m7dbhif8lw0hdsmnnjym93fdyxfk5iln7fsc";
   };
 
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    airspy
-    soapysdr
-  ];
-
   patches = [
     (fetchpatch {
       url = "https://github.com/pothosware/SoapyAirspy/commit/1be30c33b394fc4d2aeea4287e8df8701adad5a0.patch";
@@ -37,6 +31,12 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    airspy
+    soapysdr
+  ];
+
   cmakeFlags = [ "-DSoapySDR_DIR=${soapysdr}/share/cmake/SoapySDR/" ];
 
   meta = {
