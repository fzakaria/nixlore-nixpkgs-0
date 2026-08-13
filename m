From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openmolcas: 26.02 -> 26.06
Date: Thu, 13 Aug 2026 12:26:58 +0000
Message-ID: <552274.patch.c5f3dec9f41c@nixpkgs.nixlore.dev>
In-Reply-To: <552274@nixpkgs.nixlore.dev>
References: <552274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552274/commits/c5f3dec9f41cda882109a983c82219e23f327d9c
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openmolcas/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openmolcas/package.nix b/pkgs/by-name/op/openmolcas/package.nix
index 8c40ec27fe9d..b1a12bd32d0c 100644
--- a/pkgs/by-name/op/openmolcas/package.nix
+++ b/pkgs/by-name/op/openmolcas/package.nix
@@ -16,6 +16,7 @@
   makeWrapper,
   gsl,
   boost188,
+  libwignernj,
   autoPatchelfHook,
   enableQcmaquis ? true,
   # Note that the CASPT2 module is broken with MPI
@@ -65,13 +66,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "openmolcas";
-  version = "26.02";
+  version = "26.06";
 
   src = fetchFromGitLab {
     owner = "Molcas";
     repo = "OpenMolcas";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-FzO1fvMw+/r6SKiaODlhkmKlbzQ9TXLYXk+xpz/fs2I=";
+    hash = "sha256-y4eUfp8PIeWSuF4j9wT6C8z8rYFySUrNMa4ezI3/kXg=";
   };
 
   patches = [
@@ -110,6 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     boost
     blas-ilp64
     lapack-ilp64
+    libwignernj
   ]
   ++ lib.optionals enableMpi [
     mpi
