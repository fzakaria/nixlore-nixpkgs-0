From: "Ali Rizvi" <contact@frontear.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] vscode-extensions.bierner.lit-html: init at 1.11.1
Date: Sat, 21 Nov 2026 23:33:48 +0000
Message-ID: <591522.patch.ebf5fbdd68c8@nixpkgs.nixlore.dev>
In-Reply-To: <591522@nixpkgs.nixlore.dev>
References: <591522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591522/commits/ebf5fbdd68c86ec11f57160c3c49b98e76ac24f2
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/bierner.lit-html/default.nix   | 23 +++++++++++++++++++
 .../editors/vscode/extensions/default.nix     |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/bierner.lit-html/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/bierner.lit-html/default.nix b/pkgs/applications/editors/vscode/extensions/bierner.lit-html/default.nix
new file mode 100644
index 000000000000..08fa86fae68f
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/bierner.lit-html/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  vscode-utils,
+}:
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "lit-html";
+    publisher = "bierner";
+    version = "1.11.1";
+    hash = "sha256-bN786jjTKkcrF0UUOG/J1/k1wqM7JfUO1pQomWLu8+I=";
+  };
+
+  meta = {
+    changelog = "https://marketplace.visualstudio.com/items/bierner.lit-html/changelog";
+    description = "Syntax highlighting and IntelliSense for html inside of JavaScript and TypeScript tagged template strings for Visual Studio Code";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=bierner.lit-html";
+    homepage = "https://github.com/mjbvz/vscode-lit-html";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      frontear
+    ];
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 26b15bec05cd..314e3af9e21d 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -635,6 +635,8 @@ let
         };
       };
 
+      bierner.lit-html = callPackage ./bierner.lit-html { };
+
       bierner.markdown-checkbox = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "markdown-checkbox";
