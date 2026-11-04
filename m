From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ironcalc: 0.7.1-unstable-2026-04-29 -> 0.9.1
Date: Wed, 04 Nov 2026 19:38:39 +0000
Message-ID: <583298.patch.9fbbaff6fc26@nixpkgs.nixlore.dev>
In-Reply-To: <583298@nixpkgs.nixlore.dev>
References: <583298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583298/commits/9fbbaff6fc26575f510ab6049bd7251f1a640d8d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ir/ironcalc/frontend.nix |  8 +++----
 pkgs/by-name/ir/ironcalc/nodejs.nix   |  7 ++----
 pkgs/by-name/ir/ironcalc/package.nix  | 32 +++++++++++++++------------
 pkgs/by-name/ir/ironcalc/update.sh    | 22 +++++++++++-------
 4 files changed, 38 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/ir/ironcalc/frontend.nix b/pkgs/by-name/ir/ironcalc/frontend.nix
index ef558c39091d..4fd4d4457a59 100644
--- a/pkgs/by-name/ir/ironcalc/frontend.nix
+++ b/pkgs/by-name/ir/ironcalc/frontend.nix
@@ -7,7 +7,7 @@
   bzip2,
   zstd,
   esbuild,
-  wasm-bindgen-cli_0_2_108,
+  wasm-bindgen-cli_0_2_129,
   wasm-pack,
   nodejs,
   typescript_7,
@@ -35,7 +35,7 @@ let
       binaryen
       pkg-config
       python3
-      wasm-bindgen-cli_0_2_108
+      wasm-bindgen-cli_0_2_129
       wasm-pack
       nodejs
       typescript_7
@@ -108,7 +108,7 @@ let
       echo '{"name": "@ironcalc/wasm", "version": "${ironcalc.version}"}' > ../../bindings/wasm/pkg/package.json
     '';
 
-    npmDepsHash = "sha256-jPnUUEOjW9WHVjpBH/qKB4P5RuMI0uvjog8C41cPQdY=";
+    npmDepsHash = "sha256-PEBcOScgBxcskT+vrjM8/MMhGAofYbTR2vN6gQLWRh4=";
 
     preConfigure = ''
       cp -rv ${wasm}/. ../../bindings/wasm/pkg/
@@ -152,7 +152,7 @@ let
         --replace-warn 'onInput={handleChange}' 'onChange={handleChange}'
     '';
 
-    npmDepsHash = "sha256-QVpUV3dxaqiWCF8RC1MR2ylYC500Lbp5pJgzzOrF20c=";
+    npmDepsHash = "sha256-MntYuLaw4svpAU+0JQE0GnKjLFfZnrdreUGbMdT2o+Y=";
 
     preBuild = ''
       # wasm resolution fix
diff --git a/pkgs/by-name/ir/ironcalc/nodejs.nix b/pkgs/by-name/ir/ironcalc/nodejs.nix
index 6082a1a13f9f..f337b9a9cf11 100644
--- a/pkgs/by-name/ir/ironcalc/nodejs.nix
+++ b/pkgs/by-name/ir/ironcalc/nodejs.nix
@@ -1,13 +1,10 @@
 {
-  lib,
   stdenv,
   pnpm,
   pnpmConfigHook,
   fetchPnpmDeps,
   rustPlatform,
   pkg-config,
-  bzip2,
-  zstd,
   ironcalc,
   nodejs,
   cargo,
@@ -29,8 +26,8 @@ stdenv.mkDerivation {
   pnpmDeps = fetchPnpmDeps {
     inherit (ironcalc) src;
     pname = "ironcalc-nodejs";
-    hash = "sha256-WBISZTISqnti5MiI+/rECZw31YumSm7VPN+MYZNoS28=";
-    fetcherVersion = 4;
+    hash = "sha256-qs+oGYjuCzLttjEQmWD4SLdSbWy+G7MCGSWre0m43oA=";
+    fetcherVersion = 5;
     preInstall = ''
       cd bindings/nodejs
     '';
diff --git a/pkgs/by-name/ir/ironcalc/package.nix b/pkgs/by-name/ir/ironcalc/package.nix
index 8247b4765f01..fe7995d2f981 100644
--- a/pkgs/by-name/ir/ironcalc/package.nix
+++ b/pkgs/by-name/ir/ironcalc/package.nix
@@ -16,20 +16,19 @@
   sqlite,
   writeShellApplication,
   symlinkJoin,
-  nix-update-script,
 }:
 
 let
-  version = "0.7.1-unstable-2026-04-29";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "ironcalc";
     repo = "ironcalc";
-    rev = "8461ff71347ab19145cd7ad50ef829181ba765c2";
-    hash = "sha256-vjI3M+hS9bXK8QQlopAy6f4dCISfQHGMvN9sMNKp88Q=";
+    tag = "v${version}";
+    hash = "sha256-uC1ovWBYXwWxaBh85hDSuKPfrx7Kr5gqvbgnc3hwfWA=";
   };
 
-  cargoHash = "sha256-q5DnqhIYKUUqfJ4/TNHYF1QgTbH198QtgirQ+lP30wk=";
+  cargoHash = "sha256-eeyKsKFb4XyCHph3cT4mTj2d3ymM83N8QHRZYFBnjrk=";
 
   meta = {
     description = "Open source selfhosted spreadsheet engine";
@@ -41,8 +40,6 @@ let
     mainProgram = "ironcalc";
     maintainers = with lib.maintainers; [ phanirithvij ];
     teams = with lib.teams; [ ngi ];
-    # see checkNoDefaultFeatures below
-    broken = stdenv.hostPlatform.isAarch64;
   };
 
   server = rustPlatform.buildRustPackage {
@@ -52,13 +49,15 @@ let
     buildAndTestSubdir = "webapp/app.ironcalc.com/server";
     cargoRoot = "webapp/app.ironcalc.com/server";
 
-    cargoHash = "sha256-46IwZJI9AOs+IQFbfz89A2yIi5db7rVMVNsO9W+tn+c=";
+    cargoHash = "sha256-bd1EGOzxpNNdms1F7mEXnC9avn85aVGa3Rcxy+U7+GY=";
 
+    strictDeps = true;
     __structuredAttrs = true;
 
     nativeBuildInputs = [ pkg-config ];
     buildInputs = [
       bzip2
+      sqlite
       zstd
     ];
 
@@ -85,6 +84,17 @@ let
     inherit src version;
     inherit cargoHash;
 
+    cargoBuildFlags = [
+      "--package"
+      "ironcalc"
+    ];
+    cargoTestFlags = [
+      "--package"
+      "ironcalc"
+      "--package"
+      "ironcalc_base"
+    ];
+
     patches = [
       # nix specific issue, can't reproduce without nix, not upstreaming
       ./0001-FIX-test-message.patch
@@ -94,7 +104,6 @@ let
 
     nativeBuildInputs = [
       pkg-config
-      python3
     ];
 
     buildInputs = [
@@ -104,11 +113,6 @@ let
 
     doCheck = true;
 
-    # for aarch64-darwin and aarch64-linux
-    # there are a lot of undefined references to Py
-    # https://github.com/PyO3/pyo3/issues/1800
-    checkNoDefaultFeatures = stdenv.hostPlatform.isAarch64;
-
     doInstallCheck = true;
     installCheckPhase = ''
       runHook preInstallCheck
diff --git a/pkgs/by-name/ir/ironcalc/update.sh b/pkgs/by-name/ir/ironcalc/update.sh
index 8c6be4e60bf5..b5744b7d3728 100755
--- a/pkgs/by-name/ir/ironcalc/update.sh
+++ b/pkgs/by-name/ir/ironcalc/update.sh
@@ -1,27 +1,33 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq common-updater-scripts nix-update
+#!nix-shell -i bash -p gitMinimal common-updater-scripts nix-update
+#shellcheck shell=bash
 
 set -euo pipefail
 
+SCRIPT_DIR="$(dirname "$0")"
+NIXPKGS_ROOT="$(git -C "$SCRIPT_DIR" rev-parse --show-toplevel)"
+cd "$NIXPKGS_ROOT"
+
 owner="ironcalc"
 repo="ironcalc"
-branch="main"
 
-commit=$(curl -s "https://api.github.com/repos/$owner/$repo/branches/$branch" | jq -r .commit.sha)
-date=$(curl -s "https://api.github.com/repos/$owner/$repo/commits/$commit" | jq -r .commit.committer.date | cut -d'T' -f1)
+if [ -n "${1:-}" ]; then
+  new_version="${1#v}"
+else
+  latest_tag=$(list-git-tags --url="https://github.com/$owner/$repo" | grep -E '^v[0-9]+(\.[0-9]+)*$' | sort -V | tail -n1)
+  new_version="${latest_tag#v}"
+fi
 
 current_version=$(nix-instantiate --eval --raw -A ironcalc.version)
-base_version=$(echo "$current_version" | sed -E 's/-unstable-.*//')
-new_version="$base_version-unstable-$date"
 
-echo "Updating ironcalc to $new_version ($commit)"
+echo "Updating ironcalc: $current_version -> $new_version"
 
 if [ "$current_version" = "$new_version" ]; then
     echo "Already up to date: $current_version"
     exit 0
 fi
 
-update-source-version ironcalc "$new_version" --rev="$commit"
+update-source-version ironcalc "$new_version"
 
 echo "Updating hashes..."
 
