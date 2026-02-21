From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openscad-unstable: 2021.01-unstable-2025-10-27 -> 2021.01-unstable-2026-02-18
Date: Sat, 21 Feb 2026 11:58:56 +0000
Message-ID: <492737.patch.7854561a06a9@nixpkgs.nixlore.dev>
In-Reply-To: <492737@nixpkgs.nixlore.dev>
References: <492737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492737/commits/7854561a06a9e19f561cccccc27b032e7e179e49
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also: added myself as maintainer, as I am often contributing to this package.

Signed-off-by: Henner Zeller <h.zeller@acm.org>
---
 pkgs/by-name/op/openscad-unstable/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
index 4340ae1f6002..d4c8c74c9d20 100644
--- a/pkgs/by-name/op/openscad-unstable/package.nix
+++ b/pkgs/by-name/op/openscad-unstable/package.nix
@@ -10,6 +10,7 @@
   bison,
   boost,
   cairo,
+  catch2_3,
   cgal,
   clipper2,
   double-conversion,
@@ -56,12 +57,13 @@ let
 in
 clangStdenv.mkDerivation rec {
   pname = "openscad-unstable";
-  version = "2021.01-unstable-2025-10-27";
+  unstable_date = "2026-02-18";
+  version = "2021.01-unstable-${unstable_date}";
   src = fetchFromGitHub {
     owner = "openscad";
     repo = "openscad";
-    rev = "aa785fe4ab3d52450a5e51eb73585ac9bbcc8798";
-    hash = "sha256-TngfItArYtm8243DdYkQlkfc/MBTZGYrf08hfloWRWk=";
+    rev = "231f4f8d5e3a0697825455cccbd2edb2fb9491cd";
+    hash = "sha256-YAKXU3z4ZBviGnt0LFgrS6yeEMm3REdkhyfJ4bZ4Vo8=";
     fetchSubmodules = true; # Only really need sanitizers-cmake and MCAD and manifold
   };
 
@@ -80,6 +82,7 @@ clangStdenv.mkDerivation rec {
     with libsForQt5;
     with qt5;
     [
+      catch2_3
       clipper2
       glm
       onetbb
@@ -121,7 +124,8 @@ clangStdenv.mkDerivation rec {
     "-DUSE_BUILTIN_OPENCSG=OFF"
     "-DUSE_BUILTIN_MANIFOLD=OFF"
     "-DUSE_BUILTIN_CLIPPER2=OFF"
-    "-DOPENSCAD_VERSION=\"${builtins.replaceStrings [ "-" ] [ "." ] (lib.strings.getVersion version)}\""
+    # Derive version from our unstable date
+    "-DOPENSCAD_VERSION='${builtins.replaceStrings [ "-" ] [ "." ] unstable_date}-unstable'"
     "-DCMAKE_UNITY_BUILD=OFF" # broken compile with unity
     # IPO
     "-DCMAKE_EXE_LINKER_FLAGS=-fuse-ld=lld"
@@ -148,6 +152,8 @@ clangStdenv.mkDerivation rec {
   '';
 
   postPatch = ''
+    patchShebangs scripts/
+
     # Take Python3 executable as passed
     sed -e '/set(VENV_DIR /d' -i tests/cmake/ImageCompare.cmake
     sed -e '/find_path(VENV_BIN_PATH /d' -i tests/cmake/ImageCompare.cmake
@@ -193,6 +199,7 @@ clangStdenv.mkDerivation rec {
     license = lib.licenses.gpl3;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
+      hzeller
       pca006132
       raskin
     ];
