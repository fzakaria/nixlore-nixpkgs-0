From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] python3Packages.hdf5plugin: build Blosc filter against system c-blosc
Date: Tue, 09 Jun 2026 00:30:56 +0000
Message-ID: <529715.patch.ccce87d06e03@nixpkgs.nixlore.dev>
In-Reply-To: <529715@nixpkgs.nixlore.dev>
References: <529715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529715/commits/ccce87d06e0398b59fb4c21c3301360dd0e0f15c
X-GitHub-Login: W1Z44RD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the snappy-enabled c-blosc so the system library can replace the
vendored copy; hdf5plugin's test suite exercises Blosc's snappy codec.

Assisted-by: claude-code with claude-opus-4-8[1m]-high
---
 pkgs/development/python-modules/hdf5plugin/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/hdf5plugin/default.nix b/pkgs/development/python-modules/hdf5plugin/default.nix
index 5a769d1cf607..cb9366c1089c 100644
--- a/pkgs/development/python-modules/hdf5plugin/default.nix
+++ b/pkgs/development/python-modules/hdf5plugin/default.nix
@@ -6,6 +6,7 @@
   py-cpuinfo,
   h5py,
   pkgconfig,
+  c-blosc,
   c-blosc2,
   bzip2,
   charls,
@@ -19,6 +20,9 @@
   avx512Support ? stdenv.hostPlatform.avx512Support,
 }:
 
+let
+  c-blosc' = c-blosc.override { snappySupport = true; };
+in
 buildPythonPackage (finalAttrs: {
   pname = "hdf5plugin";
   version = "6.0.0";
@@ -40,7 +44,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [ h5py ];
 
   buildInputs = [
-    #c-blosc
+    c-blosc'
     c-blosc2
     bzip2
     charls
@@ -53,12 +57,12 @@ buildPythonPackage (finalAttrs: {
 
   # opt-in to use use system libs instead
   env.HDF5PLUGIN_SYSTEM_LIBRARIES = lib.concatStringsSep "," [
-    #"blosc" # AssertionError: 4000 not less than 4000
+    "blosc"
     "blosc2"
     "bz2"
     "charls"
     "lz4"
-    # "snappy" # snappy tests fail
+    # "snappy" # not a standalone filter; provided via the snappy-enabled c-blosc above
     # "sperr" # not packaged?
     # "zfp" #  pkgconfig: (lib)zfp not found
     "zlib"
