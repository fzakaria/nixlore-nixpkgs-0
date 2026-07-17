From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phira{,-unwrapped,-free}: 0.7.1 -> 0.8.0; add update script
Date: Fri, 17 Jul 2026 17:28:36 +0000
Message-ID: <542998.patch.df816e514e6a@nixpkgs.nixlore.dev>
In-Reply-To: <542998@nixpkgs.nixlore.dev>
References: <542998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542998/commits/df816e514e6a7235f3b59f3ed7a1f49e457e7a96
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <ulysseszhan@gmail.com>
---
 pkgs/by-name/ph/phira-unwrapped/package.nix |  8 +++++---
 pkgs/by-name/ph/phira-unwrapped/update.sh   | 16 ++++++++++++++++
 pkgs/by-name/ph/phira/package.nix           |  7 +++++--
 3 files changed, 26 insertions(+), 5 deletions(-)
 create mode 100755 pkgs/by-name/ph/phira-unwrapped/update.sh

diff --git a/pkgs/by-name/ph/phira-unwrapped/package.nix b/pkgs/by-name/ph/phira-unwrapped/package.nix
index 1daece210526..d8abd2388a71 100644
--- a/pkgs/by-name/ph/phira-unwrapped/package.nix
+++ b/pkgs/by-name/ph/phira-unwrapped/package.nix
@@ -14,7 +14,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "phira-unwrapped";
-  version = "0.7.1";
+  version = "0.8.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "TeamFlos";
     repo = "phira";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bn1vRxL4O32Txna3RqafOzXISziDiL//S8NwiIK5c4M=";
+    hash = "sha256-/ziX3rkHs38BKNQU8Q9NJC51ArJbs/HBSKN7BIozCBY=";
   };
 
   nativeBuildInputs = [
@@ -54,7 +54,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./assets.patch
   ];
 
-  cargoHash = "sha256-a+bQ5d9n18jrsgnqygBlMKWlu7KPU5tbQQSXRXE5zWY=";
+  cargoHash = "sha256-R4JljAElhxT88Ar1cvBlv0qSquyrvia7Rbygr9NSxwY=";
 
   # The developer put assets necessary for this test in gitignore, so it cannot run.
   checkFlags = [ "--skip=test_parse_chart" ];
@@ -74,6 +74,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -Dm644 assets/icon.png $out/share/icons/hicolor/128x128/apps/phira.png
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Rhythm game with custom charts and multiplayer";
     homepage = "https://github.com/TeamFlos/phira";
diff --git a/pkgs/by-name/ph/phira-unwrapped/update.sh b/pkgs/by-name/ph/phira-unwrapped/update.sh
new file mode 100755
index 000000000000..a02de512be38
--- /dev/null
+++ b/pkgs/by-name/ph/phira-unwrapped/update.sh
@@ -0,0 +1,16 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -p nix-update nix gnused -i bash
+
+set -euo pipefail
+
+old_version="$(nix-instantiate --eval --raw -A phira-unwrapped.version)"
+nix-update phira-unwrapped
+version="$(nix-instantiate --eval --raw -A phira-unwrapped.version)"
+if [[ "$old_version" == "$version" ]]; then
+  exit 0
+fi
+
+file="$(nix-instantiate --eval --raw -A phira.meta.position | cut -d : -f 1)"
+hash="$(nix-prefetch-url --unpack "https://github.com/TeamFlos/phira/releases/download/v$version/Phira-windows-x86_64-v$version.zip")"
+hash="$(nix-hash --to-sri --type sha256 "$hash")"
+sed -i "s|hash = \".*\";|hash = \"$hash\";|" "$file"
diff --git a/pkgs/by-name/ph/phira/package.nix b/pkgs/by-name/ph/phira/package.nix
index 590eac607de1..ccbe8e8244fd 100644
--- a/pkgs/by-name/ph/phira/package.nix
+++ b/pkgs/by-name/ph/phira/package.nix
@@ -12,7 +12,7 @@
   # A derivation or a path that contains a dir `assets`.
   overrideAssets ? fetchzip {
     url = "https://github.com/TeamFlos/phira/releases/download/v${phira-unwrapped.version}/Phira-windows-x86_64-v${phira-unwrapped.version}.zip";
-    hash = "sha256-p0+o7q42caHqVWnHtgknYaCIJemG/9fNKF7pqTnRGE4=";
+    hash = "sha256-1/FBg1i8O83yusEAFlXiYWyabv04n1qkXwLgWaw8sTc=";
     stripRoot = false;
     meta.license = lib.licenses.unfree;
   },
@@ -54,6 +54,9 @@ symlinkJoin {
 
   passthru.assets = overrideAssets;
 
-  meta = phira-unwrapped.meta;
+  meta = phira-unwrapped.meta // {
+    # trick meta.position
+    description = phira-unwrapped.meta.description;
+  };
 
 }
