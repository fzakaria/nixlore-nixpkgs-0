From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-eval-jobs: switch to nixComponents
Date: Tue, 12 Aug 2025 08:09:42 +0000
Message-ID: <433025.patch.f658d8ee94b2@nixpkgs.nixlore.dev>
In-Reply-To: <433025@nixpkgs.nixlore.dev>
References: <433025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433025/commits/f658d8ee94b2d40ec0fe398105af9a62e104f8c4
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this reduces nix-eval-jobs dependency closures to what it exactly uses
---
 .../package-management/nix-eval-jobs/default.nix | 16 ++++++++++++----
 pkgs/top-level/all-packages.nix                  |  2 +-
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/package-management/nix-eval-jobs/default.nix b/pkgs/tools/package-management/nix-eval-jobs/default.nix
index 05eec1673097..a559c0c0f4bd 100644
--- a/pkgs/tools/package-management/nix-eval-jobs/default.nix
+++ b/pkgs/tools/package-management/nix-eval-jobs/default.nix
@@ -1,15 +1,14 @@
 {
   lib,
   boost,
-  cmake,
   fetchFromGitHub,
   meson,
   ninja,
   curl,
-  nix,
   nlohmann_json,
   pkg-config,
   stdenv,
+  nixComponents,
 }:
 stdenv.mkDerivation rec {
   pname = "nix-eval-jobs";
@@ -24,9 +23,14 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     boost
-    nix
     curl
     nlohmann_json
+    nixComponents.nix-store
+    nixComponents.nix-fetchers
+    nixComponents.nix-expr
+    nixComponents.nix-flake
+    nixComponents.nix-main
+    nixComponents.nix-cmd
   ];
 
   nativeBuildInputs = [
@@ -43,7 +47,11 @@ stdenv.mkDerivation rec {
   # Since this package is intimately tied to a specific Nix release, we
   # propagate the Nix used for building it to make it easier for users
   # downstream to reference it.
-  passthru = { inherit nix; };
+  passthru = {
+    inherit nixComponents;
+    # For nix-fast-build
+    nix = nixComponents.nix-cli;
+  };
 
   meta = {
     description = "Hydra's builtin hydra-eval-jobs as a standalone";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a7a5c9e0ecf..44af9ca9e83a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15766,7 +15766,7 @@ with pkgs;
     );
 
   nix-eval-jobs = callPackage ../tools/package-management/nix-eval-jobs {
-    nix = nixVersions.nix_2_30;
+    nixComponents = nixVersions.nixComponents_2_30;
   };
 
   nix-delegate = haskell.lib.compose.justStaticExecutables haskellPackages.nix-delegate;
