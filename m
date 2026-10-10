From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] petsc: disable install checks for ROCm MPI
Date: Sat, 10 Oct 2026 04:34:45 +0000
Message-ID: <572343.patch.fa81326ee7bb@nixpkgs.nixlore.dev>
In-Reply-To: <572343@nixpkgs.nixlore.dev>
References: <572343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572343/commits/fa81326ee7bb783cc59f5b9903b622e243092405
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index 2aef049ff897..5f9683a762d8 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -229,7 +229,8 @@ stdenv.mkDerivation (finalAttrs: {
   # -lpetsc, which is not available in the checkPhase, which is executed before
   # the installPhase. The installCheckPhase comes after the installPhase, so
   # the library is installed and available.
-  doInstallCheck = true;
+  # Sandbox has no GPU
+  doInstallCheck = !(mpiSupport && (mpi.rocmSupport or false));
   installCheckTarget = "check_install";
   # check_install is defined in PETSc's top-level makefile. Select it directly
   # instead of the default GNUmakefile wrapper, then check the installed prefix
