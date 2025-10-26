From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] servo: build with clang
Date: Sun, 26 Oct 2025 08:52:37 +0000
Message-ID: <455758.patch.bcfb7f7247de@nixpkgs.nixlore.dev>
In-Reply-To: <455758@nixpkgs.nixlore.dev>
References: <455758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455758/commits/bcfb7f7247de2e8daf6d67b4c09c06bbaa5bdfde
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which should fix building on Darwin.
---
 pkgs/by-name/se/servo/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index 1a17596d64f5..1cae4d18b1f0 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  clangStdenv,
   rustPlatform,
   fetchFromGitHub,
   nix-update-script,
@@ -52,7 +52,7 @@ let
     ]
   );
   runtimePaths = lib.makeLibraryPath (
-    lib.optionals (stdenv.hostPlatform.isLinux) [
+    lib.optionals clangStdenv.hostPlatform.isLinux [
       xorg.libXcursor
       xorg.libXrandr
       xorg.libXi
@@ -64,7 +64,7 @@ let
   );
 in
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } {
   pname = "servo";
   version = "0.0.1-unstable-2025-10-29";
 
@@ -137,19 +137,19 @@ rustPlatform.buildRustPackage {
     libGL
     zlib
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
+  ++ lib.optionals clangStdenv.hostPlatform.isLinux [
     wayland
     xorg.libX11
     xorg.libxcb
     udev
     vulkan-loader
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+  ++ lib.optionals clangStdenv.hostPlatform.isDarwin [
     apple-sdk_14
   ];
 
   # Builds with additional features for aarch64, see https://github.com/servo/servo/issues/36819
-  buildFeatures = lib.optionals stdenv.hostPlatform.isAarch64 [
+  buildFeatures = lib.optionals clangStdenv.hostPlatform.isAarch64 [
     "servo_allocator/use-system-allocator"
   ];
 
@@ -159,8 +159,8 @@ rustPlatform.buildRustPackage {
       #  cc1plus: error: '-Wformat-security' ignored without '-Wformat'
       "-Wno-error=format-security"
     ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      "-I${lib.getInclude stdenv.cc.libcxx}/include/c++/v1"
+    ++ lib.optionals clangStdenv.hostPlatform.isDarwin [
+      "-I${lib.getInclude clangStdenv.cc.libcxx}/include/c++/v1"
     ]
   );
 
