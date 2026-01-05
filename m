From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dolfinx: fix build on aarch64-darwin
Date: Mon, 05 Jan 2026 09:48:31 +0000
Message-ID: <477092.patch.2322e6749acb@nixpkgs.nixlore.dev>
In-Reply-To: <477092@nixpkgs.nixlore.dev>
References: <477092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477092/commits/2322e6749acb5c5e51527798dfa4053dd20beb66
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dolfinx/package.nix             | 17 +++++++++++++++++
 .../python-modules/fenics-dolfinx/default.nix   |  6 +-----
 2 files changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/do/dolfinx/package.nix b/pkgs/by-name/do/dolfinx/package.nix
index 4ecc7250aba8..8f544b2857ed 100644
--- a/pkgs/by-name/do/dolfinx/package.nix
+++ b/pkgs/by-name/do/dolfinx/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   pkg-config,
   spdlog,
@@ -35,6 +36,22 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-CK7YEtJtrx/Mto72RHT4Qjg5StO28Et+FeCYxk5T+8s=";
   };
 
+  patches = [
+    # Fix wrong span extent in _lift_bc_interior_facets
+    # https://github.com/FEniCS/dolfinx/pull/4102
+    (fetchpatch {
+      url = "https://github.com/FEniCS/dolfinx/commit/6daca34a075a6dcdfdf77feb13d55d5dbd20e4dd.patch";
+      hash = "sha256-b/C1MqslS2OBCt+kK/+vJjW8pmsJx2FQ36qDtFA1ewI=";
+      includes = [ "cpp/dolfinx/fem/assemble_vector_impl.h" ];
+    })
+    # Fix hdf5 interface for rank 1
+    # https://github.com/FEniCS/dolfinx/pull/4043
+    (fetchpatch {
+      url = "https://github.com/FEniCS/dolfinx/commit/fce7c44f220d4cb94c5149ad28cd1ab00909c319.patch";
+      hash = "sha256-EVm4Rx5UO/3pKIVvjgYAkN+i5QR+u0Nxwxotlf41t+Q=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
diff --git a/pkgs/development/python-modules/fenics-dolfinx/default.nix b/pkgs/development/python-modules/fenics-dolfinx/default.nix
index fac894456263..9788809e6039 100644
--- a/pkgs/development/python-modules/fenics-dolfinx/default.nix
+++ b/pkgs/development/python-modules/fenics-dolfinx/default.nix
@@ -1,8 +1,6 @@
 {
   lib,
   stdenv,
-  toPythonModule,
-  fetchFromGitHub,
   buildPythonPackage,
 
   # build-system
@@ -16,7 +14,6 @@
 
   # buildInputs
   dolfinx,
-  darwinMinVersionHook,
 
   # dependency
   numpy,
@@ -87,8 +84,7 @@ buildPythonPackage (finalAttrs: {
 
   buildInputs = [
     fenicsPackages.dolfinx
-  ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin (darwinMinVersionHook "13.3");
+  ];
 
   dependencies = [
     numpy
