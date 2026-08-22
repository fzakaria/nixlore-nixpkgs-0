From: =?utf-8?q?Markus_J=C3=B6rg?= <markus-joerg@hotmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.quarto.quarto: init at 1.135.0
Date: Sat, 22 Aug 2026 07:33:02 +0000
Message-ID: <555312.patch.624f95ef1b7d@nixpkgs.nixlore.dev>
In-Reply-To: <555312@nixpkgs.nixlore.dev>
References: <555312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555312/commits/624f95ef1b7d9196efdad615c1f77128688da57b
X-GitHub-Login: maj0e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://marketplace.visualstudio.com/items/quarto.quarto/changelog
---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../extensions/quarto.quarto/default.nix      | 21 +++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/quarto.quarto/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 3a309a7d7819..dc5c84ceeaf7 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3890,6 +3890,8 @@ let
         };
       };
 
+      quarto.quarto = callPackage ./quarto.quarto { };
+
       quicktype.quicktype = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "quicktype";
diff --git a/pkgs/applications/editors/vscode/extensions/quarto.quarto/default.nix b/pkgs/applications/editors/vscode/extensions/quarto.quarto/default.nix
new file mode 100644
index 000000000000..a311b0c45648
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/quarto.quarto/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "quarto";
+    publisher = "quarto";
+    version = "1.135.0";
+    hash = "sha256-KxdiW/WFQN7nCZhhB7wntChcv+VV3E8d5FfArCt+0KQ=";
+  };
+  meta = {
+    changelog = "https://marketplace.visualstudio.com/items/quarto.quarto/changelog";
+    description = "Visual Studio Code extension for the Quarto scientific and technical publishing system";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=quarto.quarto";
+    homepage = "https://github.com/quarto-dev/quarto/tree/main/apps/vscode";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ maj0e ];
+  };
+}
