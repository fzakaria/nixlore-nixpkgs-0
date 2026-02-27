From: "Andreas Wendleder" <andreas.wendleder@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openroad: fix linker error and boost compatibility
Date: Fri, 27 Feb 2026 12:17:04 +0000
Message-ID: <494794.patch.b245660c21d2@nixpkgs.nixlore.dev>
In-Reply-To: <494794@nixpkgs.nixlore.dev>
References: <494794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494794/commits/b245660c21d25db404de847f10f2d9e198e34149
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Disable CutGTests to bypass a linker error caused by missing ord::OpenRoad
  symbols in the test target (upstream issue #9563).
- Add fetchpatch to fix compatibility issues with newer Boost versions.
- Remove unnecessary include patch.
---
 pkgs/by-name/op/openroad/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openroad/package.nix b/pkgs/by-name/op/openroad/package.nix
index 84ef0b8b61cf..1dee04cbf9df 100644
--- a/pkgs/by-name/op/openroad/package.nix
+++ b/pkgs/by-name/op/openroad/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   yaml-cpp,
 
   # nativeBuildInputs
@@ -53,6 +54,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-DMyoqDse9W6ahOajEINzFpgLsSKam/I1mQkRSSKepI8=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix-openroad-commit-2a8b2c7.patch";
+      url = "https://github.com/The-OpenROAD-Project/OpenROAD/commit/2a8b2c7dcda87679a69df323b2ada5f3a21554ea.patch";
+      hash = "sha256-vgmVpr+vHbOd8UUUUyJ8sTKi0Y7CWYatF006WX4+zFI=";
+    })
+  ];
+
   nativeBuildInputs = [
     bison
     cmake
@@ -98,10 +107,13 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     patchShebangs etc/
 
-    # C++20 Fixes
-    sed -e '39i #include <cstdint>' -i src/gpl/src/placerBase.h
-    sed -e '37i #include <cstdint>' -i src/gpl/src/routeBase.h
+    # Disable CutGTests because it misses core manager implementation
+    # and fails under strict Nix linking. Filed as issue #9563.
+    if [ -f src/cut/test/cpp/CMakeLists.txt ]; then
+      echo "" > src/cut/test/cpp/CMakeLists.txt
+    fi
   ''
+
   # Disable failing PSM tests on aarch64
   + lib.optionalString stdenv.hostPlatform.isAarch64 ''
     if [ -f src/psm/test/CMakeLists.txt ]; then
