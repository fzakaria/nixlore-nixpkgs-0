From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.hdf5plugin: 6.0.0 -> 7.0.0
Date: Fri, 26 Jun 2026 14:08:47 +0000
Message-ID: <535689.patch.c6d09f803f78@nixpkgs.nixlore.dev>
In-Reply-To: <535689@nixpkgs.nixlore.dev>
References: <535689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535689/commits/c6d09f803f789f8af0a3847f92ae8ff378fdb717
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hdf5plugin/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/hdf5plugin/default.nix b/pkgs/development/python-modules/hdf5plugin/default.nix
index 9ca355a34d2c..2476d3bdc4db 100644
--- a/pkgs/development/python-modules/hdf5plugin/default.nix
+++ b/pkgs/development/python-modules/hdf5plugin/default.nix
@@ -28,14 +28,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "hdf5plugin";
-  version = "6.0.0";
+  version = "7.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "silx-kit";
     repo = "hdf5plugin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LW6rY+zLta4hENBbTll+1amf9TYJiuAumwzgpk1LZ3M=";
+    hash = "sha256-wi5EITlRI8tgAXUV5u/CA3eiWjNAVs5ynT+PUsqcqVA=";
   };
 
   build-system = [
@@ -61,7 +61,7 @@ buildPythonPackage (finalAttrs: {
   env.HDF5PLUGIN_SYSTEM_LIBRARIES = lib.concatStringsSep "," [
     "blosc"
     "blosc2"
-    "bz2"
+    "bzip2"
     "charls"
     "lz4"
     # "sperr" # not packaged?
@@ -92,9 +92,6 @@ buildPythonPackage (finalAttrs: {
     mkdir -p pkg-config
     export PKG_CONFIG_PATH="$PWD/pkg-config''${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"
 
-    # add expected alias for bzip2
-    ln -s ${lib.getDev bzip2}/lib/pkgconfig/bzip2.pc pkg-config/bz2.pc
-
     # zfp ships only a CMake config; synthesise the pkg-config module hdf5plugin probes for
     cat >pkg-config/zfp.pc <<EOF
     includedir=${lib.getDev zfp'}/include
