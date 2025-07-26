From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] test
Date: Sat, 26 Jul 2025 11:12:05 +0000
Message-ID: <428572.patch.f391109436f6@nixpkgs.nixlore.dev>
In-Reply-To: <428572@nixpkgs.nixlore.dev>
References: <428572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428572/commits/f391109436f616d9dd384272c3bea1796bff9ef2
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailwindcss_4/package.nix  | 10 +++++++++-
 pkgs/development/compilers/rust/binary.nix |  1 +
 pkgs/development/compilers/rust/rustc.nix  |  1 +
 3 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tailwindcss_4/package.nix b/pkgs/by-name/ta/tailwindcss_4/package.nix
index d569d91a7f2f..3d210f048d43 100644
--- a/pkgs/by-name/ta/tailwindcss_4/package.nix
+++ b/pkgs/by-name/ta/tailwindcss_4/package.nix
@@ -14,6 +14,8 @@
   webkitgtk_4_1,
   wrapGAppsHook3,
   nix-update-script,
+
+  lld,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -41,7 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
       pname
       version
       src
-      #cargoRoot
       ;
     hash = "sha256-MnNcndDbdqJNEISYCXy6TsN4+uk6/ahImAXX6XdBMWs=";
   };
@@ -55,6 +56,10 @@ stdenv.mkDerivation (finalAttrs: {
     pnpm_9.configHook
     rustPlatform.cargoSetupHook
     wrapGAppsHook3
+
+    rustPlatform.rust.cargo
+    rustPlatform.rust.rustc
+    lld
   ];
 
   buildInputs = [
@@ -71,6 +76,9 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
+  cargoBuildFlags = [
+    "--target=wasm32-wasip1-threads"
+  ];
 
   #passthru.tests.helptext = runCommand "tailwindcss-test-helptext" { } ''
   #  ${lib.getExe finalAttrs.finalPackage} --help > $out
diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
index c504e4400612..be242890288d 100644
--- a/pkgs/development/compilers/rust/binary.nix
+++ b/pkgs/development/compilers/rust/binary.nix
@@ -120,6 +120,7 @@ rec {
         "riscv64-netbsd"
         "x86_64-redox"
         "wasm32-wasi"
+        "wasm32-wasip1"
       ];
       badTargetPlatforms = [
         # Rust is currently unable to target the n32 ABI
diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 9b09dddad71b..5d1700250db1 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -155,6 +155,7 @@ stdenv.mkDerivation (finalAttrs: {
           # Other targets that don't need any extra dependencies to build.
           optionals (!fastCross) [
             "wasm32-unknown-unknown"
+            "wasm32-wasip1-threads"
             "wasm32v1-none"
             "bpfel-unknown-none"
             "bpfeb-unknown-none"
