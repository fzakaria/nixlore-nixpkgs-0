From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] petsc: add comments for installCheckFlags
Date: Wed, 13 May 2026 18:17:13 +0000
Message-ID: <519873.patch.863a37b6d40b@nixpkgs.nixlore.dev>
In-Reply-To: <519873@nixpkgs.nixlore.dev>
References: <519873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519873/commits/863a37b6d40b375b7def2ce3a6032c7a59a594e8
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index 8df93734e438..a8792cfaf19a 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -231,6 +231,10 @@ stdenv.mkDerivation (finalAttrs: {
   # the library is installed and available.
   doInstallCheck = true;
   installCheckTarget = "check_install";
+  # check_install is defined in PETSc's top-level makefile. Select it directly
+  # instead of the default GNUmakefile wrapper, then check the installed prefix
+  # by pointing PETSC_DIR at $out. PETSC_ARCH must be empty for prefix installs,
+  # where lib/petsc/conf is not nested below an architecture-specific build dir.
   installCheckFlags = [
     "-f"
     "makefile"
