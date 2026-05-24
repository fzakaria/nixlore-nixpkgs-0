From: "Admin" <admin@plan.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 78/85] rolldown: 1.0.0-rc.12 -> 1.0.0
Date: Sun, 24 May 2026 16:41:37 +0000
Message-ID: <523674.patch.32011f0e2e20@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/32011f0e2e208b288a7c6f1554c1192a976f9210
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinned to rustPackages_1_95 because oxc_transformer 0.129.0 uses
`if let` guards, which were not stabilized until Rust 1.95.
---
 pkgs/by-name/ro/rolldown/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ro/rolldown/package.nix b/pkgs/by-name/ro/rolldown/package.nix
index 18a7aa5fe41a..620726a9bf5a 100644
--- a/pkgs/by-name/ro/rolldown/package.nix
+++ b/pkgs/by-name/ro/rolldown/package.nix
@@ -6,11 +6,11 @@
   pnpmConfigHook,
   pnpm_10,
   nodejs_22,
-  rustPlatform,
-  cargo,
-  rustc,
+  # rolldown 1.0.0 requires Rust 1.95 (oxc_transformer uses stabilized-in-1.95
+  # `if let` guards); the nixpkgs default is still 1.94, so pull 1.95 explicitly.
+  rustPackages_1_95,
   cmake,
-  version ? "1.0.0-rc.12",
+  version ? "1.0.0",
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "rolldown";
@@ -22,13 +22,13 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rolldown";
     repo = "rolldown";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G26fPJElnIob1b94KqM5b2A64qs+x/d8FNrAsaN8BOI=";
+    hash = "sha256-EbxZe2JBj69F6bpPn4X7BTRE/dTb/mUIvvqw7oqhAe8=";
   };
-  cargoDeps = rustPlatform.fetchCargoVendor {
+  cargoDeps = rustPackages_1_95.rustPlatform.fetchCargoVendor {
     pname = "rolldown";
     version = finalAttrs.version;
     src = finalAttrs.src;
-    hash = "sha256-btGnMU+t8zij/gRfFp5p6h2/781IZM5AWvZNqC2dfNs=";
+    hash = "sha256-VDDbS45Lefs/4x0fU1rULgBtjzZJgL1t2lYwENPknEE=";
   };
   pnpmDeps = fetchPnpmDeps {
     pname = "rolldown";
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     src = finalAttrs.src;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-lQVbYV8S3P1+AQwF9PBDxJqbKf9jBAtwymKcxQ55FeQ=";
+    hash = "sha256-pq94ZI0WW9XJFzecdiM/PaOUp7DSSOWWjRO91rd8Xs4=";
   };
 
   # cmake is only needed for Rust build (mimalloc-sys), not for a top-level configure
@@ -46,9 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
     pnpmConfigHook
     pnpm_10
     nodejs_22
-    rustPlatform.cargoSetupHook
-    cargo
-    rustc
+    rustPackages_1_95.rustPlatform.cargoSetupHook
+    rustPackages_1_95.cargo
+    rustPackages_1_95.rustc
     cmake
   ];
 
