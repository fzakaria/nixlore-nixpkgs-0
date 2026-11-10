From: "Ali Rizvi" <contact@frontear.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.devkir.elixir-syntax-vscode: init at 0.1.2
Date: Tue, 10 Nov 2026 02:10:13 +0000
Message-ID: <585869.patch.b78107610312@nixpkgs.nixlore.dev>
In-Reply-To: <585869@nixpkgs.nixlore.dev>
References: <585869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585869/commits/b78107610312c2e31ca6c0f86c9fad312352c2ad
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../devkir.elixir-syntax-vscode/default.nix   | 20 +++++++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/devkir.elixir-syntax-vscode/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index e7bd3952e057..7363aaeb7983 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1319,6 +1319,8 @@ let
 
       detachhead.basedpyright = callPackage ./detachhead.basedpyright { };
 
+      devkir.elixir-syntax-vscode = callPackage ./devkir.elixir-syntax-vscode { };
+
       dhall.dhall-lang = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "dhall-lang";
diff --git a/pkgs/applications/editors/vscode/extensions/devkir.elixir-syntax-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/devkir.elixir-syntax-vscode/default.nix
new file mode 100644
index 000000000000..21c9b7b6af72
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/devkir.elixir-syntax-vscode/default.nix
@@ -0,0 +1,20 @@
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
+    description = "Syntax highlighting support for the Elixir programming language.";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=devkir.elixir-syntax-vscode";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.frontear ];
+  };
+}
