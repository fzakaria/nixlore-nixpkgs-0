From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protonup-qt: 2.14.0 -> 2.15.0; add update script
Date: Wed, 22 Apr 2026 23:17:41 +0000
Message-ID: <512587.patch.e7cde6eeeb29@nixpkgs.nixlore.dev>
In-Reply-To: <512587@nixpkgs.nixlore.dev>
References: <512587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512587/commits/e7cde6eeeb29b4f5884dcd9ca531a28b4fae0309
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/pr/protonup-qt/package.nix | 16 +++++++++++-----
 pkgs/by-name/pr/protonup-qt/update.sh   |  6 ++++++
 2 files changed, 17 insertions(+), 5 deletions(-)
 create mode 100755 pkgs/by-name/pr/protonup-qt/update.sh

diff --git a/pkgs/by-name/pr/protonup-qt/package.nix b/pkgs/by-name/pr/protonup-qt/package.nix
index a2387798bb07..b2796bd5c3e7 100644
--- a/pkgs/by-name/pr/protonup-qt/package.nix
+++ b/pkgs/by-name/pr/protonup-qt/package.nix
@@ -7,14 +7,11 @@
 
 appimageTools.wrapAppImage rec {
   pname = "protonup-qt";
-  version = "2.14.0";
+  version = "2.15.0";
 
   src = appimageTools.extractType2 {
     inherit pname version;
-    src = fetchurl {
-      url = "https://github.com/DavidoTek/ProtonUp-Qt/releases/download/v${version}/ProtonUp-Qt-${version}-x86_64.AppImage";
-      hash = "sha256-OdogpqqNZiwKqj2ELfmAw/601iVHMsTqxl5CUjqRQBs=";
-    };
+    inherit (passthru) src;
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -32,6 +29,15 @@ appimageTools.wrapAppImage rec {
 
   extraPkgs = pkgs: with pkgs; [ zstd ];
 
+  passthru = {
+    src = fetchurl {
+      # for update script
+      url = "https://github.com/DavidoTek/ProtonUp-Qt/releases/download/v${version}/ProtonUp-Qt-${version}-x86_64.AppImage";
+      hash = "sha256-FzrgOlEmC+4fvd32Btl18+b6eRWaSeTxCLg7K8VZ0dI=";
+    };
+    updateScript = ./update.sh;
+  };
+
   meta = {
     homepage = "https://davidotek.github.io/protonup-qt/";
     description = "Install and manage Proton-GE and Luxtorpeda for Steam and Wine-GE for Lutris with this graphical user interface";
diff --git a/pkgs/by-name/pr/protonup-qt/update.sh b/pkgs/by-name/pr/protonup-qt/update.sh
new file mode 100755
index 000000000000..7e2ca88263a8
--- /dev/null
+++ b/pkgs/by-name/pr/protonup-qt/update.sh
@@ -0,0 +1,6 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl common-updater-scripts
+
+set -euo pipefail
+
+update-source-version protonup-qt $(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/DavidoTek/ProtonUp-Qt/releases/latest | jq -r ".tag_name" | tr -d v)
