From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.torch: put mpi in nativeBuildInputs for MPISupport
Date: Mon, 12 Oct 2026 15:15:41 +0000
Message-ID: <573245.patch.4b3b9f8ce2ce@nixpkgs.nixlore.dev>
In-Reply-To: <573245@nixpkgs.nixlore.dev>
References: <573245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573245/commits/4b3b9f8ce2cee524ed86367db283b2adda418a98
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FindMPI locates MPI through its compiler wrappers (mpicc, mpicxx), which
are only on PATH when mpi is in nativeBuildInputs. With strictDeps, mpi in
buildInputs alone isn't enough: CMake reports "Could NOT find MPI" and
quietly builds without MPI, since USE_MPI defaults to ON and falls back to
OFF. Also set USE_MPI from MPISupport so the choice is explicit.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/development/python-modules/torch/source/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 3586dc3750c5..813bda09d196 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -491,6 +491,9 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
 
     USE_NVSHMEM = setBool withNvshmem;
 
+    # CMake defaults USE_MPI to ON and silently disables it when MPI isn't found; make the choice explicit.
+    USE_MPI = setBool MPISupport;
+
     # Set the correct Python library path, broken since
     # https://github.com/pytorch/pytorch/commit/3d617333e
     PYTHON_LIB_REL_PATH = "${placeholder "out"}/${python.sitePackages}";
@@ -585,6 +588,8 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     ]
   )
   ++ lib.optionals isCudaJetson [ cudaPackages.autoAddCudaCompatRunpath ]
+  # FindMPI locates MPI through its compiler wrappers (mpicc, mpicxx), which must be on PATH.
+  ++ lib.optionals MPISupport [ mpi ]
   ++ lib.optionals rocmSupport [ rocmtoolkit_joined ];
 
   buildInputs = [
