From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isocodes: 4.19.0 -> 4.20.1
Date: Mon, 12 Jan 2026 14:00:04 +0000
Message-ID: <479355.patch.1cdde768801c@nixpkgs.nixlore.dev>
In-Reply-To: <479355@nixpkgs.nixlore.dev>
References: <479355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479355/commits/1cdde768801c6a87efd456b9b0ef220439560885
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://salsa.debian.org/iso-codes-team/iso-codes/-/blob/v4.20.1/CHANGELOG.md
Diff: https://salsa.debian.org/iso-codes-team/iso-codes/-/compare/v4.19.0..v4.20.1
---
 pkgs/by-name/is/isocodes/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/is/isocodes/package.nix b/pkgs/by-name/is/isocodes/package.nix
index 49cc31de2aca..9b717758c76d 100644
--- a/pkgs/by-name/is/isocodes/package.nix
+++ b/pkgs/by-name/is/isocodes/package.nix
@@ -3,28 +3,34 @@
   stdenv,
   fetchurl,
   gettext,
+  meson,
+  ninja,
   python3,
   testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "iso-codes";
-  version = "4.19.0";
+  version = "4.20.1";
 
   src = fetchurl {
     url =
       with finalAttrs;
-      "https://salsa.debian.org/iso-codes-team/iso-codes/-/archive/v${version}/${pname}-v${version}.tar.gz";
-    hash = "sha256-SxQ6iR/rfRu2TkT+PvJT7za6EYXR0SnBQlM43G5G4n0=";
+      "https://salsa.debian.org/iso-codes-team/iso-codes/-/archive/v${version}/iso-codes-v${version}.tar.gz";
+    hash = "sha256-LX2fYISrnObFNM5xo91RRLbkdPPJdhZFmoj3P0SmS/8=";
   };
 
+  postPatch = ''
+    patchShebangs scripts
+  '';
+
   nativeBuildInputs = [
     gettext
+    meson
+    ninja
     python3
   ];
 
-  enableParallelBuilding = true;
-
   passthru.tests = {
     pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
