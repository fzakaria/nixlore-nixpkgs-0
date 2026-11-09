From: "sheepforce" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] libxc_7: 7.0.0 -> 7.1.2
Date: Mon, 09 Nov 2026 15:34:03 +0000
Message-ID: <585531.patch.a85d43560b19@nixpkgs.nixlore.dev>
In-Reply-To: <585531@nixpkgs.nixlore.dev>
References: <585531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585531/commits/a85d43560b199834cf890e3ac8804391dcc703b0
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GLM-5.2 in Kilo-Code 7.8.8
---
 pkgs/by-name/li/libxc/package.nix | 24 +++++++++++++++++++-----
 pkgs/top-level/all-packages.nix   |  2 +-
 2 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libxc/package.nix b/pkgs/by-name/li/libxc/package.nix
index 68804d5519d3..7aacb7af06be 100644
--- a/pkgs/by-name/li/libxc/package.nix
+++ b/pkgs/by-name/li/libxc/package.nix
@@ -6,13 +6,14 @@
   cmake,
   gfortran,
   perl,
+  python3,
   version ? "6.2.2",
 }:
 
 let
   versionHashes = {
     "6.2.2" = "sha256-JYhuyW95I7Q0edLIe7H//+ej5vh6MdAGxXjmNxDMuhQ=";
-    "7.0.0" = "sha256-mGyGtKDurOrSS0AYrtwhF62pJGPBLbPPNBgFV7fyyug=";
+    "7.1.2" = "sha256-aziifUOOrL8lkHiZQ8pb3RaKXvXs0mm4qB5gXHlkmZo=";
   };
 
 in
@@ -27,7 +28,7 @@ stdenv.mkDerivation rec {
     hash = versionHashes."${version}";
   };
 
-  patches = [
+  patches = lib.optionals (lib.versionOlder version "7.1.0") [
     # Fix build with newer CMake versions
     (fetchpatch {
       url = "https://gitlab.com/libxc/libxc/-/commit/450202adb8a3d698841dca853f2999b1befd932e.patch";
@@ -35,9 +36,8 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  # Timeout increase has already been included upstream in master.
-  # Check upon updates if this can be removed.
-  postPatch = ''
+  # Timeout increase has been included upstream 7.1.0.
+  postPatch = lib.optionalString (lib.versionOlder version "7.1.0") ''
     substituteInPlace testsuite/CMakeLists.txt \
         --replace "PROPERTIES TIMEOUT 1" "PROPERTIES TIMEOUT 30"
   '';
@@ -51,6 +51,12 @@ stdenv.mkDerivation rec {
     perl
     cmake
     gfortran
+  ]
+  ++ lib.optionals (lib.versionAtLeast version "7.1.0") [
+    (python3.withPackages (ps: [
+      ps.pytest
+      ps.numpy
+    ]))
   ];
 
   preConfigure = ''
@@ -70,6 +76,14 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  # Exclude python-tests: they require ENABLE_PYTHON=ON and the pylibxc module,
+  # which is not built in the default configuration.
+  checkPhase = ''
+    runHook preCheck
+    ctest --exclude-regex python-tests --output-on-failure
+    runHook postCheck
+  '';
+
   meta = {
     description = "Library of exchange-correlation functionals for density-functional theory";
     mainProgram = "xc-info";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b27a6e045e62..ff917aa64c8d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9409,7 +9409,7 @@ with pkgs;
 
   ### SCIENCE/CHEMISTY
 
-  libxc_7 = pkgs.libxc.override { version = "7.0.0"; };
+  libxc_7 = pkgs.libxc.override { version = "7.1.2"; };
 
   molbar = with python3Packages; toPythonApplication molbar;
 
