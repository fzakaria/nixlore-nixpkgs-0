From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scotch: 7.0.9 -> 7.0.10, add musl to tests
Date: Wed, 01 Oct 2025 09:25:46 +0000
Message-ID: <447686.patch.49797415db38@nixpkgs.nixlore.dev>
In-Reply-To: <447686@nixpkgs.nixlore.dev>
References: <447686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447686/commits/49797415db3890748d4ebb26dd72e0f55a15c5f3
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://gitlab.inria.fr/scotch/scotch/-/tags/v7.0.10

Fixes the musl build, so add that to passthru tests to spot later regressions.
---
 pkgs/by-name/sc/scotch/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scotch/package.nix b/pkgs/by-name/sc/scotch/package.nix
index 3bd7a387d64a..07a39bf3a2e0 100644
--- a/pkgs/by-name/sc/scotch/package.nix
+++ b/pkgs/by-name/sc/scotch/package.nix
@@ -12,19 +12,20 @@
   mpi,
   withPtScotch ? false,
   testers,
+  pkgsMusl ? { }, # default to empty set to avoid CI fails with allowVariants = false
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "scotch";
-  version = "7.0.9";
+  version = "7.0.10";
 
   src = fetchFromGitLab {
     domain = "gitlab.inria.fr";
     owner = "scotch";
     repo = "scotch";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-dbf18XdmDP0KgS4H4L7Wnam7kGF88yBcCvehYRRpHvA=";
+    hash = "sha256-qeMgTkoM/RDsZa0T6hmrDLbLuSeR8WNxllyHSlkMVzA=";
   };
 
   outputs = [
@@ -73,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
         moduleNames = [ "SCOTCH" ];
         package = finalAttrs.finalPackage;
       };
+      musl = pkgsMusl.scotch or null;
     };
 
     updateScript = nix-update-script { };
