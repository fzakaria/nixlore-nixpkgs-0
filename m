From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scotch: add update script
Date: Wed, 01 Oct 2025 09:25:45 +0000
Message-ID: <447686.patch.cf0a6ccd5dec@nixpkgs.nixlore.dev>
In-Reply-To: <447686@nixpkgs.nixlore.dev>
References: <447686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447686/commits/cf0a6ccd5dec6156bc1f78d9585146fb1ab5f350
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scotch/package.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sc/scotch/package.nix b/pkgs/by-name/sc/scotch/package.nix
index 9fafe1d1da77..3bd7a387d64a 100644
--- a/pkgs/by-name/sc/scotch/package.nix
+++ b/pkgs/by-name/sc/scotch/package.nix
@@ -12,6 +12,7 @@
   mpi,
   withPtScotch ? false,
   testers,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -58,6 +59,14 @@ stdenv.mkDerivation (finalAttrs: {
     mpi
   ];
 
+  # SCOTCH provide compatibility with Metis/Parmetis interface.
+  # We install the metis compatible headers to subdirectory to
+  # avoid conflict with metis/parmetis.
+  postFixup = ''
+    mkdir -p $dev/include/scotch
+    mv $dev/include/{*metis,metisf}.h $dev/include/scotch
+  '';
+
   passthru = {
     tests = {
       cmake-config = testers.hasCmakeConfigModules {
@@ -65,15 +74,9 @@ stdenv.mkDerivation (finalAttrs: {
         package = finalAttrs.finalPackage;
       };
     };
-  };
 
-  # SCOTCH provide compatibility with Metis/Parmetis interface.
-  # We install the metis compatible headers to subdirectory to
-  # avoid conflict with metis/parmetis.
-  postFixup = ''
-    mkdir -p $dev/include/scotch
-    mv $dev/include/{*metis,metisf}.h $dev/include/scotch
-  '';
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Graph and mesh/hypergraph partitioning, graph clustering, and sparse matrix ordering";
