From: "MatthieuGomes" <matthieu.gomes@ensea.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vscode-extensions.danielatanasov.todo: init 0.2.0
Date: Mon, 29 Jun 2026 14:48:43 +0000
Message-ID: <536690.patch.1252054bd69d@nixpkgs.nixlore.dev>
In-Reply-To: <536690@nixpkgs.nixlore.dev>
References: <536690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536690/commits/1252054bd69dd2d4f7bac5719781bd136669d4ba
X-GitHub-Login: MatthieuGomes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../danielatanasov.todo/default.nix           | 19 +++++++++++++++++++
 .../editors/vscode/extensions/default.nix     |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/danielatanasov.todo/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/danielatanasov.todo/default.nix b/pkgs/applications/editors/vscode/extensions/danielatanasov.todo/default.nix
new file mode 100644
index 000000000000..37f05409dc9c
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/danielatanasov.todo/default.nix
@@ -0,0 +1,19 @@
+{
+  lib,
+  vscode-utils,
+}:
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "todo";
+    publisher = "danielatanasov";
+    version = "0.2.0";
+    hash = "sha256-5FNG4rNCD5OoTnnfE6ieHo26ArzonkqEK0Xaw4EJkg0=";
+  };
+  meta = {
+    description = "Hightlight TODOs in comments";
+    homepage = "https://github.com/Gismo359/todo-highlight#readme";
+    changelog = "https://github.com/Gismo359/todo-highlight/blob/master/CHANGELOG.md";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=DanielAtanasov.todo";
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 20759577f44a..4ec3a230386a 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1155,6 +1155,8 @@ let
         };
       };
 
+      danielatanasov.todo = callPackage ./danielatanasov.todo { };
+
       danielgavin.ols = buildVscodeMarketplaceExtension {
         mktplcRef = {
           publisher = "DanielGavin";
