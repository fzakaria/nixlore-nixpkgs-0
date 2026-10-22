From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lark-cli: fix update script hash ordering
Date: Thu, 22 Oct 2026 10:58:31 +0000
Message-ID: <577280.patch.cfab7f98f3c2@nixpkgs.nixlore.dev>
In-Reply-To: <577280@nixpkgs.nixlore.dev>
References: <577280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577280/commits/cfab7f98f3c274ac309f9aafd1589d51c72541c8
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (gpt-6.1-sol)
---
 pkgs/by-name/la/lark-cli/package.nix | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/la/lark-cli/package.nix b/pkgs/by-name/la/lark-cli/package.nix
index 542ba35e969c..8c502b3f07ce 100644
--- a/pkgs/by-name/la/lark-cli/package.nix
+++ b/pkgs/by-name/la/lark-cli/package.nix
@@ -6,7 +6,9 @@
   python3,
   runCommand,
   testers,
-  nix-update-script,
+  writeShellApplication,
+  common-updater-scripts,
+  nix-update,
 }:
 
 buildGoModule (finalAttrs: {
@@ -80,12 +82,21 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     inherit (finalAttrs) metaData;
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--custom-dep"
-        "metaDataRelease"
+    updateScript = lib.getExe (writeShellApplication {
+      name = "update-lark-cli";
+      runtimeInputs = [
+        common-updater-scripts
+        nix-update
       ];
-    };
+      text = ''
+        nix-update --src-only lark-cli "$@"
+        # goModules runs postPatch, so update the registry archive before
+        # computing vendorHash. nix-update processes custom deps too late.
+        update-source-version lark-cli --source-key=metaDataRelease \
+          --ignore-same-version --ignore-same-hash
+        nix-update --version=skip lark-cli
+      '';
+    });
   };
 
   passthru.tests.version = testers.testVersion {
