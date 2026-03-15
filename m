From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] adguardhome: improve update script
Date: Sun, 15 Mar 2026 18:14:46 +0000
Message-ID: <500169.patch.d017bc3fbc2d@nixpkgs.nixlore.dev>
In-Reply-To: <500169@nixpkgs.nixlore.dev>
References: <500169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500169/commits/d017bc3fbc2d8d61232ccb289cea5e0c05cbe6ab
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2ac68f6c40bda4ffa04ffdd516697a7842efcc2e)
---
 pkgs/by-name/ad/adguardhome/update.sh | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/adguardhome/update.sh b/pkgs/by-name/ad/adguardhome/update.sh
index 3a7d5bfca69c..77f90b12cb77 100755
--- a/pkgs/by-name/ad/adguardhome/update.sh
+++ b/pkgs/by-name/ad/adguardhome/update.sh
@@ -1,5 +1,5 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i bash -p curl gnugrep jq nix-prefetch nix-update
+#!/usr/bin/env nix-shell
+#!nix-shell --pure -I nixpkgs=. -i bash -p bash cacert common-updater-scripts curl gnugrep jq nix nix-prefetch nix-update
 
 # This file is based on /pkgs/servers/gotify/update.sh
 
@@ -13,7 +13,7 @@ version=$(jq -r '.tag_name' <<<"$latest_release")
 echo "got version $version"
 
 schema_version=$(curl --silent "https://raw.githubusercontent.com/AdguardTeam/AdGuardHome/${version}/internal/configmigrate/configmigrate.go" \
-    | grep -Po '(?<=const LastSchemaVersion uint = )[[:digit:]]+$')
+  | grep -Po '(?<=const LastSchemaVersion uint = )[[:digit:]]+$')
 
 echo "got schema_version $schema_version"
 
