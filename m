From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] freecad: unvendor kdl
Date: Wed, 05 Nov 2025 21:01:26 +0000
Message-ID: <458943.patch.65b1d6320b18@nixpkgs.nixlore.dev>
In-Reply-To: <458943@nixpkgs.nixlore.dev>
References: <458943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458943/commits/65b1d6320b18905581c022b3996e8fda6d15dd02
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freecad/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index c98d0a4cd32d..22fbb4681e8b 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -30,6 +30,7 @@
   nix-update-script,
   gmsh,
   which,
+  orocos-kdl,
 }:
 let
   pythonDeps = with python3Packages; [
@@ -90,6 +91,7 @@ freecad-utils.makeCustomizable (
       zlib
       opencascade-occt
       microsoft-gsl
+      orocos-kdl
       qt6.qtbase
       qt6.qtsvg
       qt6.qttools
@@ -129,6 +131,7 @@ freecad-utils.makeCustomizable (
       "-DFREECAD_USE_PYBIND11=ON"
       "-DBUILD_QT5=OFF"
       "-DBUILD_QT6=ON"
+      "-DREECAD_USE_EXTERNAL_KDL=ON"
     ];
 
     qtWrapperArgs =
