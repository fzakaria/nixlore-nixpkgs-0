From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.saoudrizwan.claude-dev: clean up and adopt
Date: Wed, 11 Nov 2026 03:49:25 +0000
Message-ID: <586542.patch.a350a089e29b@nixpkgs.nixlore.dev>
In-Reply-To: <586542@nixpkgs.nixlore.dev>
References: <586542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586542/commits/a350a089e29b37c9284a3ea12bdf5e9cad24b11a
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor (Grok 4.7)
---
 .../saoudrizwan.claude-dev/default.nix         | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/saoudrizwan.claude-dev/default.nix b/pkgs/applications/editors/vscode/extensions/saoudrizwan.claude-dev/default.nix
index fd1275e5a496..77092cb8eb71 100644
--- a/pkgs/applications/editors/vscode/extensions/saoudrizwan.claude-dev/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/saoudrizwan.claude-dev/default.nix
@@ -3,7 +3,7 @@
   vscode-utils,
 }:
 
-vscode-utils.buildVscodeMarketplaceExtension {
+vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
   mktplcRef = {
     name = "claude-dev";
     publisher = "saoudrizwan";
@@ -12,10 +12,16 @@ vscode-utils.buildVscodeMarketplaceExtension {
   };
 
   meta = {
-    description = "Cline - autonomous coding agent VSCode extension, capable of creating/editing files, executing commands, using the browser, and more with your permission every step of the way";
-    downloadPage = "https://github.com/cline/cline";
-    homepage = "https://github.com/cline/cline";
+    description = "Autonomous coding agent for VS Code";
+    longDescription = ''
+      Creates and edits files, runs commands, and uses the browser, asking
+      permission at each step.
+    '';
+    homepage = "https://cline.bot";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=saoudrizwan.claude-dev";
+    changelog = "https://github.com/cline/cline/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    maintainers = with lib.maintainers; [ iamanaws ];
   };
-}
+})
