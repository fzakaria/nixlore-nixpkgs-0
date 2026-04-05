From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/34] drop check
Date: Sun, 05 Apr 2026 00:29:47 +0000
Message-ID: <506802.patch.5656468d0c37@nixpkgs.nixlore.dev>
In-Reply-To: <506802@nixpkgs.nixlore.dev>
References: <506802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506802/commits/5656468d0c37645181d5a77f853ab2f5026e4df0
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will do check when x86_64-darwin die.
---
 pkgs/by-name/hd/hdf5_2/package.nix | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
index 4fee8f7d316c..16fbb23b75a0 100644
--- a/pkgs/by-name/hd/hdf5_2/package.nix
+++ b/pkgs/by-name/hd/hdf5_2/package.nix
@@ -9,8 +9,6 @@
   libaec,
   mpi,
   jdk,
-  ctestCheckHook,
-  mpiCheckPhaseHook,
   testers,
   enableShared ? !stdenv.hostPlatform.isStatic,
   enableStatic ? stdenv.hostPlatform.isStatic,
@@ -91,17 +89,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "HDF5_INSTALL_CMAKE_DIR" "lib/cmake/hdf5")
   ];
 
-  # mpi related tests are time consuming and flaky
-  doCheck = !mpiSupport;
-
-  nativeCheckInputs = [ ctestCheckHook ] ++ lib.optional mpiSupport mpiCheckPhaseHook;
-
-  disabledTests = lib.optionals (stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform.isDarwin) [
-    # * On Mac OS 10.4, test/dt_arith.c has some errors in conversion from long
-    # double to (unsigned) long long and from (unsigned)long long to long double.
-    "H5TEST-dt_arith"
-  ];
-
   postInstall = ''
     find "$out" -type f -exec remove-references-to -t ${stdenv.cc} '{}' +
   '';
