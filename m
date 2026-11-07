From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.hdf5plugin: unbreak by propagating zfp' through c-blosc2
Date: Sat, 07 Nov 2026 20:51:09 +0000
Message-ID: <584682.patch.b05ad38903c2@nixpkgs.nixlore.dev>
In-Reply-To: <584682@nixpkgs.nixlore.dev>
References: <584682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584682/commits/b05ad38903c2ee93690c4ccff1a48fbaabc379ca
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were two competing zfp in the closure
---
 pkgs/development/python-modules/hdf5plugin/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hdf5plugin/default.nix b/pkgs/development/python-modules/hdf5plugin/default.nix
index 286fca04187a..35725e3f0c91 100644
--- a/pkgs/development/python-modules/hdf5plugin/default.nix
+++ b/pkgs/development/python-modules/hdf5plugin/default.nix
@@ -25,6 +25,7 @@ let
   c-blosc' = c-blosc.override { snappySupport = true; };
   # H5Z-ZFP needs an 8-bit bitstream word so the compressed HDF5 data is byte-portable
   zfp' = zfp.override { bitStreamWordSize = 8; };
+  c-blosc2' = c-blosc2.override { zfp = zfp'; };
 in
 buildPythonPackage (finalAttrs: {
   pname = "hdf5plugin";
@@ -48,7 +49,7 @@ buildPythonPackage (finalAttrs: {
 
   buildInputs = [
     c-blosc'
-    c-blosc2
+    c-blosc2'
     bzip2
     charls
     lz4
