From: "Philip White" <philip@0xfff.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpiCheckPhaseHook: silence Open MPI rocm accelerator warning
Date: Wed, 18 Nov 2026 18:13:20 +0000
Message-ID: <590016.patch.1fdcaa4010d3@nixpkgs.nixlore.dev>
In-Reply-To: <590016@nixpkgs.nixlore.dev>
References: <590016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590016/commits/1fdcaa4010d3cb7775bf16b2c7f7aa6465ad5bf2
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This aims to fix a build failure for 8 consumers of this dependency.

Since openmpi is built with rocm support in package sets with
config.rocmSupport (e.g. pkgsRocm), every MPI process prints
"No HIP capabale device found. Disabling component." on machines without
a GPU, which is the case in the build sandbox.

PETSc's installCheck diffs the output of its example programs, so the
extra line on stderr made nixpkgs.pkgsRocm.petsc fail its checkPhase.
Exclude the accelerator component in the openmpi setup, as is already
done for the other sandbox-related openmpi noise (hwloc, UCX).

Assisted-by: DeepSeek 4.1 Flash on Neuralwatt
---
 pkgs/by-name/mp/mpiCheckPhaseHook/mpi-check-hook.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mp/mpiCheckPhaseHook/mpi-check-hook.sh b/pkgs/by-name/mp/mpiCheckPhaseHook/mpi-check-hook.sh
index 139dc932366f..d94b11b6f3be 100644
--- a/pkgs/by-name/mp/mpiCheckPhaseHook/mpi-check-hook.sh
+++ b/pkgs/by-name/mp/mpiCheckPhaseHook/mpi-check-hook.sh
@@ -58,6 +58,8 @@ setupMpiCheck() {
       export HWLOC_XMLFILE="@topology@"
       # Use the network model ob1 instead of ucx.
       export OMPI_MCA_pml=ob1
+      # Silence warning about missing HIP device. Warning causes build failures.
+      export OMPI_MCA_accelerator=^rocm
       ;;
     MPICH)
       # Fix to make mpich run in a sandbox
