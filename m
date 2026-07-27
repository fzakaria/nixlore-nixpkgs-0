From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anubis: 1.26.0 -> 1.26.2
Date: Mon, 27 Jul 2026 13:05:00 +0000
Message-ID: <546299.patch.350e6a5b0e38@nixpkgs.nixlore.dev>
In-Reply-To: <546299@nixpkgs.nixlore.dev>
References: <546299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546299/commits/350e6a5b0e380fe6ef485b9cb08480efbe361198
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/TecharoHQ/anubis/releases/tag/v1.26.2
Diff: https://github.com/TecharoHQ/anubis/compare/v1.26.0...v1.26.2
(cherry picked from commit 894d1ab4f0f5caaaaf88ab2e999176990f6f42a9)
---
 pkgs/by-name/an/anubis/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/an/anubis/package.nix b/pkgs/by-name/an/anubis/package.nix
index 903051ed27bb..7c9dbd0585a8 100644
--- a/pkgs/by-name/an/anubis/package.nix
+++ b/pkgs/by-name/an/anubis/package.nix
@@ -15,13 +15,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "anubis";
-  version = "1.26.0";
+  version = "1.26.2";
 
   src = fetchFromGitHub {
     owner = "TecharoHQ";
     repo = "anubis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0ceF4Te0H5edBhvGJgGc/NLJxEAcDVGnnKlqHKnpW60=";
+    hash = "sha256-yY8dwWyQy/N3A32MYtxLWAJCmR9rtSyzaYUHBNXRm/0=";
   };
 
   vendorHash = "sha256-+NPwL4p0p/s74m1Ld0z2GEcsWk5FqhcLbHrTNP3yEzk=";
@@ -29,7 +29,7 @@ buildGoModule (finalAttrs: {
   npmDeps = fetchNpmDeps {
     name = "anubis-npm-deps";
     inherit (finalAttrs) src;
-    hash = "sha256-6sj9C8GHm+RzFl/X5HIPhIDl5l8muBzDSXSRCHumGBs=";
+    hash = "sha256-SPoI66jy2XS4FM6BaJPt18dV1QM12nIOdeD5sAMaOzQ=";
   };
 
   nativeBuildInputs = [
@@ -58,7 +58,10 @@ buildGoModule (finalAttrs: {
   '';
 
   postPatch = ''
-    patchShebangs ./web/build.sh ./lib/challenge/preact/build.sh
+    patchShebangs \
+      ./web/build.sh \
+      ./lib/challenge/preact/build.sh \
+      ./lib/challenge/proofofwork/build.sh
   '';
 
   preBuild = ''
