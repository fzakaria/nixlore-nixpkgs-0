From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] palp: modernize
Date: Tue, 24 Nov 2026 21:30:38 +0000
Message-ID: <592711.patch.ed232b07a928@nixpkgs.nixlore.dev>
In-Reply-To: <592711@nixpkgs.nixlore.dev>
References: <592711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592711/commits/ed232b07a9284a00bad570c64347afa2c6563338
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0079ad1e1254e2611f5628249ed5d92391d39a33)
---
 pkgs/by-name/pa/palp/package.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/palp/package.nix b/pkgs/by-name/pa/palp/package.nix
index 6e178ab41e28..6b51f029aace 100644
--- a/pkgs/by-name/pa/palp/package.nix
+++ b/pkgs/by-name/pa/palp/package.nix
@@ -13,19 +13,24 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "palp";
   version = "2.21";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
     url = "https://hep.itp.tuwien.ac.at/~kreuzer/CY/palp/palp-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-fkp78hmZioRMC8zgoXbknQdDy0tQWg4ZUym/LsGW3dc=";
+    hash = "sha256-fkp78hmZioRMC8zgoXbknQdDy0tQWg4ZUym/LsGW3dc=";
   };
 
   hardeningDisable = [
     "format"
   ];
 
-  patchPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace GNUmakefile --replace gcc cc
   '';
 
+  enableParallelBuilding = true;
+
   preBuild = ''
     echo Building PALP optimized for ${dim} dimensions
     sed -i "s/^#define[^a-zA-Z]*POLY_Dmax.*/#define POLY_Dmax ${dim}/" Global.h
@@ -35,21 +40,26 @@ stdenv.mkDerivation (finalAttrs: {
   # when #28029 was merged.
   doCheck = true;
   checkPhase = ''
+    runHook preCheck
     ./nef.x -f -N << EOF | grep -q 'np='
       3 6
       1  0  0 -1  0  0
       0  1  0  0 -1  0
       0  0  1  0  0 -1
     EOF
+    runHook postCheck
   '';
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin
     for file in poly class cws nef mori; do
       cp -p $file.x "$out/bin/$file-${dim}d.x"
     done
-  ''
-  + lib.optionalString doSymlink ''
+    runHook postInstall
+  '';
+
+  postInstall = lib.optionalString doSymlink ''
     cd $out/bin
     for file in poly class cws nef mori; do
       ln -sf $file-${dim}d.x $file.x
