From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] scotch: add update script
Date: Wed, 01 Oct 2025 06:15:18 +0000
Message-ID: <447645.patch.03cba7363335@nixpkgs.nixlore.dev>
In-Reply-To: <447645@nixpkgs.nixlore.dev>
References: <447645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447645/commits/03cba73633358c1a2f8a4d5afc36c6e34ac57dac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scotch/package.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sc/scotch/package.nix b/pkgs/by-name/sc/scotch/package.nix
index e1977db4cf05..f98420c1e9de 100644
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
