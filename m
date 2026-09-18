From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] rad-key: use nix-update-script
Date: Fri, 18 Sep 2026 18:43:05 +0000
Message-ID: <564685.patch.6d90a0f3710e@nixpkgs.nixlore.dev>
In-Reply-To: <564685@nixpkgs.nixlore.dev>
References: <564685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564685/commits/6d90a0f3710e4441dc488338038f093ab5c87321
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rad-key/package.nix | 3 ++-
 pkgs/by-name/ra/rad-key/update.sh   | 5 -----
 2 files changed, 2 insertions(+), 6 deletions(-)
 delete mode 100755 pkgs/by-name/ra/rad-key/update.sh

diff --git a/pkgs/by-name/ra/rad-key/package.nix b/pkgs/by-name/ra/rad-key/package.nix
index 66e595291516..c65cd8bb9d73 100644
--- a/pkgs/by-name/ra/rad-key/package.nix
+++ b/pkgs/by-name/ra/rad-key/package.nix
@@ -4,6 +4,7 @@
   fetchFromRadicle,
   zig_0_17,
   versionCheckHook,
+  nix-update-script,
 }:
 
 let
@@ -31,7 +32,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
-  passthru.updateScript = ./update.sh;
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Convert between Radicle identities and public SSH keys";
diff --git a/pkgs/by-name/ra/rad-key/update.sh b/pkgs/by-name/ra/rad-key/update.sh
deleted file mode 100755
index ea473a62bec4..000000000000
--- a/pkgs/by-name/ra/rad-key/update.sh
+++ /dev/null
@@ -1,5 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p coreutils gnugrep common-updater-scripts nix-update
-
-version=$(list-git-tags | grep -oP '^releases/\K\d+\.\d+\.\d+$' | sort -rV | head -1)
-nix-update --version="$version" rad-key
