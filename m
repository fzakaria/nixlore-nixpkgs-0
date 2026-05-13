From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] dolfinx: 0.10.0.post5 -> 0.11.0.post0
Date: Wed, 13 May 2026 18:17:07 +0000
Message-ID: <519873.patch.14ffb1b87aac@nixpkgs.nixlore.dev>
In-Reply-To: <519873@nixpkgs.nixlore.dev>
References: <519873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519873/commits/14ffb1b87aac7dd706439363c3ee6362284e079f
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/FEniCS/dolfinx/compare/v0.10.0.post5...v0.11.0.post0

Changelog: https://github.com/FEniCS/dolfinx/releases/tag/v0.11.0.post0
---
 pkgs/by-name/do/dolfinx/package.nix | 21 ++-------------------
 1 file changed, 2 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/do/dolfinx/package.nix b/pkgs/by-name/do/dolfinx/package.nix
index 8f544b2857ed..402f9b7aa820 100644
--- a/pkgs/by-name/do/dolfinx/package.nix
+++ b/pkgs/by-name/do/dolfinx/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   pkg-config,
   spdlog,
@@ -26,32 +25,16 @@ let
   );
 in
 stdenv.mkDerivation (finalAttrs: {
-  version = "0.10.0.post5";
+  version = "0.11.0.post0";
   pname = "dolfinx";
 
   src = fetchFromGitHub {
     owner = "fenics";
     repo = "dolfinx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CK7YEtJtrx/Mto72RHT4Qjg5StO28Et+FeCYxk5T+8s=";
+    hash = "sha256-brmU6AA7lN4TyHjHcg4mHUIj/OvJ16pfspEN95M4oOE=";
   };
 
-  patches = [
-    # Fix wrong span extent in _lift_bc_interior_facets
-    # https://github.com/FEniCS/dolfinx/pull/4102
-    (fetchpatch {
-      url = "https://github.com/FEniCS/dolfinx/commit/6daca34a075a6dcdfdf77feb13d55d5dbd20e4dd.patch";
-      hash = "sha256-b/C1MqslS2OBCt+kK/+vJjW8pmsJx2FQ36qDtFA1ewI=";
-      includes = [ "cpp/dolfinx/fem/assemble_vector_impl.h" ];
-    })
-    # Fix hdf5 interface for rank 1
-    # https://github.com/FEniCS/dolfinx/pull/4043
-    (fetchpatch {
-      url = "https://github.com/FEniCS/dolfinx/commit/fce7c44f220d4cb94c5149ad28cd1ab00909c319.patch";
-      hash = "sha256-EVm4Rx5UO/3pKIVvjgYAkN+i5QR+u0Nxwxotlf41t+Q=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
