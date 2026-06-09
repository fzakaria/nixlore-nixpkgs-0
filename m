From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] python3Packages.hdf5plugin: enable BZip2 filter via system bzip2
Date: Tue, 09 Jun 2026 00:30:55 +0000
Message-ID: <529715.patch.930b274c3fe9@nixpkgs.nixlore.dev>
In-Reply-To: <529715@nixpkgs.nixlore.dev>
References: <529715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529715/commits/930b274c3fe9594b3dbedefbecae734fb6a29f2c
X-GitHub-Login: W1Z44RD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build probes pkg-config for module `bz2`/`libbz2`, but nixpkgs'
bzip2 ships it as `bzip2.pc`. Alias it so the system lib is used
instead of the unmaintained bzip2_1_1 snapshot.

Assisted-by: claude-code with claude-opus-4-8[1m]-high
---
 pkgs/development/python-modules/hdf5plugin/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hdf5plugin/default.nix b/pkgs/development/python-modules/hdf5plugin/default.nix
index 3a50bb57e6eb..5a769d1cf607 100644
--- a/pkgs/development/python-modules/hdf5plugin/default.nix
+++ b/pkgs/development/python-modules/hdf5plugin/default.nix
@@ -7,6 +7,7 @@
   h5py,
   pkgconfig,
   c-blosc2,
+  bzip2,
   charls,
   lz4,
   zlib,
@@ -41,7 +42,7 @@ buildPythonPackage (finalAttrs: {
   buildInputs = [
     #c-blosc
     c-blosc2
-    # bzip2_1_1
+    bzip2
     charls
     lz4
     # snappy
@@ -54,7 +55,7 @@ buildPythonPackage (finalAttrs: {
   env.HDF5PLUGIN_SYSTEM_LIBRARIES = lib.concatStringsSep "," [
     #"blosc" # AssertionError: 4000 not less than 4000
     "blosc2"
-    # "bz2" # only works with bzip2_1_1
+    "bz2"
     "charls"
     "lz4"
     # "snappy" # snappy tests fail
@@ -82,6 +83,10 @@ buildPythonPackage (finalAttrs: {
 
   preBuild = ''
     mkdir src/hdf5plugin/plugins
+
+    mkdir -p pkg-config-bz2
+    ln -s ${lib.getDev bzip2}/lib/pkgconfig/bzip2.pc pkg-config-bz2/bz2.pc
+    export PKG_CONFIG_PATH="$PWD/pkg-config-bz2''${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"
   '';
 
   meta = {
