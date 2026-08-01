From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] Revert "qt6.qtdeclarative: work around `ld64` hardening issue"
Date: Sat, 01 Aug 2026 11:11:22 +0000
Message-ID: <548043.patch.88a69da53304@nixpkgs.nixlore.dev>
In-Reply-To: <548043@nixpkgs.nixlore.dev>
References: <548043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548043/commits/88a69da533047536c1166180861acaa391057c9b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e8042ddc4329e82b132d8bbf991507ca0d9bbf98.
---
 .../libraries/qt-6/modules/qtdeclarative/default.nix     | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
index dde1935940c8..cfcdb5f6c59a 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
@@ -11,8 +11,6 @@
   pkgsBuildBuild,
   replaceVars,
   fetchpatch,
-  # TODO: Clean up on `staging`.
-  llvmPackages,
 }:
 
 qtModule {
@@ -29,8 +27,6 @@ qtModule {
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.sigtool
-    # TODO: Clean up on `staging`.
-    llvmPackages.lld
   ];
 
   patches = [
@@ -73,11 +69,6 @@ qtModule {
     "-DQt6QmlTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools"
   ];
 
-  env = lib.optionalAttrs (stdenv.hostPlatform.isDarwin) {
-    # TODO: Clean up on `staging`.
-    NIX_CFLAGS_LINK = "-fuse-ld=lld";
-  };
-
   meta.maintainers = with lib.maintainers; [
     nickcao
     outfoxxed
