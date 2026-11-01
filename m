From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.polars: use mold linker
Date: Sun, 01 Nov 2026 22:37:25 +0000
Message-ID: <581981.patch.af981ccbc1fd@nixpkgs.nixlore.dev>
In-Reply-To: <581981@nixpkgs.nixlore.dev>
References: <581981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581981/commits/af981ccbc1fdb05a29dab417d6f8558c6f261022
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/polars/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
index 93b6272a2650..4b92a72b1941 100644
--- a/pkgs/development/python-modules/polars/default.nix
+++ b/pkgs/development/python-modules/polars/default.nix
@@ -1,6 +1,8 @@
 {
   lib,
   stdenv,
+  useMoldLinker,
+  mold,
   build,
   buildPythonPackage,
   cargo,
@@ -39,13 +41,14 @@
 }:
 
 let
+  stdenv' = if stdenv.hostPlatform.isLinux then useMoldLinker stdenv else stdenv;
 
   # Hide symbols to prevent accidental use
   rust-jemalloc-sys = throw "polars: use polarsMemoryAllocator over rust-jemalloc-sys";
   jemalloc = throw "polars: use polarsMemoryAllocator over jemalloc";
 in
 
-buildPythonPackage (finalAttrs: {
+buildPythonPackage.override { stdenv = stdenv'; } (finalAttrs: {
   pname = "polars";
   version = "2.1.0";
   pyproject = true;
@@ -78,7 +81,8 @@ buildPythonPackage (finalAttrs: {
     rustPlatform.cargoInstallHook
     rustPlatform.maturinBuildHook
     rustc
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ mold ];
 
   buildInputs = [
     polarsMemoryAllocator
@@ -96,6 +100,9 @@ buildPythonPackage (finalAttrs: {
       lib.optionals (polarsMemoryAllocator.pname == "mimalloc") [
         "--cfg allocator=\"mimalloc\""
       ]
+      ++ lib.optionals stdenv.hostPlatform.isLinux [
+        "-C link-arg=-fuse-ld=mold"
+      ]
     );
     RUST_BACKTRACE = true;
   };
