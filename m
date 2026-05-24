From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hdf5plugin: parametrize cpu features
Date: Sun, 24 May 2026 15:09:21 +0000
Message-ID: <523644.patch.15c6cd83d587@nixpkgs.nixlore.dev>
In-Reply-To: <523644@nixpkgs.nixlore.dev>
References: <523644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523644/commits/15c6cd83d5877c047cd6a2b46a1e458a9d78036d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Grimmauld <Grimmauld@grimmauld.de>
Co-Authored-By: Sam Estep <sam@samestep.com>
(cherry picked from commit 5fd9b32603dced6e2d1350ecad97028b2a1f029e)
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
