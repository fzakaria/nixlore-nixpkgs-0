From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tutanota-desktop: add update script
Date: Fri, 24 Jul 2026 19:58:03 +0000
Message-ID: <545357.patch.e2f817fd2154@nixpkgs.nixlore.dev>
In-Reply-To: <545357@nixpkgs.nixlore.dev>
References: <545357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545357/commits/e2f817fd21542a5a081cd73f0cf5c075dce1cb48
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace gitUpdater with a custom script that bumps the version and both the
Linux and macOS source hashes via update-source-version --system.

Assisted-by: Claude Code (Claude Opus 4.8)
---
 pkgs/by-name/tu/tutanota-desktop/package.nix |  7 +----
 pkgs/by-name/tu/tutanota-desktop/update.sh   | 31 ++++++++++++++++++++
 2 files changed, 32 insertions(+), 6 deletions(-)
 create mode 100755 pkgs/by-name/tu/tutanota-desktop/update.sh

diff --git a/pkgs/by-name/tu/tutanota-desktop/package.nix b/pkgs/by-name/tu/tutanota-desktop/package.nix
index 9f35047ad53c..3a3f9ba13e8d 100644
--- a/pkgs/by-name/tu/tutanota-desktop/package.nix
+++ b/pkgs/by-name/tu/tutanota-desktop/package.nix
@@ -5,7 +5,6 @@
   fetchurl,
   makeWrapper,
   undmg,
-  gitUpdater,
 }:
 
 let
@@ -22,11 +21,7 @@ let
     hash = "sha256-oVipeWX6kuy0JqlB92hjcVl3Szwve7Lz5gd/mC7ieVg=";
   };
 
-  passthru.updateScript = gitUpdater {
-    url = "https://github.com/tutao/tutanota";
-    rev-prefix = "tutanota-desktop-release-";
-    allowedVersions = ".+\\.[0-9]{6}\\..+";
-  };
+  passthru.updateScript = ./update.sh;
 
   meta = {
     description = "Tuta official desktop client";
diff --git a/pkgs/by-name/tu/tutanota-desktop/update.sh b/pkgs/by-name/tu/tutanota-desktop/update.sh
new file mode 100755
index 000000000000..b7ddd8c932e2
--- /dev/null
+++ b/pkgs/by-name/tu/tutanota-desktop/update.sh
@@ -0,0 +1,31 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash curl jq common-updater-scripts nixVersions.latest
+
+set -euo pipefail
+
+repo="tutao/tutanota"
+tagPrefix="tutanota-desktop-release-"
+
+latestTag=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sSf \
+  "https://api.github.com/repos/$repo/releases?per_page=100" \
+  | jq -r --arg p "$tagPrefix" \
+    '[.[] | select(.prerelease == false) | select(.tag_name | startswith($p))] | .[0].tag_name')
+version="${latestTag#"$tagPrefix"}"
+
+currentVersion=$(nix-instantiate --eval -E "with import ./. { }; tutanota-desktop.version" | tr -d '"')
+
+echo "tutanota-desktop: current=$currentVersion latest=$version"
+if [[ "$version" == "$currentVersion" ]]; then
+  echo "tutanota-desktop: already up to date"
+  exit 0
+fi
+
+base="https://github.com/$repo/releases/download/$tagPrefix$version"
+
+linuxHash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri \
+  "$(nix-prefetch-url "$base/tutanota-desktop-linux.AppImage")")
+update-source-version tutanota-desktop "$version" "$linuxHash" --system=x86_64-linux --ignore-same-version
+
+darwinHash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri \
+  "$(nix-prefetch-url "$base/tutanota-desktop-mac.dmg")")
+update-source-version tutanota-desktop "$version" "$darwinHash" --system=aarch64-darwin --ignore-same-version
