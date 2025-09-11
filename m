From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.anthropic.claude-code: 1.0.109 -> 1.0.112
Date: Thu, 11 Sep 2025 13:47:50 +0000
Message-ID: <442040.patch.780c3f0244f0@nixpkgs.nixlore.dev>
In-Reply-To: <442040@nixpkgs.nixlore.dev>
References: <442040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442040/commits/780c3f0244f0d7371a4bc147e625bb1cb5492489
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../anthropic.claude-code/default.nix         | 26 ++++++-------------
 1 file changed, 8 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
index 43cbdb3fddd8..341813a0eb2d 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -1,25 +1,15 @@
 {
   lib,
   vscode-utils,
-  claude-code,
 }:
-vscode-utils.buildVscodeExtension (finalAttrs: {
-  pname = "claude-code";
-  inherit (claude-code) version;
 
-  vscodeExtPublisher = "anthropic";
-  vscodeExtName = "claude-code";
-  vscodeExtUniqueId = "${finalAttrs.vscodeExtPublisher}.${finalAttrs.vscodeExtName}";
-
-  src = "${claude-code}/lib/node_modules/@anthropic-ai/claude-code/vendor/claude-code.vsix";
-
-  unpackPhase = ''
-    runHook preUnpack
-
-    unzip $src
-
-    runHook postUnpack
-  '';
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "claude-code";
+    publisher = "anthropic";
+    version = "1.0.112";
+    hash = "sha256-xQvw68PW+JjCxmILZBA/XB/+Qy1hTfBRxX3PI3zmUb8=";
+  };
 
   meta = {
     description = "Harness the power of Claude Code without leaving your IDE";
@@ -29,4 +19,4 @@ vscode-utils.buildVscodeExtension (finalAttrs: {
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     maintainers = with lib.maintainers; [ xiaoxiangmoe ];
   };
-})
+}
