From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] radicle-explorer: decouple src from radicle-httpd
Date: Mon, 20 Jul 2026 19:04:55 +0000
Message-ID: <543948.patch.78725bba9907@nixpkgs.nixlore.dev>
In-Reply-To: <543948@nixpkgs.nixlore.dev>
References: <543948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543948/commits/78725bba99072edafef6eaf2ffbaa2664a17a4bc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fe9c011edcaf6542af1181f6cd6c398471011cc2)
---
 pkgs/by-name/ra/radicle-explorer/package.nix | 26 ++++++++++++--------
 pkgs/by-name/ra/radicle-httpd/package.nix    |  1 -
 pkgs/by-name/ra/radicle-httpd/update.sh      |  1 -
 3 files changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-explorer/package.nix b/pkgs/by-name/ra/radicle-explorer/package.nix
index 7689932d4b7d..5eeabc912a2c 100644
--- a/pkgs/by-name/ra/radicle-explorer/package.nix
+++ b/pkgs/by-name/ra/radicle-explorer/package.nix
@@ -1,9 +1,12 @@
 {
   lib,
   buildNpmPackage,
+  fetchFromRadicle,
   fetchFromGitHub,
-  radicle-httpd,
   writers,
+  _experimental-update-script-combinators,
+  unstableGitUpdater,
+  nix-update-script,
 }:
 
 let
@@ -20,18 +23,16 @@ in
 
 buildNpmPackage (finalAttrs: {
   pname = "radicle-explorer";
-  inherit (radicle-httpd) version;
+  version = "0-unstable-2026-07-16";
 
-  # radicle-explorer uses the radicle-httpd API, and they are developed in the
-  # same repo. For this reason we pin the sources to each other, but due to
-  # radicle-httpd using a more limited sparse checkout we need to carry a
-  # separate hash.
-  src = radicle-httpd.src.override {
-    hash = "sha256-cnQsPWkRChC8yPrICRoUpGW2GGLB2TK9+3v8ZRGe3x0=";
-    sparseCheckout = [ ];
+  src = fetchFromRadicle {
+    seed = "seed.radicle.dev";
+    repo = "z4V1sjrXqjvFdnCUbxPFqd5p4DtH5";
+    rev = "3c2935704f5767d60b3caf609ef772948bbecb10";
+    hash = "sha256-EpHKuFNgRLwCVdDDRKjPJEvfDpS9qka75B2fQEVc1ns=";
   };
 
-  npmDepsHash = "sha256-8vmAs788PjdUTaQ5E8YLX0KiIPymJbH51oNaGZACe6I=";
+  npmDepsHash = "sha256-74r7cyggbuva9XpW++HdAHHFqEBJ6BgNuJJUR+8HE4c=";
 
   postPatch = ''
     patchShebangs --build ./scripts
@@ -74,6 +75,11 @@ buildNpmPackage (finalAttrs: {
     config:
     finalAttrs.finalPackage.overrideAttrs { configFile = writers.writeJSON "config.json" config; };
 
+  passthru.updateScript = _experimental-update-script-combinators.sequence [
+    (unstableGitUpdater { hardcodeZeroVersion = true; })
+    (nix-update-script { extraArgs = [ "--version=skip" ]; })
+  ];
+
   meta = {
     description = "Web frontend for Radicle";
     longDescription = ''
diff --git a/pkgs/by-name/ra/radicle-httpd/package.nix b/pkgs/by-name/ra/radicle-httpd/package.nix
index 8bc190ee6378..5adf4cb57f0c 100644
--- a/pkgs/by-name/ra/radicle-httpd/package.nix
+++ b/pkgs/by-name/ra/radicle-httpd/package.nix
@@ -19,7 +19,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env.RADICLE_VERSION = finalAttrs.version;
 
-  # You must update the radicle-explorer source hash when changing this.
   src = fetchFromRadicle {
     seed = "seed.radicle.dev";
     repo = "z4V1sjrXqjvFdnCUbxPFqd5p4DtH5";
diff --git a/pkgs/by-name/ra/radicle-httpd/update.sh b/pkgs/by-name/ra/radicle-httpd/update.sh
index 212d9bf7210c..50948c8eef00 100755
--- a/pkgs/by-name/ra/radicle-httpd/update.sh
+++ b/pkgs/by-name/ra/radicle-httpd/update.sh
@@ -3,4 +3,3 @@
 
 version=$(list-git-tags | grep -oP '^releases/\K\d+\.\d+\.\d+$' | sort -rV | head -1)
 nix-update --version="$version" radicle-httpd
-nix-update --version=skip radicle-explorer
