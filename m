From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sherpa: fix Darwin build with CMAKE_INSTALL_NAME_DIR
Date: Sat, 30 May 2026 16:22:21 +0000
Message-ID: <526022.patch.89631dabdd14@nixpkgs.nixlore.dev>
In-Reply-To: <526022@nixpkgs.nixlore.dev>
References: <526022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526022/commits/89631dabdd1436e0b878c27d96538230855fed14
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace post-build install_name_tool/patchelf rpath hacks with
CMAKE_INSTALL_NAME_DIR at configure time.
Remove the aarch64-darwin broken marker.
Add testers.testVersion.
---
 pkgs/by-name/sh/sherpa/package.nix | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/sh/sherpa/package.nix b/pkgs/by-name/sh/sherpa/package.nix
index f931d5437d53..0fac24ffca6e 100644
--- a/pkgs/by-name/sh/sherpa/package.nix
+++ b/pkgs/by-name/sh/sherpa/package.nix
@@ -6,7 +6,7 @@
   gfortran,
   libzip,
   lhapdf,
-  patchelf,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -27,8 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     gfortran
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ patchelf ];
+  ];
 
   buildInputs = [
     libzip
@@ -38,15 +37,12 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     # Needed to initialize a valid SHERPA_LIBRARY_PATH
     "-DCMAKE_INSTALL_LIBDIR=lib"
+    (lib.cmakeFeature "CMAKE_INSTALL_NAME_DIR" "${placeholder "out"}/lib/SHERPA-MC")
   ];
 
-  preFixup =
-    lib.optionalString stdenv.hostPlatform.isDarwin ''
-      install_name_tool -add_rpath "$out"/lib/SHERPA-MC "$out"/bin/Sherpa
-    ''
-    + lib.optionalString stdenv.hostPlatform.isLinux ''
-      patchelf --add-rpath "$out"/lib/SHERPA-MC "$out"/bin/Sherpa
-    '';
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+  };
 
   meta = {
     description = "Monte Carlo event generator for the Simulation of High-Energy Reactions of PArticles";
@@ -54,7 +50,5 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.com/sherpa-team/sherpa";
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ veprbl ];
-    # never built on aarch64-darwin since first introduction in nixpkgs
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
   };
 })
