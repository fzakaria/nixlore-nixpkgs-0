From: "Ali Rizvi" <contact@frontear.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.colton.inline-html: init at 0.3.0
Date: Tue, 10 Nov 2026 02:00:50 +0000
Message-ID: <585859.patch.3d4f446538c6@nixpkgs.nixlore.dev>
In-Reply-To: <585859@nixpkgs.nixlore.dev>
References: <585859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585859/commits/3d4f446538c6f63a5f5936c8d9647ddd3f5c9b98
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/colton.inline-html/default.nix | 21 +++++++++++++++++++
 .../editors/vscode/extensions/default.nix     |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/colton.inline-html/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/colton.inline-html/default.nix b/pkgs/applications/editors/vscode/extensions/colton.inline-html/default.nix
new file mode 100644
index 000000000000..6d436ea5e944
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/colton.inline-html/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  vscode-utils,
+}:
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "inline-html";
+    publisher = "colton";
+    version = "0.3.0";
+    hash = "sha256-78aMz5KPVpnY/OhJoTRFecODhVqw0WIE/S3qV3ObnG4=";
+  };
+
+  meta = {
+    changelog = "https://marketplace.visualstudio.com/items/colton.inline-html/changelog";
+    description = "IntelliSense, Emmet and Syntax Highlighting for html/css inside ES6 Template Strings.";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=colton.inline-html";
+    homepage = "https://github.com/colton81/vscode-inline-html";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.frontear ];
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index e7bd3952e057..00290d19e9e6 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1089,6 +1089,8 @@ let
         };
       };
 
+      colton.inline-html = callPackage ./colton.inline-html { };
+
       congyiwu.vscode-jupytext = callPackage ./congyiwu.vscode-jupytext { };
 
       contextmapper.context-mapper-vscode-extension =
