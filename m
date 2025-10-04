From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openvdb: build with python module support
Date: Sat, 04 Oct 2025 10:51:47 +0000
Message-ID: <448512.patch.70a521b04ff7@nixpkgs.nixlore.dev>
In-Reply-To: <448512@nixpkgs.nixlore.dev>
References: <448512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448512/commits/70a521b04ff762d4707930136093513d8e0be39e
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvdb/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openvdb/package.nix b/pkgs/by-name/op/openvdb/package.nix
index 14f9a8a11fc1..4751ea98f22d 100644
--- a/pkgs/by-name/op/openvdb/package.nix
+++ b/pkgs/by-name/op/openvdb/package.nix
@@ -8,6 +8,7 @@
   c-blosc,
   onetbb,
   zlib,
+  python3Packages,
 }:
 
 stdenv.mkDerivation rec {
@@ -26,7 +27,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-28vrIlruPl1tvw2JhjIAARtord45hqCqnA9UNnu4Z70=";
   };
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    python3Packages.nanobind
+  ];
 
   buildInputs = [
     boost
@@ -37,14 +41,18 @@ stdenv.mkDerivation rec {
   ];
 
   cmakeFlags = [
+    "-DOPENVDB_BUILD_PYTHON_MODULE=ON"
+    "-DUSE_NUMPY=ON"
+    "-DOPENVDB_PYTHON_WRAP_ALL_GRID_TYPES=ON"
     "-DOPENVDB_CORE_STATIC=OFF"
     "-DOPENVDB_BUILD_NANOVDB=ON"
+    "-Dnanobind_DIR=${python3Packages.nanobind}/${python3Packages.python.sitePackages}/nanobind/cmake"
   ];
 
   postFixup = ''
     substituteInPlace $dev/lib/cmake/OpenVDB/FindOpenVDB.cmake \
-      --replace \''${OPENVDB_LIBRARYDIR} $out/lib \
-      --replace \''${OPENVDB_INCLUDEDIR} $dev/include
+      --replace-fail \''${OPENVDB_LIBRARYDIR} $out/lib \
+      --replace-fail \''${OPENVDB_INCLUDEDIR} $dev/include
   '';
 
   meta = with lib; {
