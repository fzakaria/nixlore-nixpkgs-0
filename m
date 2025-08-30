From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustc: fix misnamed "tier1TargetPlatforms"
Date: Sat, 30 Aug 2025 11:23:16 +0000
Message-ID: <438589.patch.69a8fd0bcf15@nixpkgs.nixlore.dev>
In-Reply-To: <438589@nixpkgs.nixlore.dev>
References: <438589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438589/commits/69a8fd0bcf15797a03507ba9fe1d9405071661f6
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://github.com/NixOS/nixpkgs/pull/437113#pullrequestreview-3156043129
---
 pkgs/build-support/rust/rustc-wrapper/default.nix | 2 +-
 pkgs/development/compilers/rust/binary.nix        | 4 ++--
 pkgs/development/compilers/rust/rustc.nix         | 4 ++--
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/rust/rustc-wrapper/default.nix b/pkgs/build-support/rust/rustc-wrapper/default.nix
index 0ba21482053d..230cf8ca032a 100644
--- a/pkgs/build-support/rust/rustc-wrapper/default.nix
+++ b/pkgs/build-support/rust/rustc-wrapper/default.nix
@@ -42,8 +42,8 @@ runCommand "${rustc-unwrapped.pname}-wrapper-${rustc-unwrapped.version}"
         src
         llvm
         llvmPackages
-        tier1TargetPlatforms
         targetPlatforms
+        targetPlatformsWithHostTools
         badTargetPlatforms
         ;
       unwrapped = rustc-unwrapped;
diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
index c504e4400612..eb2af2b5a23e 100644
--- a/pkgs/development/compilers/rust/binary.nix
+++ b/pkgs/development/compilers/rust/binary.nix
@@ -76,7 +76,7 @@ rec {
     setupHooks = ./setup-hook.sh;
 
     passthru = rec {
-      tier1TargetPlatforms = [
+      targetPlatformsWithHostTools = [
         # Platforms with host tools from
         # https://doc.rust-lang.org/nightly/rustc/platform-support.html
         "x86_64-darwin"
@@ -104,7 +104,7 @@ rec {
         "i686-windows"
         "x86_64-windows"
       ];
-      targetPlatforms = tier1TargetPlatforms ++ [
+      targetPlatforms = targetPlatformsWithHostTools ++ [
         # Platforms without host tools from
         # https://doc.rust-lang.org/nightly/rustc/platform-support.html
         "armv5tel-linux"
diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 29c584e86c6a..e6b50ede4df4 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -435,7 +435,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     llvm = llvmShared;
     inherit llvmPackages;
-    inherit (rustc) tier1TargetPlatforms targetPlatforms badTargetPlatforms;
+    inherit (rustc) targetPlatforms targetPlatformsWithHostTools badTargetPlatforms;
     tests = {
       inherit fd ripgrep wezterm;
     }
@@ -451,7 +451,7 @@ stdenv.mkDerivation (finalAttrs: {
       licenses.mit
       licenses.asl20
     ];
-    platforms = rustc.tier1TargetPlatforms;
+    platforms = rustc.targetPlatformsWithHostTools;
     # If rustc can't target a platform, we also can't build rustc for
     # that platform.
     badPlatforms = rustc.badTargetPlatforms;
