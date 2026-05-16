From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.ms-python.vscode-python-envs: init at 1.33.2026051501
Date: Sat, 16 May 2026 15:14:41 +0000
Message-ID: <520969.patch.c8ebf9be0ea6@nixpkgs.nixlore.dev>
In-Reply-To: <520969@nixpkgs.nixlore.dev>
References: <520969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520969/commits/c8ebf9be0ea6cc8e57b80bcf81ffa03163e823fd
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../ms-python.vscode-python-envs/default.nix  | 23 +++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/ms-python.vscode-python-envs/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 41226b4113df..4b46bb924bff 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3239,6 +3239,8 @@ let
 
       ms-python.vscode-pylance = callPackage ./ms-python.vscode-pylance { };
 
+      ms-python.vscode-python-envs = callPackage ./ms-python.vscode-python-envs { };
+
       ms-toolsai.datawrangler = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "datawrangler";
diff --git a/pkgs/applications/editors/vscode/extensions/ms-python.vscode-python-envs/default.nix b/pkgs/applications/editors/vscode/extensions/ms-python.vscode-python-envs/default.nix
new file mode 100644
index 000000000000..a0b49680da49
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/ms-python.vscode-python-envs/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "vscode-python-envs";
+    publisher = "ms-python";
+    version = "1.33.2026051501";
+    hash = "sha256-V5anlwzLt0V08HsO6TCBIUPD3VPhyohg7YnSc/1++GE=";
+  };
+
+  meta = {
+    description = "Provides a unified python environment experience";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=ms-python.vscode-python-envs";
+    homepage = "https://github.com/microsoft/vscode-python-environments";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      Zocker1999NET
+    ];
+  };
+}
