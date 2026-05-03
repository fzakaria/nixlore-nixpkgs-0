From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/31] argyllcms: switch from replace to replace-fail
Date: Sun, 03 May 2026 15:23:01 +0000
Message-ID: <516135.patch.3e2fc510c411@nixpkgs.nixlore.dev>
In-Reply-To: <516135@nixpkgs.nixlore.dev>
References: <516135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516135/commits/3e2fc510c411371f90da75ae250f0e60cacd26a3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argyllcms/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/argyllcms/package.nix b/pkgs/by-name/ar/argyllcms/package.nix
index 2b04d47a936b..95528406cd39 100644
--- a/pkgs/by-name/ar/argyllcms/package.nix
+++ b/pkgs/by-name/ar/argyllcms/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
 
   postPatch = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
     substituteInPlace Jambase \
-      --replace "-m64" ""
+      --replace-fail "-m64" ""
   '';
 
   preConfigure =
@@ -125,7 +125,7 @@ stdenv.mkDerivation rec {
     in
     ''
       cp ${jamTop} Jamtop
-      substituteInPlace Makefile --replace "-j 3" "-j $NIX_BUILD_CORES"
+      substituteInPlace Makefile --replace-fail "-j 3" "-j $NIX_BUILD_CORES"
       # Remove tiff, jpg and png to be sure the nixpkgs-provided ones are used
       rm -rf tiff jpg png
 
