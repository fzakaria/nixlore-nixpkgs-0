From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.motivesoft.vscode-man-page-syntax: init at 1.1.4
Date: Mon, 29 Dec 2025 19:39:44 +0000
Message-ID: <475136.patch.80342a2cab65@nixpkgs.nixlore.dev>
In-Reply-To: <475136@nixpkgs.nixlore.dev>
References: <475136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475136/commits/80342a2cab65437785f37af59a9947ae39e42b35
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Angel J <78835633+iamanaws@users.noreply.github.com>
---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../default.nix                               | 19 +++++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/motivesoft.vscode-man-page-syntax/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 6f9d8d28ecf3..82f99170b520 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3083,6 +3083,8 @@ let
 
       mongodb.mongodb-vscode = callPackage ./mongodb.mongodb-vscode { };
 
+      motivesoft.vscode-man-page-syntax = callPackage ./motivesoft.vscode-man-page-syntax { };
+
       moshfeu.compare-folders = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "compare-folders";
diff --git a/pkgs/applications/editors/vscode/extensions/motivesoft.vscode-man-page-syntax/default.nix b/pkgs/applications/editors/vscode/extensions/motivesoft.vscode-man-page-syntax/default.nix
new file mode 100644
index 000000000000..afe8cbef3afe
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/motivesoft.vscode-man-page-syntax/default.nix
@@ -0,0 +1,19 @@
+{ lib, vscode-utils }:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "vscode-man-page-syntax";
+    publisher = "motivesoft";
+    version = "1.1.4";
+    hash = "sha256-Hf6UUXShxhFpOG4aaKqHKoyJ0yqFthzNSVW/JZph43c=";
+  };
+
+  meta = {
+    changelog = "https://github.com/Motivesoft/vscode-man-page-syntax/blob/main/CHANGELOG.md";
+    description = "Syntax highlighting support for manpage authoring";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=motivesoft.vscode-man-page-syntax";
+    homepage = "https://github.com/Motivesoft/vscode-man-page-syntax";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.iamanaws ];
+  };
+}
