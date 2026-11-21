From: "Ali Rizvi" <contact@frontear.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] vscode-extensions.colton.inline-html: init at 0.3.0
Date: Sat, 21 Nov 2026 23:33:50 +0000
Message-ID: <591522.patch.147d80c0f3a1@nixpkgs.nixlore.dev>
In-Reply-To: <591522@nixpkgs.nixlore.dev>
References: <591522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591522/commits/147d80c0f3a1c9647db4e90c761a693a13ef345f
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/colton.inline-html/default.nix | 23 +++++++++++++++++++
 .../editors/vscode/extensions/default.nix     |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/colton.inline-html/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/colton.inline-html/default.nix b/pkgs/applications/editors/vscode/extensions/colton.inline-html/default.nix
new file mode 100644
index 000000000000..809d5406956d
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/colton.inline-html/default.nix
@@ -0,0 +1,23 @@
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
+    description = "IntelliSense, Emmet and Syntax Highlighting for html/css inside ES6 Template Strings for Visual Studio Code";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=colton.inline-html";
+    homepage = "https://github.com/colton81/vscode-inline-html";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      frontear
+    ];
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 8b622c82356a..18f73e7fc8ea 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1080,6 +1080,8 @@ let
         };
       };
 
+      colton.inline-html = callPackage ./colton.inline-html { };
+
       congyiwu.vscode-jupytext = callPackage ./congyiwu.vscode-jupytext { };
 
       contextmapper.context-mapper-vscode-extension =
