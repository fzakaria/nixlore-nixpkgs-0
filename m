From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] python3Packages.hdf5plugin: parametrize cpu features
Date: Sat, 23 May 2026 23:00:48 +0000
Message-ID: <523480.patch.5fd9b32603dc@nixpkgs.nixlore.dev>
In-Reply-To: <523480@nixpkgs.nixlore.dev>
References: <523480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523480/commits/5fd9b32603dced6e2d1350ecad97028b2a1f029e
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Grimmauld <Grimmauld@grimmauld.de>
Co-Authored-By: Sam Estep <sam@samestep.com>
---
 .../python-modules/hdf5plugin/default.nix           | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/hdf5plugin/default.nix b/pkgs/development/python-modules/hdf5plugin/default.nix
index 6ebc0fee3761..ff3364379dfd 100644
--- a/pkgs/development/python-modules/hdf5plugin/default.nix
+++ b/pkgs/development/python-modules/hdf5plugin/default.nix
@@ -11,6 +11,11 @@
   lz4,
   zlib,
   zstd,
+  stdenv,
+  sse2Support ? stdenv.hostPlatform.avx2Support,
+  ssse3Support ? stdenv.hostPlatform.ssse3Support,
+  avx2Support ? stdenv.hostPlatform.avx2Support,
+  avx512Support ? stdenv.hostPlatform.avx512Support,
 }:
 
 buildPythonPackage rec {
@@ -64,10 +69,10 @@ buildPythonPackage rec {
   # on Linux/Darwin. Pin them to keep the output generic and machine-independent.
   # https://github.com/silx-kit/hdf5plugin/blob/v6.0.0/doc/install.rst#available-options
   env.HDF5PLUGIN_NATIVE = "False";
-  env.HDF5PLUGIN_SSE2 = "False";
-  env.HDF5PLUGIN_SSSE3 = "False";
-  env.HDF5PLUGIN_AVX2 = "False";
-  env.HDF5PLUGIN_AVX512 = "False";
+  env.HDF5PLUGIN_SSE2 = if sse2Support then "True" else "False";
+  env.HDF5PLUGIN_SSSE3 = if ssse3Support then "True" else "False";
+  env.HDF5PLUGIN_AVX2 = if avx2Support then "True" else "False";
+  env.HDF5PLUGIN_AVX512 = if avx512Support then "True" else "False";
 
   checkPhase = ''
     python test/test.py
