From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lammps-mpi: fix build with correct mpi arguments
Date: Wed, 15 Jul 2026 10:38:58 +0000
Message-ID: <542190.patch.4e4e5a407f18@nixpkgs.nixlore.dev>
In-Reply-To: <542190@nixpkgs.nixlore.dev>
References: <542190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542190/commits/4e4e5a407f186c4fd693c9aea6123c6c9660b8ea
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lammps-mpi/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/lammps-mpi/package.nix b/pkgs/by-name/la/lammps-mpi/package.nix
index 79c0ebddfd0f..04ad2decc7a3 100644
--- a/pkgs/by-name/la/lammps-mpi/package.nix
+++ b/pkgs/by-name/la/lammps-mpi/package.nix
@@ -6,8 +6,11 @@
 
 lib.lowPrio (
   lammps.override {
-    extraBuildInputs = [
+    extraNativeBuildInputs = [
       mpi
     ];
+    extraCmakeFlags = {
+      BUILD_MPI = "ON";
+    };
   }
 )
