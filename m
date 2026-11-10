From: "Ali Rizvi" <contact@frontear.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.bierner.lit-html: init at 1.11.1
Date: Tue, 10 Nov 2026 02:00:12 +0000
Message-ID: <585857.patch.85f123233e84@nixpkgs.nixlore.dev>
In-Reply-To: <585857@nixpkgs.nixlore.dev>
References: <585857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585857/commits/85f123233e84df121021fc512a4d6cbc420cc8f1
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/bierner.lit-html/default.nix   | 21 +++++++++++++++++++
 .../editors/vscode/extensions/default.nix     |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/bierner.lit-html/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/bierner.lit-html/default.nix b/pkgs/applications/editors/vscode/extensions/bierner.lit-html/default.nix
new file mode 100644
index 000000000000..81270731ff1c
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/bierner.lit-html/default.nix
@@ -0,0 +1,21 @@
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
+    description = "Syntax highlighting and IntelliSense for html inside of JavaScript and TypeScript tagged template strings";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=bierner.lit-html";
+    homepage = "https://github.com/mjbvz/vscode-lit-html";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.frontear ];
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index e7bd3952e057..45f38a0fd1df 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -722,6 +722,8 @@ let
         };
       };
 
+      bierner.lit-html = callPackage ./bierner.lit-html { };
+
       biomejs.biome = callPackage ./biomejs.biome { };
 
       bmalehorn.vscode-fish = buildVscodeMarketplaceExtension {
