From: "null" <no@mail>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.Slint.slint: init at 1.12.1
Date: Mon, 21 Jul 2025 15:23:29 +0000
Message-ID: <427177.patch.04299fb141d6@nixpkgs.nixlore.dev>
In-Reply-To: <427177@nixpkgs.nixlore.dev>
References: <427177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427177/commits/04299fb141d683e9599b4f49c7d6f54e01dbcbd5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/slint-ui/slint/releases/tag/v1.12.1
---
 .../editors/vscode/extensions/default.nix     |  2 +
 .../vscode/extensions/slint.slint/default.nix | 44 +++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/slint.slint/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index af8b2895dd41..e82899d95a80 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4529,6 +4529,8 @@ let
         };
       };
 
+      slint.slint = callPackage ./slint.slint { };
+
       smcpeak.default-keys-windows = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "default-keys-windows";
diff --git a/pkgs/applications/editors/vscode/extensions/slint.slint/default.nix b/pkgs/applications/editors/vscode/extensions/slint.slint/default.nix
new file mode 100644
index 000000000000..aebce3ca65f2
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/slint.slint/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  vscode-utils,
+
+  autoPatchelfHook,
+  libxkbcommon,
+  fontconfig,
+  freetype,
+  libinput,
+  libgbm,
+  libgcc,
+  stdenv,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "slint";
+    publisher = "Slint";
+    version = "1.12.1";
+    sha256 = "LqnJQIjiN/KVL40RD21mGUpC7TbVdLmG/u4pKRVlHzs=";
+  };
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+
+    stdenv.cc.cc.lib
+    libxkbcommon
+    fontconfig
+    freetype
+    libinput
+    libgbm
+    libgcc
+  ];
+  meta = {
+    changelog = "https://github.com/slint-ui/slint/blob/master/CHANGELOG.md";
+    description = "Visual Studio Code extension for the Slint language, featuring auto-completion, go-to definition, refactoring, syntax coloration, and a live preview and editing of Slint GUIs";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=Slint.slint";
+    homepage = "https://github.com/slint-ui/slint/tree/master/editors/vscode";
+    license = lib.licenses.gpl3Only;
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+    ];
+  };
+}
