From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] flightgear: port to finalattrs, move data into passthru
Date: Tue, 19 May 2026 20:29:43 +0000
Message-ID: <522052.patch.6e04754089b4@nixpkgs.nixlore.dev>
In-Reply-To: <522052@nixpkgs.nixlore.dev>
References: <522052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522052/commits/6e04754089b41362e8a527a1f2fa0a37fadd5213
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flightgear/package.nix | 53 +++++++++++++-------------
 1 file changed, 27 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/fl/flightgear/package.nix b/pkgs/by-name/fl/flightgear/package.nix
index 514705cf3d3a..8c4d603e457a 100644
--- a/pkgs/by-name/fl/flightgear/package.nix
+++ b/pkgs/by-name/fl/flightgear/package.nix
@@ -35,36 +35,16 @@
 }:
 
 let
-  version = "2024.1.5";
-  data = stdenv.mkDerivation rec {
-    pname = "flightgear-data";
-    inherit version;
-
-    src = fetchFromGitLab {
-      owner = "flightgear";
-      repo = "fgdata";
-      tag = version;
-      hash = "sha256-8B5wSYjkWuPEySpqBiprZ+jrHy01HA9+iX70wNAn81s=";
-    };
-
-    dontUnpack = true;
-
-    installPhase = ''
-      mkdir -p "$out/share/FlightGear"
-      cp ${src}/* -a "$out/share/FlightGear/"
-    '';
-  };
   openscenegraph = callPackage ./openscenegraph-flightgear.nix { };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "flightgear";
-  # inheriting data for `nix-prefetch-url -A pkgs.flightgear.data.src`
-  inherit version data;
+  version = "2024.1.5";
 
   src = fetchFromGitLab {
     owner = "flightgear";
     repo = "flightgear";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-sORiO0SDChIVWIhGKelm7IE/cZ40gMqlZ1OoZZna7kI=";
   };
 
@@ -111,7 +91,7 @@ stdenv.mkDerivation rec {
     lib.cmakeFeature "CMAKE_OSX_DEPLOYMENT_TARGET" "11.0"
   );
 
-  qtWrapperArgs = [ "--set FG_ROOT ${data}/share/FlightGear" ];
+  qtWrapperArgs = [ "--set FG_ROOT ${finalAttrs.passthru.data}/share/FlightGear" ];
 
   postInstall = ''
     # Remove redundant AppImage artifacts
@@ -127,7 +107,28 @@ stdenv.mkDerivation rec {
     ln -s "$out/Applications/FlightGear.app/Contents/MacOS/FlightGear" "$out/bin/fgfs"
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+
+    data = stdenv.mkDerivation {
+      pname = "flightgear-data";
+      inherit (finalAttrs) version;
+
+      src = fetchFromGitLab {
+        owner = "flightgear";
+        repo = "fgdata";
+        tag = finalAttrs.version;
+        hash = "sha256-8B5wSYjkWuPEySpqBiprZ+jrHy01HA9+iX70wNAn81s=";
+      };
+
+      dontUnpack = true;
+
+      installPhase = ''
+        mkdir -p "$out/share/FlightGear"
+        cp -a "$src"/* "$out/share/FlightGear/"
+      '';
+    };
+  };
 
   meta = {
     description = "Flight simulator";
@@ -140,4 +141,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     mainProgram = "fgfs";
   };
-}
+})
