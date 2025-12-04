From: "masrlinu" <5259918+masrlinu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apx: add update script
Date: Thu, 04 Dec 2025 15:22:55 +0000
Message-ID: <467851.patch.8fe6ac148007@nixpkgs.nixlore.dev>
In-Reply-To: <467851@nixpkgs.nixlore.dev>
References: <467851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467851/commits/8fe6ac14800746196ed150a03ec17aa8e64a955f
X-GitHub-Login: masrlinu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apx/package.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/by-name/ap/apx/package.nix b/pkgs/by-name/ap/apx/package.nix
index 862a62ca14eb..1c0d2a083888 100644
--- a/pkgs/by-name/ap/apx/package.nix
+++ b/pkgs/by-name/ap/apx/package.nix
@@ -6,6 +6,10 @@
   distrobox,
   podman,
   writableTmpDirAsHomeHook,
+  curl,
+  jq,
+  common-updater-scripts,
+  writeShellScript,
 }:
 
 buildGoModule rec {
@@ -76,6 +80,26 @@ buildGoModule rec {
       --zsh <($out/bin/apx completion zsh)
   '';
 
+  passthru.updateScript = writeShellScript "update-apx" ''
+    set -euo pipefail
+        PATH=${
+          lib.makeBinPath [
+            curl
+            jq
+            common-updater-scripts
+          ]
+        }:$PATH
+
+    echo "Fetching latest version for vanilla-apx-configs..."
+    LATEST_CONFIG=$(curl -s https://api.github.com/repos/Vanilla-OS/vanilla-apx-configs/releases/latest | jq -r .tag_name | sed 's/^v//')
+
+    echo "Updating versionConfig to $LATEST_CONFIG..."
+    update-source-version apx "$LATEST_CONFIG" --version-key=versionConfig --source-key=configsSrc
+
+    echo "Updating main apx package..."
+    nix-update apx
+  '';
+
   meta = {
     description = "Vanilla OS package manager";
     longDescription = ''
