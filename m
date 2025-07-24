From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.jasew.anki: init at 1.3.5
Date: Thu, 24 Jul 2025 00:08:08 +0000
Message-ID: <427914.patch.e9c64da6c2a7@nixpkgs.nixlore.dev>
In-Reply-To: <427914@nixpkgs.nixlore.dev>
References: <427914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427914/commits/e9c64da6c2a7f497cfbb4e1be7256f8e73402b6c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../vscode/extensions/jasew.anki/default.nix  | 21 +++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/jasew.anki/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index eaf0cc7f1b59..d9dd455ca14a 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2515,6 +2515,8 @@ let
         };
       };
 
+      jasew.anki = callPackage ./jasew.anki { };
+
       jbockle.jbockle-format-files = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "jbockle-format-files";
diff --git a/pkgs/applications/editors/vscode/extensions/jasew.anki/default.nix b/pkgs/applications/editors/vscode/extensions/jasew.anki/default.nix
new file mode 100644
index 000000000000..ed1ed11256fd
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/jasew.anki/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    publisher = "jasew";
+    name = "anki";
+    version = "1.3.5";
+    hash = "sha256-QPuafIelmhdno/E2zr6NQChv0qjfjMFwx7v0Xat/gDc=";
+  };
+
+  meta = {
+    description = "Extension for interacting and sending cards to Anki";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=jasew.anki";
+    homepage = "https://github.com/jasonwilliams/anki";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ethancedwards8 ];
+  };
+}
