From: "Angus Houston" <mail@guhou.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.msjsdiag.vscode-react-native: init at 1.13.0
Date: Mon, 04 Aug 2025 12:49:11 +0000
Message-ID: <430914.patch.1bc8dda9f6ac@nixpkgs.nixlore.dev>
In-Reply-To: <430914@nixpkgs.nixlore.dev>
References: <430914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430914/commits/1bc8dda9f6ac8b4415a3a410920f6950c7530675
X-GitHub-Login: guhou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../msjsdiag.vscode-react-native/default.nix  | 21 +++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/msjsdiag.vscode-react-native/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 7d50caf4e7e9..6a793abf6f10 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3573,6 +3573,8 @@ let
         };
       };
 
+      msjsdiag.vscode-react-native = callPackage ./msjsdiag.vscode-react-native { };
+
       mskelton.one-dark-theme = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "one-dark-theme";
diff --git a/pkgs/applications/editors/vscode/extensions/msjsdiag.vscode-react-native/default.nix b/pkgs/applications/editors/vscode/extensions/msjsdiag.vscode-react-native/default.nix
new file mode 100644
index 000000000000..611eb5d6d5c9
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/msjsdiag.vscode-react-native/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    publisher = "msjsdiag";
+    name = "vscode-react-native";
+    version = "1.13.0";
+    hash = "sha256-zryzoO9sb1+Kszwup5EhnN/YDmAPz7TOQW9I/K28Fmg=";
+  };
+
+  meta = {
+    changelog = "https://github.com/microsoft/vscode-react-native/releases";
+    description = "Development environment for React Native projects for Visual Studio Code";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=msjsdiag.vscode-react-native";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.guhou ];
+  };
+}
