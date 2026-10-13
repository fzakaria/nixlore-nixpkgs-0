From: "Adam Thompson-Sharpe" <hi@adamts.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arduino-ide: add update script
Date: Tue, 13 Oct 2026 16:54:33 +0000
Message-ID: <573664.patch.87f9cf0553ae@nixpkgs.nixlore.dev>
In-Reply-To: <573664@nixpkgs.nixlore.dev>
References: <573664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573664/commits/87f9cf0553aec0cc3a96a22fc385530de5949f86
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the update script used for the `osu-lazer-bin` package.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/ar/arduino-ide/package.nix |  4 ++++
 pkgs/by-name/ar/arduino-ide/update.sh   | 30 +++++++++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100755 pkgs/by-name/ar/arduino-ide/update.sh

diff --git a/pkgs/by-name/ar/arduino-ide/package.nix b/pkgs/by-name/ar/arduino-ide/package.nix
index d152d764221b..ee28cbf09675 100644
--- a/pkgs/by-name/ar/arduino-ide/package.nix
+++ b/pkgs/by-name/ar/arduino-ide/package.nix
@@ -44,12 +44,15 @@ let
     ];
   };
 
+  passthru.updateScript = ./update.sh;
+
   linux = appimageTools.wrapType2 (finalAttrs: {
     inherit
       pname
       version
       src
       meta
+      passthru
       ;
 
     extraInstallCommands = ''
@@ -71,6 +74,7 @@ let
       pname
       version
       src
+      passthru
       ;
 
     meta = meta // {
diff --git a/pkgs/by-name/ar/arduino-ide/update.sh b/pkgs/by-name/ar/arduino-ide/update.sh
new file mode 100755
index 000000000000..01fba44a1b9d
--- /dev/null
+++ b/pkgs/by-name/ar/arduino-ide/update.sh
@@ -0,0 +1,30 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. --pure -i bash -p bash cacert curl jq nix common-updater-scripts
+set -euo pipefail
+
+nix() { command nix --extra-experimental-features nix-command "$@"; }
+
+new_version="$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/arduino/arduino-ide/releases/latest" | jq -r '.tag_name')"
+old_version="$(nix eval --raw -f . arduino-ide.version)"
+
+if [[ "$new_version" == "$old_version" ]]; then
+    echo "Already up to date."
+    exit 0
+fi
+
+echo "Updating arduino-ide from $old_version to $new_version..."
+
+for pair in \
+    'x86_64-linux:Linux_64bit.AppImage' \
+    'aarch64-darwin:macOS_arm64.zip'
+do
+    system="${pair%%:*}"
+    asset="arduino-ide_${new_version}_${pair#*:}"
+
+    echo "Prefetching $asset..."
+    hash="$(nix store prefetch-file --json --hash-type sha256 \
+        "https://github.com/arduino/arduino-ide/releases/download/$new_version/$asset" | jq -r '.hash')"
+
+    echo "$system ($asset): hash = $hash"
+    update-source-version arduino-ide "$new_version" "$hash" --system="$system" --ignore-same-version
+done
