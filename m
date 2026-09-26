From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: petsc (rocm)
Date: Sat, 26 Sep 2026 09:13:59 +0000
Message-ID: <566900.c5844905886@nixpkgs.nixlore.dev>
In-Reply-To: <566900@nixpkgs.nixlore.dev>
References: <566900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566900#issuecomment-5844905886
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
diff --git a/pkgs/by-name/mp/mpiCheckPhaseHook/mpi-check-hook.sh b/pkgs/by-name/mp/mpiCheckPhaseHook/mpi-check-hook.sh
index 139dc932366f..79343b4e7784 100644
--- a/pkgs/by-name/mp/mpiCheckPhaseHook/mpi-check-hook.sh
+++ b/pkgs/by-name/mp/mpiCheckPhaseHook/mpi-check-hook.sh
@@ -58,6 +58,8 @@ setupMpiCheck() {
       export HWLOC_XMLFILE="@topology@"
       # Use the network model ob1 instead of ucx.
       export OMPI_MCA_pml=ob1
+
+      export OMPI_MCA_accelerator="${OMPI_MCA_accelerator:-null}"
       ;;
     MPICH)
       # Fix to make mpich run in a sandbox
```
`nix-build . --no-out-link -A pkgs.pkgsRocm.petsc` succeeds.
