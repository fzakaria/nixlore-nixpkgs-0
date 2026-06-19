From: "MatthieuGomes" <matthieu.gomes@ensea.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vscode-extensions.danielatanasov.todo: init 0.2.0
Date: Fri, 19 Jun 2026 15:03:48 +0000
Message-ID: <533319.patch.e55d0787f795@nixpkgs.nixlore.dev>
In-Reply-To: <533319@nixpkgs.nixlore.dev>
References: <533319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533319/commits/e55d0787f795f0652b09d152c2f14719b86456ad
X-GitHub-Login: MatthieuGomes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../danielatanasov.todo/default.nix           | 19 +++++++++++++++++++
 .../editors/vscode/extensions/default.nix     | 16 ++++++++++++++++
 2 files changed, 35 insertions(+)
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
index 20759577f44a..bcde8e6f244d 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1155,6 +1155,22 @@ let
         };
       };
 
+      danielatanasov.todo = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "todo";
+          publisher = "danielatanasov";
+          version = "0.2.0";
+          hash = "sha256-5FNG4rNCD5OoTnnfE6ieHo26ArzonkqEK0Xaw4EJkg0=";
+        };
+        meta = {
+          description = "Hightlight TODOs in comments";
+          homepage = "https://github.com/Gismo359/todo-highlight#readme";
+          changelog = "https://github.com/Gismo359/todo-highlight/blob/master/CHANGELOG.md";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=DanielAtanasov.todo";
+          license = lib.licenses.mit;
+        };
+      };
+
       danielgavin.ols = buildVscodeMarketplaceExtension {
         mktplcRef = {
           publisher = "DanielGavin";
