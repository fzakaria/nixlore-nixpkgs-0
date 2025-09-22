From: "Ivy Fan-Chiang" <dev@ivyfanchiang.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.reditorsupport.r-syntax: init at 0.1.3
Date: Mon, 22 Sep 2025 15:14:45 +0000
Message-ID: <445246.patch.6c74b6e48c66@nixpkgs.nixlore.dev>
In-Reply-To: <445246@nixpkgs.nixlore.dev>
References: <445246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445246/commits/6c74b6e48c66e37ff6dbc890fce0ac512d5451f5
X-GitHub-Login: hexadecimalDinosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../reditorsupport.r-syntax/default.nix       | 21 +++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/reditorsupport.r-syntax/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 3a5014d9a677..a81d3a102d4d 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3971,6 +3971,8 @@ let
 
       reditorsupport.r = callPackage ./reditorsupport.r { };
 
+      reditorsupport.r-syntax = callPackage ./reditorsupport.r-syntax { };
+
       release-candidate.vscode-scheme-repl = callPackage ./release-candidate.vscode-scheme-repl { };
 
       reloadedextensions.reloaded-cpp = buildVscodeMarketplaceExtension {
diff --git a/pkgs/applications/editors/vscode/extensions/reditorsupport.r-syntax/default.nix b/pkgs/applications/editors/vscode/extensions/reditorsupport.r-syntax/default.nix
new file mode 100644
index 000000000000..bd024aed190a
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/reditorsupport.r-syntax/default.nix
@@ -0,0 +1,21 @@
+{ lib, vscode-utils }:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "r-syntax";
+    publisher = "REditorSupport";
+    version = "0.1.3";
+    hash = "sha256-grkfkmyERVUkB8kSH+NPd2Mv4WF/h/obw8ebmxPx5zU=";
+  };
+  meta = {
+    changelog = "https://marketplace.visualstudio.com/items/REditorSupport.r-syntax/changelog";
+    description = "R Synxtax Highlight for Visual Studio Code";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=REditorSupport.r-syntax";
+    homepage = "https://github.com/REditorSupport/vscode-R-syntax";
+    license = lib.licenses.mit;
+    maintainers = [
+      lib.maintainers.ivyfanchiang
+      lib.maintainers.pandapip1
+    ];
+  };
+}
