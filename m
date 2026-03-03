From: "Giannin" <contact@giannin.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.elijah-potter.harper: make build architecture specific
Date: Tue, 03 Mar 2026 19:37:51 +0000
Message-ID: <496311.patch.beceeaeb0a44@nixpkgs.nixlore.dev>
In-Reply-To: <496311@nixpkgs.nixlore.dev>
References: <496311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496311/commits/beceeaeb0a44a6cd78cebb558937bbee86bd21f6
X-GitHub-Login: MasterEvarior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This addresses #477368
---
 .../elijah-potter.harper/default.nix          | 41 ++++++++++++++++---
 1 file changed, 35 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix b/pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix
index 230daa39e134..8483eed44c10 100644
--- a/pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix
@@ -1,4 +1,5 @@
 {
+  stdenvNoCC,
   lib,
   vscode-utils,
   vscode-extension-update-script,
@@ -9,12 +10,34 @@
 }:
 
 vscode-utils.buildVscodeMarketplaceExtension {
-  mktplcRef = {
-    name = "harper";
-    publisher = "elijah-potter";
-    version = harper.version;
-    hash = "sha256-nK97C9ZYSI6dh4w1ntDP0mbmv6ez3pyAfv/4D30I2sA=";
-  };
+  mktplcRef =
+    let
+      sources = {
+        "x86_64-linux" = {
+          arch = "linux-x64";
+          hash = "sha256-t5zyEIiELmto/yQBniF9JYn0VJIMdznryiWclyOwJxA=";
+        };
+        "x86_64-darwin" = {
+          arch = "darwin-x64";
+          hash = "sha256-FcYzKA+DTTpfVomiTPPpLB5pFFYlvvMGChx6QtHzYOU=";
+        };
+        "aarch64-linux" = {
+          arch = "linux-arm64";
+          hash = "sha256-fvwf4FbLUZVm3Xvcf0ILmRYmCZJcIkQIgzT3VMtjkLY=";
+        };
+        "aarch64-darwin" = {
+          arch = "darwin-arm64";
+          hash = "sha256-aTAYGRZ816JYZHm+5MDxuTbrRgBSC0BkTUdREgBX+p0=";
+        };
+      };
+    in
+    {
+      name = "harper";
+      publisher = "elijah-potter";
+      version = harper.version;
+    }
+    // sources.${stdenvNoCC.hostPlatform.system}
+      or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
 
   nativeBuildInputs = [
     jq
@@ -36,5 +59,11 @@ vscode-utils.buildVscodeMarketplaceExtension {
     homepage = "https://github.com/automattic/harper";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ MasterEvarior ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
   };
 }
