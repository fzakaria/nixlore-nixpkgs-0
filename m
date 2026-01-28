From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vtfedit: use scopes as arguments, remove all-packages.nix override
Date: Wed, 28 Jan 2026 00:59:14 +0000
Message-ID: <484596.patch.55145845c6fc@nixpkgs.nixlore.dev>
In-Reply-To: <484596@nixpkgs.nixlore.dev>
References: <484596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484596/commits/55145845c6fc4fd9ee3d5016d036e486838b4324
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vt/vtfedit/package.nix | 6 ++++--
 pkgs/top-level/all-packages.nix     | 4 ----
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/vt/vtfedit/package.nix b/pkgs/by-name/vt/vtfedit/package.nix
index f222b329cc13..525eaf3ec79a 100644
--- a/pkgs/by-name/vt/vtfedit/package.nix
+++ b/pkgs/by-name/vt/vtfedit/package.nix
@@ -7,10 +7,12 @@
 
   copyDesktopItems,
   makeWrapper,
-  wine,
+  wineWowPackages,
   winetricks,
 }:
-
+let
+  wine = wineWowPackages.staging;
+in
 stdenv.mkDerivation rec {
   pname = "vtfedit";
   version = "1.3.3";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ab11ab15070..37118fc0eca2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7994,10 +7994,6 @@ with pkgs;
     gtkVersion = "4";
   };
 
-  vtfedit = callPackage ../by-name/vt/vtfedit/package.nix {
-    wine = wineWowPackages.staging;
-  };
-
   inherit (callPackage ../development/libraries/vtk { }) vtk_9_5;
 
   vtk = vtk_9_5;
