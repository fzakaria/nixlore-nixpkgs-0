From: "D3vil0p3r" <crazysnob@live.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hayabusa-sec: 3.7.0-unstable-2025-12-02 -> 4.0.0
Date: Sun, 09 Aug 2026 08:21:57 +0000
Message-ID: <550720.patch.736a5b6e3a67@nixpkgs.nixlore.dev>
In-Reply-To: <550720@nixpkgs.nixlore.dev>
References: <550720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550720/commits/736a5b6e3a67022d726a7e6c870dcaf192397eb4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 41e26579fc314b224627eb6e8f0721b1555410e8)
---
 pkgs/by-name/ha/hayabusa-sec/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ha/hayabusa-sec/package.nix b/pkgs/by-name/ha/hayabusa-sec/package.nix
index c349e425b990..782d64731923 100644
--- a/pkgs/by-name/ha/hayabusa-sec/package.nix
+++ b/pkgs/by-name/ha/hayabusa-sec/package.nix
@@ -3,26 +3,26 @@
   rustPlatform,
   fetchFromGitHub,
   makeWrapper,
-  unstableGitUpdater,
+  nix-update-script,
   pkg-config,
   openssl,
   rust-jemalloc-sys,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hayabusa-sec";
-  version = "3.7.0-unstable-2025-12-02";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "Yamato-Security";
     repo = "hayabusa";
-    rev = "1c4f332b446f20af154257b2e9b581f7bcb4b1a2";
-    hash = "sha256-JWb54yudfB6pOMZca8sFeoRqNA7M//xJ3IBKfIcGBnM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MabwaHKbbC8fbnICkVMA+bu7zBasIztMR4m0ro8vhYA=";
     # Include the hayabusa-rules
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-JIHkFokaZ+nt1hW+gRxFrb1DVZcm4jsZKT12gx/BRCA=";
+  cargoHash = "sha256-PbzMVJPyBOfpS9j3d0RHOlFNJLApU1Gc5O1ro2LROYY=";
 
   nativeBuildInputs = [
     makeWrapper
@@ -40,6 +40,7 @@ rustPlatform.buildRustPackage {
   # Skipping individual checks causes failure as `--skip` flags
   # end up passed to executing `hayabusa`
   # > error: unexpected argument '--skip' found
+
   doCheck = false;
 
   postInstall = ''
@@ -49,7 +50,7 @@ rustPlatform.buildRustPackage {
     makeWrapper $out/share/hayabusa-sec/hayabusa $out/bin/hayabusa
   '';
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = nix-update-script { rev-prefix = "v"; };
 
   meta = {
     description = "Sigma-based threat hunting and fast forensics timeline generator for Windows event logs";
@@ -60,4 +61,4 @@ rustPlatform.buildRustPackage {
     ];
     mainProgram = "hayabusa";
   };
-}
+})
