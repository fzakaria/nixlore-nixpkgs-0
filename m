From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/65] python3Packages.h5py: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:55:43 +0000
Message-ID: <481065.patch.d22745d0e287@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/d22745d0e2873fa2174e7547d410578fbf13edbd
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/h5py/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/h5py/default.nix b/pkgs/development/python-modules/h5py/default.nix
index 28f5609fd34c..9e58d5641a00 100644
--- a/pkgs/development/python-modules/h5py/default.nix
+++ b/pkgs/development/python-modules/h5py/default.nix
@@ -2,7 +2,6 @@
   lib,
   fetchPypi,
   buildPythonPackage,
-  pythonOlder,
   setuptools,
   numpy,
   hdf5,
@@ -12,7 +11,6 @@
   openssh,
   pytestCheckHook,
   pytest-mpi,
-  cached-property,
 }:
 
 assert hdf5.mpiSupport -> mpi4py != null && hdf5.mpi == mpi4py.mpi;
@@ -71,8 +69,7 @@ buildPythonPackage rec {
   ++ lib.optionals mpiSupport [
     mpi4py
     openssh
-  ]
-  ++ lib.optionals (pythonOlder "3.8") [ cached-property ];
+  ];
 
   nativeCheckInputs = [
     pytestCheckHook
