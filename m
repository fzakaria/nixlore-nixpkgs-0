From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] valeronoi: migrate to by-name
Date: Tue, 22 Jul 2025 16:32:48 +0000
Message-ID: <427499.patch.f80df9564873@nixpkgs.nixlore.dev>
In-Reply-To: <427499@nixpkgs.nixlore.dev>
References: <427499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427499/commits/f80df9564873a2f4fa75dff25cba3bf59e7e7b1e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valeronoi/package.nix | 44 +++++++++++++--------------
 1 file changed, 22 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/va/valeronoi/package.nix b/pkgs/by-name/va/valeronoi/package.nix
index 9b43a8387dd7..675b32eff088 100644
--- a/pkgs/by-name/va/valeronoi/package.nix
+++ b/pkgs/by-name/va/valeronoi/package.nix
@@ -7,49 +7,49 @@
   cmake,
   gpp,
   mpfr,
-  qtbase,
-  qtimageformats,
-  qtsvg,
-  wrapQtAppsHook,
+  qt6Packages,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "valeronoi";
   version = "0.2.2";
 
   src = fetchFromGitHub {
     owner = "ccoors";
-    repo = pname;
-    tag = "v${version}";
-    sha256 = "sha256-5KXVSIqWDkXnpO+qgBzFtbJb444RW8dIVXp8Y/aAOrk=";
+    repo = "valeronoi";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5KXVSIqWDkXnpO+qgBzFtbJb444RW8dIVXp8Y/aAOrk=";
   };
 
-  buildInputs = [
-    boost
-    cgal
-    gpp
-    mpfr
-    qtbase
-    qtimageformats
-    qtsvg
-  ];
+  buildInputs =
+    [
+      boost
+      cgal
+      gpp
+      mpfr
+    ]
+    ++ (with qt6Packages; [
+      qtbase
+      qtimageformats
+      qtsvg
+    ]);
 
   nativeBuildInputs = [
     cmake
-    wrapQtAppsHook
+    qt6Packages.wrapQtAppsHook
   ];
 
   doCheck = true;
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/ccoors/Valeronoi/";
     description = "WiFi mapping companion app for Valetudo";
-    license = licenses.gpl3Only;
+    license = lib.licenses.gpl3Only;
     platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       nova-madeline
       maeve
     ];
     mainProgram = "valeronoi";
   };
-}
+})
