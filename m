From: "Jean Lucas" <jean@4ray.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.anthropic.claude-code: init at 1.0.79
Date: Thu, 14 Aug 2025 14:45:50 +0000
Message-ID: <433699.patch.a1bc53007187@nixpkgs.nixlore.dev>
In-Reply-To: <433699@nixpkgs.nixlore.dev>
References: <433699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433699/commits/a1bc53007187aaf9c0b360b6db4622312cde2dcd
X-GitHub-Login: flacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../anthropic.claude-code/default.nix         | 21 +++++++++++++++++++
 .../editors/vscode/extensions/default.nix     |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
new file mode 100644
index 000000000000..4bea15a33f12
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "claude-code";
+    publisher = "anthropic";
+    version = "1.0.79";
+    hash = "sha256-/hAIBbQCuvV9PkKZxDLZ8UxHQ9zJLhl09sg6VHXBdwI=";
+  };
+  meta = {
+    changelog = "https://marketplace.visualstudio.com/items/anthropic.claude-code";
+    description = "Claude Code for VS Code: Harness the power of Claude Code without leaving your IDE";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=anthropic.claude-code";
+    homepage = "https://claude.ai/code";
+    license = lib.licenses.unfree;
+    maintainers = [ lib.maintainers.flacks ];
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 185f48bfdd96..a9b7521364cf 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -297,6 +297,8 @@ let
         };
       };
 
+      anthropic.claude-code = callPackage ./anthropic.claude-code { };
+
       antyos.openscad = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "openscad";
