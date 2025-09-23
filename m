From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vector: 0.49.0 -> 0.50.0
Date: Tue, 23 Sep 2025 19:24:42 +0000
Message-ID: <445623.patch.71f7c864d5e0@nixpkgs.nixlore.dev>
In-Reply-To: <445623@nixpkgs.nixlore.dev>
References: <445623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445623/commits/71f7c864d5e0dd88f7b0a83b6b7778b18cf3a48d
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/vectordotdev/vector/releases/tag/v0.50.0
---
 pkgs/by-name/ve/vector/package.nix | 29 +++++++----------------------
 1 file changed, 7 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/ve/vector/package.nix b/pkgs/by-name/ve/vector/package.nix
index be1442314a8c..545d0c9238f3 100644
--- a/pkgs/by-name/ve/vector/package.nix
+++ b/pkgs/by-name/ve/vector/package.nix
@@ -24,21 +24,18 @@
   zlib,
 }:
 
-let
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vector";
-  version = "0.49.0";
-in
-rustPlatform.buildRustPackage {
-  inherit pname version;
+  version = "0.50.0";
 
   src = fetchFromGitHub {
     owner = "vectordotdev";
     repo = "vector";
-    rev = "v${version}";
-    hash = "sha256-sow1BFJgwOOajJ7dTmoUNJ3OpI9/73Uigrcb1CIBOE8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vyRvBCpWOKeI7Y+RbxCdVCAF45vWjC7ZD4PCS0QloPg=";
   };
 
-  cargoHash = "sha256-a7923ubtads5ZLjc+27RHtPFKmgv0aMOxiSrvIVr5VA=";
+  cargoHash = "sha256-4Nsq5Ta08wlHuevOfrr1mPi+qY+49q9S+AtbY35sfEM=";
 
   nativeBuildInputs = [
     pkg-config
@@ -64,19 +61,6 @@ rustPlatform.buildRustPackage {
     zlib
   ];
 
-  patches = [
-    (fetchpatch {
-      name = "1.89-mismatched-lifetime-syntaxes.patch";
-      url = "https://patch-diff.githubusercontent.com/raw/vectordotdev/vector/pull/23645.patch";
-      hash = "sha256-2ADlF4/Z1uR3LR6608lA4tseh+MnHb097PACD/Nq6/0=";
-    })
-  ];
-
-  # Rust 1.80.0 introduced the unexepcted_cfgs lint, which requires crates to allowlist custom cfg options that they inspect.
-  # Upstream is working on fixing this in https://github.com/vectordotdev/vector/pull/20949, but silencing the lint lets us build again until then.
-  # TODO remove when upgrading Vector
-  RUSTFLAGS = "--allow dependency_on_unit_never_type_fallback --allow dead_code";
-
   # Without this, we get SIGSEGV failure
   RUST_MIN_STACK = 33554432;
 
@@ -138,6 +122,7 @@ rustPlatform.buildRustPackage {
   meta = with lib; {
     description = "High-performance observability data pipeline";
     homepage = "https://github.com/vectordotdev/vector";
+    changelog = "https://github.com/vectordotdev/vector/releases/tag/v${finalAttrs.version}";
     license = licenses.mpl20;
     maintainers = with maintainers; [
       thoughtpolice
@@ -146,4 +131,4 @@ rustPlatform.buildRustPackage {
     platforms = with platforms; all;
     mainProgram = "vector";
   };
-}
+})
