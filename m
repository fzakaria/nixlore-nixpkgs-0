From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] dolfinx: 0.10.0.post3 -> 0.10.0.post4
Date: Fri, 21 Nov 2025 15:43:12 +0000
Message-ID: <463788.patch.a7b38e221cc9@nixpkgs.nixlore.dev>
In-Reply-To: <463788@nixpkgs.nixlore.dev>
References: <463788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463788/commits/a7b38e221cc98e4e25307c5e6f3e239672089ec0
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/FEniCS/dolfinx/releases/tag/v0.10.0.post4
---
 pkgs/by-name/do/dolfinx/package.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/do/dolfinx/package.nix b/pkgs/by-name/do/dolfinx/package.nix
index 93def43bc33b..a44c7e147ce6 100644
--- a/pkgs/by-name/do/dolfinx/package.nix
+++ b/pkgs/by-name/do/dolfinx/package.nix
@@ -12,7 +12,6 @@
   kahip,
   adios2,
   python3Packages,
-  darwinMinVersionHook,
   catch2_3,
   withParmetis ? false,
 }:
@@ -26,20 +25,16 @@ let
   );
 in
 stdenv.mkDerivation (finalAttrs: {
-  version = "0.10.0.post3";
+  version = "0.10.0.post4";
   pname = "dolfinx";
 
   src = fetchFromGitHub {
     owner = "fenics";
     repo = "dolfinx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YsFya92lz9Twc1PsSLGj6tJNvKb+MQfpmN/qOFxbe34=";
+    hash = "sha256-vzP5vBZpUR4HW6yJw1wFtbo/TiZ/k02TXV2Zk42b5aQ=";
   };
 
-  preConfigure = ''
-    cd cpp
-  '';
-
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -49,7 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     dolfinxPackages.kahip
     dolfinxPackages.scotch
   ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin (darwinMinVersionHook "13.3")
   ++ lib.optional withParmetis dolfinxPackages.parmetis;
 
   propagatedBuildInputs = [
@@ -64,6 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.fenics-ffcx
   ];
 
+  cmakeDir = "../cpp";
+
   cmakeFlags = [
     (lib.cmakeBool "DOLFINX_ENABLE_ADIOS2" true)
     (lib.cmakeBool "DOLFINX_ENABLE_PETSC" true)
@@ -81,9 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
       pname = "${finalAttrs.pname}-unittests";
       inherit (finalAttrs) version src;
 
-      preConfigure = ''
-        cd cpp/test
-      '';
+      cmakeDir = "../cpp/test";
 
       nativeBuildInputs = [
         cmake
