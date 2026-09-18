From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] radicle-desktop: use nix-update-script
Date: Fri, 18 Sep 2026 18:43:08 +0000
Message-ID: <564685.patch.f71bcafb2bba@nixpkgs.nixlore.dev>
In-Reply-To: <564685@nixpkgs.nixlore.dev>
References: <564685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564685/commits/f71bcafb2bba9a6f77df92323766c3d164fded1c
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicle-desktop/package.nix | 3 ++-
 pkgs/by-name/ra/radicle-desktop/update.sh   | 5 -----
 2 files changed, 2 insertions(+), 6 deletions(-)
 delete mode 100755 pkgs/by-name/ra/radicle-desktop/update.sh

diff --git a/pkgs/by-name/ra/radicle-desktop/package.nix b/pkgs/by-name/ra/radicle-desktop/package.nix
index f44b0e426beb..2b7e5eb54bbc 100644
--- a/pkgs/by-name/ra/radicle-desktop/package.nix
+++ b/pkgs/by-name/ra/radicle-desktop/package.nix
@@ -23,6 +23,7 @@
   rustfmt,
   clippy,
   writableTmpDirAsHomeHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -141,7 +142,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru = {
     inherit (finalAttrs) env;
-    updateScript = ./update.sh;
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/by-name/ra/radicle-desktop/update.sh b/pkgs/by-name/ra/radicle-desktop/update.sh
deleted file mode 100755
index 4d1916a56aec..000000000000
--- a/pkgs/by-name/ra/radicle-desktop/update.sh
+++ /dev/null
@@ -1,5 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p coreutils gnugrep common-updater-scripts nix-update
-
-version=$(list-git-tags | grep -oP '^releases/\K\d+\.\d+\.\d+$' | sort -rV | head -1)
-nix-update --version="$version" radicle-desktop
