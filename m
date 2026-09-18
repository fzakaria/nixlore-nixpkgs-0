From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] radicle-artifact: use nix-update-script
Date: Fri, 18 Sep 2026 18:43:09 +0000
Message-ID: <564685.patch.7e63f4f77a63@nixpkgs.nixlore.dev>
In-Reply-To: <564685@nixpkgs.nixlore.dev>
References: <564685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564685/commits/7e63f4f77a63dd065e634aef90cff732c7169d6a
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicle-artifact/package.nix | 3 ++-
 pkgs/by-name/ra/radicle-artifact/update.sh   | 5 -----
 2 files changed, 2 insertions(+), 6 deletions(-)
 delete mode 100755 pkgs/by-name/ra/radicle-artifact/update.sh

diff --git a/pkgs/by-name/ra/radicle-artifact/package.nix b/pkgs/by-name/ra/radicle-artifact/package.nix
index f229275e1ab1..346dae44f4f9 100644
--- a/pkgs/by-name/ra/radicle-artifact/package.nix
+++ b/pkgs/by-name/ra/radicle-artifact/package.nix
@@ -7,6 +7,7 @@
   stdenv,
   gitMinimal,
   versionCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -36,7 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # tests segfault on darwin
   doCheck = !stdenv.hostPlatform.isDarwin;
 
-  passthru.updateScript = ./update.sh;
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Secure artifact distribution for Radicle";
diff --git a/pkgs/by-name/ra/radicle-artifact/update.sh b/pkgs/by-name/ra/radicle-artifact/update.sh
deleted file mode 100755
index e9b3d5cd10a4..000000000000
--- a/pkgs/by-name/ra/radicle-artifact/update.sh
+++ /dev/null
@@ -1,5 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p coreutils gnugrep common-updater-scripts nix-update
-
-version=$(list-git-tags | grep -oP '^releases/\K\d+\.\d+\.\d+$' | sort -rV | head -1)
-nix-update --version="$version" radicle-artifact
