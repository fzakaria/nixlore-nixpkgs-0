From: "Graham J. Norris" <oss@grahamjnorris.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpiCheckPhaseHook: don't clobber $version with mpichversion output
Date: Wed, 02 Dec 2026 15:24:55 +0000
Message-ID: <596668.patch.d47b1e71e87f@nixpkgs.nixlore.dev>
In-Reply-To: <596668@nixpkgs.nixlore.dev>
References: <596668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596668/commits/d47b1e71e87ff5d4c8749f4587400cf4210649ad
X-GitHub-Login: grahamnorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/mp/mpiCheckPhaseHook/mpi-check-hook.sh | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mp/mpiCheckPhaseHook/mpi-check-hook.sh b/pkgs/by-name/mp/mpiCheckPhaseHook/mpi-check-hook.sh
index 139dc932366f..baec1efa8fd6 100644
--- a/pkgs/by-name/mp/mpiCheckPhaseHook/mpi-check-hook.sh
+++ b/pkgs/by-name/mp/mpiCheckPhaseHook/mpi-check-hook.sh
@@ -6,7 +6,7 @@ setupMpiCheck() {
   # Find out which MPI implementation we are using
   # and set safe defaults that are guaranteed to run
   # on any build machine
-  mpiType="NONE"
+  local mpiType="NONE"
 
   # OpenMPI signature
   if command ompi_info &> /dev/null; then
@@ -19,11 +19,14 @@ setupMpiCheck() {
       echo "WARNING: found OpenMPI and MPICH/MVAPICH executables"
     fi
 
-    version=$(mpichversion)
-    if [[ "$version" == *"MPICH"* ]]; then
+    # Must be local: a global `version` would clobber the derivation's version
+    # for later phases (e.g. pythonMetadataCheckPhase).
+    local mpiVersion
+    mpiVersion=$(mpichversion)
+    if [[ "$mpiVersion" == *"MPICH"* ]]; then
       mpiType="MPICH"
     fi
-    if [[ "$version" == *"MVAPICH"* ]]; then
+    if [[ "$mpiVersion" == *"MVAPICH"* ]]; then
       mpiType="MVAPICH"
     fi
   fi
