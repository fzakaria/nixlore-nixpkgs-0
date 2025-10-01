From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] scotch: add musl to passthru.tests
Date: Wed, 01 Oct 2025 06:15:19 +0000
Message-ID: <447645.patch.36214220d7c4@nixpkgs.nixlore.dev>
In-Reply-To: <447645@nixpkgs.nixlore.dev>
References: <447645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447645/commits/36214220d7c4cc749d607ed8a50fc66a59275fb0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scotch/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sc/scotch/package.nix b/pkgs/by-name/sc/scotch/package.nix
index f98420c1e9de..cdc572cbae56 100644
--- a/pkgs/by-name/sc/scotch/package.nix
+++ b/pkgs/by-name/sc/scotch/package.nix
@@ -12,6 +12,7 @@
   mpi,
   withPtScotch ? false,
   testers,
+  pkgsMusl ? { }, # default to empty set to avoid CI fails with allowVariants = false
   nix-update-script,
 }:
 
@@ -73,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
         moduleNames = [ "SCOTCH" ];
         package = finalAttrs.finalPackage;
       };
+      musl = pkgsMusl.scotch or null;
     };
 
     updateScript = nix-update-script { };
