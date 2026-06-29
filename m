From: "MatthieuGomes" <matthieu.gomes@ensea.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vscode-extensions.joelkoz.nodeuml: init 2.1.1
Date: Mon, 29 Jun 2026 14:48:46 +0000
Message-ID: <536690.patch.7f1a6772a86d@nixpkgs.nixlore.dev>
In-Reply-To: <536690@nixpkgs.nixlore.dev>
References: <536690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536690/commits/7f1a6772a86d85515cf5dcd0b9b9ccddaa7b9124
X-GitHub-Login: MatthieuGomes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../extensions/joelkoz.nodeuml/default.nix    | 20 +++++++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/joelkoz.nodeuml/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 2c09434df72f..1363bd6b5a78 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2577,6 +2577,8 @@ let
 
       jjk.jjk = callPackage ./jjk.jjk { };
 
+      joelkoz.nodeuml = callPackage ./joelkoz.nodeuml { };
+
       jkillian.custom-local-formatters = buildVscodeMarketplaceExtension {
         mktplcRef = {
           publisher = "jkillian";
diff --git a/pkgs/applications/editors/vscode/extensions/joelkoz.nodeuml/default.nix b/pkgs/applications/editors/vscode/extensions/joelkoz.nodeuml/default.nix
new file mode 100644
index 000000000000..4306aa607b67
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/joelkoz.nodeuml/default.nix
@@ -0,0 +1,20 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "nodeuml";
+    publisher = "joelkoz";
+    version = "2.1.1";
+    hash = "sha256-sYVqldGk+eSqm/6gMAdEvWcN6GGn4G8xjkOUxs9fw0c=";
+  };
+  meta = {
+    description = "Create UML class diagrams and generate code with NodeMDA.";
+    homepage = "https://github.com/joelkoz/NodeUML#readme";
+    changelog = "https://github.com/joelkoz/NodeUML/blob/master/CHANGELOG.md";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=joelkoz.nodeuml";
+    license = lib.licenses.mit;
+  };
+}
