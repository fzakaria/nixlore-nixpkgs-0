From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] radicle-httpd: use nix-update-script
Date: Fri, 18 Sep 2026 18:43:07 +0000
Message-ID: <564685.patch.ac1ef84b68ad@nixpkgs.nixlore.dev>
In-Reply-To: <564685@nixpkgs.nixlore.dev>
References: <564685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564685/commits/ac1ef84b68adc73958369dd13153017ecd0c5fc5
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicle-httpd/package.nix | 3 ++-
 pkgs/by-name/ra/radicle-httpd/update.sh   | 5 -----
 2 files changed, 2 insertions(+), 6 deletions(-)
 delete mode 100755 pkgs/by-name/ra/radicle-httpd/update.sh

diff --git a/pkgs/by-name/ra/radicle-httpd/package.nix b/pkgs/by-name/ra/radicle-httpd/package.nix
index 3d8b7ac2ed9f..418390064939 100644
--- a/pkgs/by-name/ra/radicle-httpd/package.nix
+++ b/pkgs/by-name/ra/radicle-httpd/package.nix
@@ -14,6 +14,7 @@
   xdg-utils,
   versionCheckHook,
   nixosTests,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -84,7 +85,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru = {
     tests = { inherit (nixosTests) radicle; };
-    updateScript = ./update.sh;
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/by-name/ra/radicle-httpd/update.sh b/pkgs/by-name/ra/radicle-httpd/update.sh
deleted file mode 100755
index 50948c8eef00..000000000000
--- a/pkgs/by-name/ra/radicle-httpd/update.sh
+++ /dev/null
@@ -1,5 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p coreutils gnugrep common-updater-scripts nix-update
-
-version=$(list-git-tags | grep -oP '^releases/\K\d+\.\d+\.\d+$' | sort -rV | head -1)
-nix-update --version="$version" radicle-httpd
