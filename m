From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vikunja: build veans package
Date: Wed, 16 Sep 2026 07:23:09 +0000
Message-ID: <563798.patch.c1cbe0cb6b78@nixpkgs.nixlore.dev>
In-Reply-To: <563798@nixpkgs.nixlore.dev>
References: <563798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563798/commits/c1cbe0cb6b78a6b3a11805f600b9b3d16c2f0f0b
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2280f2bb2a14b3b6448f7df9ad66f3e06d1ab22b)
---
 pkgs/by-name/vi/vikunja/package.nix | 16 +++++++--
 pkgs/by-name/vi/vikunja/update.sh   | 53 -----------------------------
 pkgs/by-name/vi/vikunja/veans.nix   | 34 ++++++++++++++++++
 3 files changed, 47 insertions(+), 56 deletions(-)
 delete mode 100755 pkgs/by-name/vi/vikunja/update.sh
 create mode 100644 pkgs/by-name/vi/vikunja/veans.nix

diff --git a/pkgs/by-name/vi/vikunja/package.nix b/pkgs/by-name/vi/vikunja/package.nix
index 684b72a32d15..676747e6b222 100644
--- a/pkgs/by-name/vi/vikunja/package.nix
+++ b/pkgs/by-name/vi/vikunja/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  callPackage,
   fetchFromGitHub,
   stdenv,
   nodejs_24,
@@ -11,6 +12,7 @@
   dart-sass,
   writeShellScriptBin,
   nixosTests,
+  nix-update-script,
 }:
 
 let
@@ -82,7 +84,7 @@ let
       }' ${file}
     '';
 in
-buildGoModule {
+buildGoModule (finalAttrs: {
   inherit src version;
   pname = "vikunja";
 
@@ -105,6 +107,7 @@ buildGoModule {
   vendorHash = "sha256-bn+bcGzeB0/KkhPNkbjK/EgKQG3iqVlJxtt6betGUNE=";
 
   inherit frontend;
+  veans = callPackage ./veans.nix { inherit (finalAttrs) src version meta; };
 
   prePatch = ''
     cp -r ${frontend} frontend/dist
@@ -143,7 +146,14 @@ buildGoModule {
   passthru = {
     tests.vikunja = nixosTests.vikunja;
     frontend = frontend;
-    updateScript = ./update.sh;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "frontend"
+        "--subpackage"
+        "veans"
+      ];
+    };
   };
 
   meta = {
@@ -158,4 +168,4 @@ buildGoModule {
     mainProgram = "vikunja";
     platforms = lib.platforms.linux;
   };
-}
+})
diff --git a/pkgs/by-name/vi/vikunja/update.sh b/pkgs/by-name/vi/vikunja/update.sh
deleted file mode 100755
index 1c09f61cb0f6..000000000000
--- a/pkgs/by-name/vi/vikunja/update.sh
+++ /dev/null
@@ -1,53 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nix wget jq nurl
-
-# shellcheck shell=bash
-
-set -euo pipefail
-
-if [[ $# -gt 1 || "${1:-}" == -* ]]; then
-    echo "Regenerates packaging data for the vikunja package."
-    echo "Usage: $0 [version]"
-    exit 1
-fi
-
-version="${1:-}"
-
-NIXPKGS_ROOT="$(git rev-parse --show-toplevel)"
-
-if [ -z "$version" ]; then
-    TOKEN_ARGS=()
-    if [ -n "${GITHUB_TOKEN:-}" ]; then
-        TOKEN_ARGS=(--header "Authorization: token $GITHUB_TOKEN")
-    fi
-    version="$(wget -q -O- ${TOKEN_ARGS[@]+"${TOKEN_ARGS[@]}"} "https://api.github.com/repos/go-vikunja/vikunja/releases?per_page=10" | jq -r '[.[] | select(.prerelease == false)][0].tag_name')"
-fi
-
-# strip leading "v"
-version="${version#v}"
-
-cd "$(dirname "$0")"
-
-# Update version, blank out all hashes so nurl can recompute them
-sed -i -E 's#version = ".*"#version = "'"$version"'"#' package.nix
-sed -i -E '/fetchFromGitHub \{/,/\};/ s#hash = ".*"#hash = ""#' package.nix
-sed -i -E '/fetchPnpmDeps \{/,/\};/ s#hash = ".*"#hash = ""#' package.nix
-sed -i -E 's#vendorHash = ".*"#vendorHash = ""#' package.nix
-
-# Source hash (must be computed first, pnpm and vendor depend on it)
-src_hash=$(nurl -e "(import $NIXPKGS_ROOT/. { }).vikunja.src")
-sed -i -E '/fetchFromGitHub \{/,/\};/ s#hash = ".*"#hash = "'"$src_hash"'"#' package.nix
-
-# pnpm dependencies hash for frontend
-pnpm_hash=$(nurl -e "(import $NIXPKGS_ROOT/. { }).vikunja.frontend.pnpmDeps")
-sed -i -E '/fetchPnpmDeps \{/,/\};/ s#hash = ".*"#hash = "'"$pnpm_hash"'"#' package.nix
-
-# Go modules vendor hash
-vendor_hash=$(nurl -e "(import $NIXPKGS_ROOT/. { }).vikunja.goModules")
-sed -i -E 's#vendorHash = ".*"#vendorHash = "'"$vendor_hash"'"#' package.nix
-
-echo "Update complete!"
-echo "Version: $version"
-echo "Source hash: $src_hash"
-echo "Frontend pnpm hash: $pnpm_hash"
-echo "Go vendor hash: $vendor_hash"
diff --git a/pkgs/by-name/vi/vikunja/veans.nix b/pkgs/by-name/vi/vikunja/veans.nix
new file mode 100644
index 000000000000..a5092462871c
--- /dev/null
+++ b/pkgs/by-name/vi/vikunja/veans.nix
@@ -0,0 +1,34 @@
+{
+  meta,
+  src,
+  version,
+
+  buildGoModule,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "veans";
+  inherit src version;
+
+  __structuredAttrs = true;
+
+  modRoot = "veans";
+
+  vendorHash = "sha256-4Ayug+r7sWL/JZI8fGCyDZ1SaTwCvSWrQpqv7uYCHhc=";
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-X main.version=v${finalAttrs.version}"
+  ];
+
+  # needs a running vikunja instance
+  doCheck = false;
+
+  meta = meta // {
+    description = "A beans-shaped CLI for Vikunja";
+    homepage = "https://vikunja.io/docs/veans/";
+    mainProgram = "veans";
+  };
+})
