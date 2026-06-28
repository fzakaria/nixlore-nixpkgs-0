From: "damidoug" <contact@damidoug.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed-editor: add nix-shell update script using nix-update
Date: Sun, 28 Jun 2026 13:52:00 +0000
Message-ID: <536312.patch.64536b58a83d@nixpkgs.nixlore.dev>
In-Reply-To: <536312@nixpkgs.nixlore.dev>
References: <536312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536312/commits/64536b58a83dfd5067feec698354b51755fa5e9b
X-GitHub-Login: damidoug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zed-editor/package.nix | 13 +------------
 pkgs/by-name/ze/zed-editor/update.sh   |  8 ++++++++
 2 files changed, 9 insertions(+), 12 deletions(-)
 create mode 100755 pkgs/by-name/ze/zed-editor/update.sh

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 2eb7ee0ea3b2..c6ec884b5b12 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -19,7 +19,6 @@
   stdenv,
   vulkan-loader,
   envsubst,
-  nix-update-script,
   cargo-about,
   versionCheckHook,
   buildFHSEnv,
@@ -292,17 +291,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
 
   passthru = {
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--version-regex"
-        "^v(?!.*(?:-pre|0\\.999999\\.0|0\\.9999-temporary)$)(.+)$"
-
-        # use github releases instead of git tags
-        # zed sometimes moves git tags, making them unreliable
-        # see: https://github.com/NixOS/nixpkgs/pull/439893#issuecomment-3250497178
-        "--use-github-releases"
-      ];
-    };
+    updateScript = ./update.sh;
     fhs = fhs { zed-editor = finalAttrs.finalPackage; };
     fhsWithPackages =
       f:
diff --git a/pkgs/by-name/ze/zed-editor/update.sh b/pkgs/by-name/ze/zed-editor/update.sh
new file mode 100755
index 000000000000..b38bbc34d305
--- /dev/null
+++ b/pkgs/by-name/ze/zed-editor/update.sh
@@ -0,0 +1,8 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash nix-update
+
+set -euo pipefail
+
+exec nix-update zed-editor \
+  --version-regex '^v(?!.*(?:-pre|0\.999999\.0|0\.9999-temporary)$)(.+)$' \
+  --use-github-releases
