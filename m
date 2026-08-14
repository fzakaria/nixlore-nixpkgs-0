From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zenoh-c: fix CMake export + more features + clean
Date: Fri, 14 Aug 2026 09:43:50 +0000
Message-ID: <552603.patch.c58766579d10@nixpkgs.nixlore.dev>
In-Reply-To: <552603@nixpkgs.nixlore.dev>
References: <552603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552603/commits/c58766579d10ac20315da7deb142e17f40140846
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Markus Kowalewski <markus.kowalewski@gmail.com>
---
 pkgs/by-name/ze/zenoh-c/package.nix | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zenoh-c/package.nix b/pkgs/by-name/ze/zenoh-c/package.nix
index 1df4eaac5ac4..97bf0fed78ac 100644
--- a/pkgs/by-name/ze/zenoh-c/package.nix
+++ b/pkgs/by-name/ze/zenoh-c/package.nix
@@ -8,7 +8,7 @@
   rustc,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "zenoh-c";
   version = "1.9.0"; # nixpkgs-update: no auto update
 
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit src pname version;
+    inherit (finalAttrs) src pname version;
     hash = "sha256-7xWu9wgZqDzd60buMnF9B6Y5LRkG5C2JWiG7VwgSCvU=";
   };
 
@@ -31,6 +31,15 @@ stdenv.mkDerivation rec {
     "dev"
   ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    # Those features are used by
+    # https://github.com/ros2/rmw_zenoh/blob/rolling/zenoh_cpp_vendor/CMakeLists.txt
+    (lib.cmakeBool "ZENOHC_BUILD_WITH_SHARED_MEMORY" true)
+    (lib.cmakeBool "ZENOHC_BUILD_WITH_UNSTABLE_API" true)
+    (lib.cmakeFeature "ZENOHC_CARGO_FLAGS" "--features=zenoh/transport_serial")
+  ];
+
   nativeBuildInputs = [
     cmake
     cargo
@@ -38,11 +47,17 @@ stdenv.mkDerivation rec {
     rustc
   ];
 
+  # ref. https://github.com/eclipse-zenoh/zenoh-c/pull/1314
   postInstall = ''
     substituteInPlace $out/lib/pkgconfig/zenohc.pc \
       --replace-fail "\''${prefix}/" ""
+    substituteInPlace $out/lib/cmake/zenohc/zenohcConfig.cmake \
+      --replace-fail "''${PACKAGE_PREFIX_DIR}" "$out"
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     description = "C API for zenoh";
     homepage = "https://github.com/eclipse-zenoh/zenoh-c";
@@ -52,4 +67,4 @@ stdenv.mkDerivation rec {
     ];
     maintainers = with lib.maintainers; [ markuskowa ];
   };
-}
+})
