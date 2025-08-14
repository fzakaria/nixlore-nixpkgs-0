From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nexusmods-app: wrap the update scripts
Date: Thu, 14 Aug 2025 12:47:37 +0000
Message-ID: <433654.patch.ba60a124f4ad@nixpkgs.nixlore.dev>
In-Reply-To: <433654@nixpkgs.nixlore.dev>
References: <433654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433654/commits/ba60a124f4adbf527b61a6171c6850b488f6ea0c
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nexusmods-app/package.nix |  3 +--
 pkgs/by-name/ne/nexusmods-app/update.sh   | 24 +++++++++++++++++++++++
 2 files changed, 25 insertions(+), 2 deletions(-)
 create mode 100755 pkgs/by-name/ne/nexusmods-app/update.sh

diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
index e251dfe9e0e1..fe535fac7774 100644
--- a/pkgs/by-name/ne/nexusmods-app/package.nix
+++ b/pkgs/by-name/ne/nexusmods-app/package.nix
@@ -9,7 +9,6 @@
   imagemagick,
   lib,
   xdg-utils,
-  nix-update-script,
   pname ? "nexusmods-app",
 }:
 let
@@ -192,7 +191,7 @@ buildDotnetModule (finalAttrs: {
     };
   };
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = ./update.sh;
 
   meta = {
     mainProgram = "NexusMods.App";
diff --git a/pkgs/by-name/ne/nexusmods-app/update.sh b/pkgs/by-name/ne/nexusmods-app/update.sh
new file mode 100755
index 000000000000..8f9e74304345
--- /dev/null
+++ b/pkgs/by-name/ne/nexusmods-app/update.sh
@@ -0,0 +1,24 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash -p bash nix-update
+
+set -eu -o pipefail
+
+# Set a default attrpath to allow running this update script directly
+export UPDATE_NIX_ATTR_PATH="${UPDATE_NIX_ATTR_PATH:-"nexusmods-app"}"
+
+self=$(realpath "$0")
+dir=$(dirname "$self")
+cd "$dir"/../../../../
+
+# Update vendored files
+"$dir"/vendored/update.sh
+
+# Update game_hashes_db
+UPDATE_NIX_ATTR_PATH="$UPDATE_NIX_ATTR_PATH.gameHashes" \
+  "$dir"/game-hashes/update.sh
+
+url=$(
+  nix-instantiate --eval --raw \
+    --attr "$UPDATE_NIX_ATTR_PATH.meta.homepage"
+)
+nix-update --url "$url"
