From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.hdf5plugin: update H5Z-ZFP
Date: Sat, 07 Nov 2026 20:51:10 +0000
Message-ID: <584682.patch.dfdbcd251781@nixpkgs.nixlore.dev>
In-Reply-To: <584682@nixpkgs.nixlore.dev>
References: <584682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584682/commits/dfdbcd251781ea54bd8832ca71bea926fbf373a8
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version supposedly actually supports the newer version of zfp we use
---
 .../python-modules/hdf5plugin/default.nix          | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hdf5plugin/default.nix b/pkgs/development/python-modules/hdf5plugin/default.nix
index 35725e3f0c91..e61295010267 100644
--- a/pkgs/development/python-modules/hdf5plugin/default.nix
+++ b/pkgs/development/python-modules/hdf5plugin/default.nix
@@ -26,6 +26,14 @@ let
   # H5Z-ZFP needs an 8-bit bitstream word so the compressed HDF5 data is byte-portable
   zfp' = zfp.override { bitStreamWordSize = 8; };
   c-blosc2' = c-blosc2.override { zfp = zfp'; };
+
+  h5z-zfp.src = fetchFromGitHub {
+    owner = "LLNL";
+    repo = "H5Z-ZFP";
+    # hdf5plugin vendors 1.0.1, we update it to support newer zfp version
+    tag = "v1.1.1";
+    hash = "sha256-8uKR62cJTQZaxMuIUlcL5Oupxf4BHD9OoDG6mPrpHfU=";
+  };
 in
 buildPythonPackage (finalAttrs: {
   pname = "hdf5plugin";
@@ -58,14 +66,18 @@ buildPythonPackage (finalAttrs: {
     zstd
   ];
 
-  # devendor
   postPatch = ''
+    # devendor
     rm -rf lib/c-blosc
     rm -rf lib/c-blosc2
     rm -rf lib/bzip2
     rm -rf lib/charls
     rm -rf lib/zfp
     rm -rf lib/zstd
+
+    # update
+    rm -rf src/H5Z-ZFP
+    cp --recursive --no-preserve=mode ${h5z-zfp.src} src/H5Z-ZFP
   '';
 
   # opt-in to use use system libs instead
