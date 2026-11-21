From: "Ali Rizvi" <contact@frontear.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] vscode-extensions.devkir.elixir-syntax-vscode: init at 0.1.2
Date: Sat, 21 Nov 2026 23:33:51 +0000
Message-ID: <591522.patch.108fbbceeee9@nixpkgs.nixlore.dev>
In-Reply-To: <591522@nixpkgs.nixlore.dev>
References: <591522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591522/commits/108fbbceeee9b70f5eb766758e3d538d6ad41c3c
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../devkir.elixir-syntax-vscode/default.nix   | 23 +++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/devkir.elixir-syntax-vscode/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 18f73e7fc8ea..c108ce6f5cad 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1312,6 +1312,8 @@ let
 
       detachhead.basedpyright = callPackage ./detachhead.basedpyright { };
 
+      devkir.elixir-syntax-vscode = callPackage ./devkir.elixir-syntax-vscode { };
+
       dhall.dhall-lang = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "dhall-lang";
diff --git a/pkgs/applications/editors/vscode/extensions/devkir.elixir-syntax-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/devkir.elixir-syntax-vscode/default.nix
new file mode 100644
index 000000000000..b166d9c5c128
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/devkir.elixir-syntax-vscode/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  vscode-utils,
+}:
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "elixir-syntax-vscode";
+    publisher = "devkir";
+    version = "0.1.2";
+    hash = "sha256-VZuf0sfZVupF6KB5W52WowdHtiHMM9JVpsBWCPV97zw=";
+  };
+
+  meta = {
+    changelog = "https://marketplace.visualstudio.com/items/devkir.elixir-syntax-vscode/changelog";
+    description = "Syntax highlighting support for the Elixir programming language for Visual Studio Code";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=devkir.elixir-syntax-vscode";
+    homepage = "https://github.com/devkir/elixir-syntax-vscode";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      frontear
+    ];
+  };
+}
