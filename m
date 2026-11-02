From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.polars: use mold linker
Date: Mon, 02 Nov 2026 00:23:30 +0000
Message-ID: <582022.patch.dcb1ebfd4e91@nixpkgs.nixlore.dev>
In-Reply-To: <582022@nixpkgs.nixlore.dev>
References: <582022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582022/commits/dcb1ebfd4e91c25ae298ac38a724cc9c10fa4359
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ross Smyth <18294397+RossSmyth@users.noreply.github.com>
---
 .../python-modules/polars/default.nix           | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
index 34e652cf58c3..f7854047afd8 100644
--- a/pkgs/development/python-modules/polars/default.nix
+++ b/pkgs/development/python-modules/polars/default.nix
@@ -1,6 +1,8 @@
 {
   lib,
   stdenv,
+  useMoldLinker,
+  makeRustPlatform,
   build,
   buildPythonPackage,
   cargo,
@@ -38,13 +40,18 @@
 }:
 
 let
+  stdenv' = if stdenv.hostPlatform.isLinux then useMoldLinker stdenv else stdenv;
+  rustPlatform' = makeRustPlatform {
+    inherit rustc cargo;
+    stdenv = stdenv';
+  };
 
   # Hide symbols to prevent accidental use
   rust-jemalloc-sys = throw "polars: use polarsMemoryAllocator over rust-jemalloc-sys";
   jemalloc = throw "polars: use polarsMemoryAllocator over jemalloc";
 in
 
-buildPythonPackage (finalAttrs: {
+buildPythonPackage.override { stdenv = stdenv'; } (finalAttrs: {
   pname = "polars";
   version = "2.1.0";
   pyproject = true;
@@ -72,10 +79,10 @@ buildPythonPackage (finalAttrs: {
     cargo
     pkg-config
     cmake # libz-ng-sys
-    rustPlatform.cargoSetupHook
-    rustPlatform.cargoBuildHook
-    rustPlatform.cargoInstallHook
-    rustPlatform.maturinBuildHook
+    rustPlatform'.cargoSetupHook
+    rustPlatform'.cargoBuildHook
+    rustPlatform'.cargoInstallHook
+    rustPlatform'.maturinBuildHook
     rustc
   ];
 
