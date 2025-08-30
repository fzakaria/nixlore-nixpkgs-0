From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Revert "h2o: apply patch for CVE-2025-8671"
Date: Sat, 30 Aug 2025 21:40:54 +0000
Message-ID: <438724.patch.bf0a32da53d0@nixpkgs.nixlore.dev>
In-Reply-To: <438724@nixpkgs.nixlore.dev>
References: <438724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438724/commits/bf0a32da53d0325341c6f038653adcb3c5610531
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b1fe6da0be086f16a130ed7fe424df9220c65d61.

No longer needed: the entire upgrade has now been backported.

Not-cherry-picked-because: this is a revert of a commit that isn't in master.
---
 pkgs/by-name/h2/h2o/package.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index 9c96ac2ba420..2f4b722984d9 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   pkg-config,
   cmake,
   makeWrapper,
@@ -33,16 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ZSBYg1HCuYifTyDmHyNIjEWab5N1TT+q/4m62mFFDJ0=";
   };
 
-  patches = [
-    (fetchpatch {
-      # https://github.com/h2o/h2o/security/advisories/GHSA-mrjm-qq9m-9mjq
-      # https://kb.cert.org/vuls/id/767506
-      name = "CVE-2025-8671.patch";
-      url = "https://github.com/h2o/h2o/commit/579ecfaca155d1f9f12bfd0cff6086dcda4b9692.patch";
-      hash = "sha256-bNnhx5RGBw6SmKmhlACHKPsnVUPzQUqHsunPdiayzv0=";
-    })
-  ];
-
   outputs = [
     "out"
     "man"
