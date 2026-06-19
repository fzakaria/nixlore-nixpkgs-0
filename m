From: "MatthieuGomes" <matthieu.gomes@ensea.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vscode-extensions.joelkoz.nodeuml: init 2.1.1
Date: Fri, 19 Jun 2026 15:03:51 +0000
Message-ID: <533319.patch.85634b3a9c7e@nixpkgs.nixlore.dev>
In-Reply-To: <533319@nixpkgs.nixlore.dev>
References: <533319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533319/commits/85634b3a9c7e4d3555a118c9f55736bf325d2ba3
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
index 333f1d6e8700..0e57136be805 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2591,6 +2591,8 @@ let
 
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
