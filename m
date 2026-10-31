From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/32] soapyhackrf: move patches uppwards a bit
Date: Sat, 31 Oct 2026 12:31:35 +0000
Message-ID: <581390.patch.4f1f7e00a8a9@nixpkgs.nixlore.dev>
In-Reply-To: <581390@nixpkgs.nixlore.dev>
References: <581390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581390/commits/4f1f7e00a8a95e43c6514db765d5e1dd5f1cb0c3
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
 pkgs/by-name/so/soapyhackrf/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/so/soapyhackrf/package.nix b/pkgs/by-name/so/soapyhackrf/package.nix
index 2f4a498a9a6e..5961c3567a43 100644
--- a/pkgs/by-name/so/soapyhackrf/package.nix
+++ b/pkgs/by-name/so/soapyhackrf/package.nix
@@ -20,6 +20,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-fzPYHJAPX8FkFxPXpLlUagTd/NoamRX0YnxHwkbV1nI=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/pothosware/SoapyHackRF/commit/143ff5e7e0f786e341df8846c04e8273c5183c26.patch";
+      hash = "sha256-8tMN6uEWUt1sUC45kBM6WHXDd/oTFyo6u+NpVPg+z5Q=";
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
-      url = "https://github.com/pothosware/SoapyHackRF/commit/143ff5e7e0f786e341df8846c04e8273c5183c26.patch";
-      hash = "sha256-8tMN6uEWUt1sUC45kBM6WHXDd/oTFyo6u+NpVPg+z5Q=";
-    })
-  ];
-
   cmakeFlags = [ "-DSoapySDR_DIR=${soapysdr}/share/cmake/SoapySDR/" ];
 
   meta = {
