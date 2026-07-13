From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-repo: 2.59 -> 2.65
Date: Mon, 13 Jul 2026 06:14:52 +0000
Message-ID: <541324.patch.e718bf5f8cc9@nixpkgs.nixlore.dev>
In-Reply-To: <541324@nixpkgs.nixlore.dev>
References: <541324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541324/commits/e718bf5f8cc938cda66b12130ffb5eb32975b43b
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following changes have been done:
* Update to v2.65
* Use upstream git repository (Previous GitHub mirror has been archived)
* Add custom update script
* Add myself as maintainer

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/gi/git-repo/package.nix | 19 ++++++++++---------
 pkgs/by-name/gi/git-repo/update.sh   |  7 +++++++
 2 files changed, 17 insertions(+), 9 deletions(-)
 create mode 100755 pkgs/by-name/gi/git-repo/update.sh

diff --git a/pkgs/by-name/gi/git-repo/package.nix b/pkgs/by-name/gi/git-repo/package.nix
index 1229c78825b1..d28573c0448c 100644
--- a/pkgs/by-name/gi/git-repo/package.nix
+++ b/pkgs/by-name/gi/git-repo/package.nix
@@ -1,9 +1,8 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromGitiles,
   makeWrapper,
-  nix-update-script,
   python3,
   git,
   gnupg,
@@ -13,13 +12,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "git-repo";
-  version = "2.59";
+  version = "2.65";
 
-  src = fetchFromGitHub {
-    owner = "aosp-mirror";
-    repo = "tools_repo";
+  src = fetchFromGitiles {
+    url = "https://android.googlesource.com/tools/repo";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-5ffk5B4ZA/Wy2bQNahFaXPFRSZdKz5t6TaGbN00mfxo=";
+    hash = "sha256-ToJj5WS74vwCAX53UB5zgy1K54y1gNK+1d4qQLmp1L8=";
   };
 
   # Fix 'NameError: name 'ssl' is not defined'
@@ -57,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = ./update.sh;
   };
 
   meta = {
@@ -70,7 +68,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://android.googlesource.com/tools/repo";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ otavio ];
+    maintainers = with lib.maintainers; [
+      otavio
+      ungeskriptet
+    ];
     platforms = lib.platforms.unix;
     mainProgram = "repo";
   };
diff --git a/pkgs/by-name/gi/git-repo/update.sh b/pkgs/by-name/gi/git-repo/update.sh
new file mode 100755
index 000000000000..3b1531b75b87
--- /dev/null
+++ b/pkgs/by-name/gi/git-repo/update.sh
@@ -0,0 +1,7 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts git
+set -euo pipefail
+latest_tag=$(list-git-tags --url="https://android.googlesource.com/tools/repo" | sort -V | tail -n1)
+latest_tag=${latest_tag##v}
+cd "$(git rev-parse --show-toplevel)"
+update-source-version git-repo "$latest_tag"
