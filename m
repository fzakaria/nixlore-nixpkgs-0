From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnetcdf: 1.14.1 -> 1.15.1
Date: Wed, 18 Nov 2026 17:10:02 +0000
Message-ID: <590001.patch.df39a0863427@nixpkgs.nixlore.dev>
In-Reply-To: <590001@nixpkgs.nixlore.dev>
References: <590001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590001/commits/df39a086342788aecf80a92c6a5f7793c7b6a076
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add bc to nativeCheckInputs: benchmarks/parallel_run.sh computes timings with it, and the ptests target fails without it.

Assisted-by: Claude Code
---
 pkgs/by-name/pn/pnetcdf/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pn/pnetcdf/package.nix b/pkgs/by-name/pn/pnetcdf/package.nix
index 94011e5b4eb0..45b26eb07662 100644
--- a/pkgs/by-name/pn/pnetcdf/package.nix
+++ b/pkgs/by-name/pn/pnetcdf/package.nix
@@ -7,18 +7,19 @@
   perl,
   mpi,
   mpiCheckPhaseHook,
+  bc,
   gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pnetcdf";
-  version = "1.14.1";
+  version = "1.15.1";
 
   src = fetchFromGitHub {
     owner = "Parallel-NetCDF";
     repo = "PnetCDF";
     tag = "checkpoint.${finalAttrs.version}";
-    hash = "sha256-nz40Ji9qh6UatlLOuChsWYvHwfVNacJI87usGBcYyFk=";
+    hash = "sha256-IIUM2NloEgy/Lf6KQqKxsibEEbAJEVpWdofXOxgFfds=";
   };
 
   nativeBuildInputs = [
@@ -37,7 +38,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  nativeCheckInputs = [ mpiCheckPhaseHook ];
+  nativeCheckInputs = [
+    mpiCheckPhaseHook
+    # benchmarks/parallel_run.sh computes timings with bc
+    bc
+  ];
 
   checkTarget = lib.concatStringsSep " " [
     # build all test programs (build only, no run)
