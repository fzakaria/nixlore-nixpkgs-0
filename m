From: =?utf-8?q?Ila=C3=AF_Deutel?= <root@ilai.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vscode-extensions.jjk.jjk: init at 0.8.1
Date: Mon, 16 Feb 2026 04:12:36 +0000
Message-ID: <490932.patch.adb9e0461d70@nixpkgs.nixlore.dev>
In-Reply-To: <490932@nixpkgs.nixlore.dev>
References: <490932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490932/commits/adb9e0461d704c4b264d9e2cb7dfdc7d3302f3b7
X-GitHub-Login: ilai-deutel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../vscode/extensions/jjk.jjk/default.nix     | 21 +++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/jjk.jjk/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index c809930bc583..7dedbb0b9259 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2516,6 +2516,8 @@ let
         };
       };
 
+      jjk.jjk = callPackage ./jjk.jjk { };
+
       jkillian.custom-local-formatters = buildVscodeMarketplaceExtension {
         mktplcRef = {
           publisher = "jkillian";
diff --git a/pkgs/applications/editors/vscode/extensions/jjk.jjk/default.nix b/pkgs/applications/editors/vscode/extensions/jjk.jjk/default.nix
new file mode 100644
index 000000000000..dbd036dd9661
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/jjk.jjk/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "jjk";
+    publisher = "jjk";
+    version = "0.8.1";
+    hash = "sha256-2JUn6wkWgZKZzhitQy6v9R/rCNLrt7DBtt59707hp6c=";
+  };
+  meta = {
+    changelog = "https://github.com/keanemind/jjk/releases";
+    description = "Visual Studio Code extension for the Jujutsu (jj) version control system";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=jjk.jjk";
+    homepage = "https://github.com/keanemind/jjk";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ilai-deutel ];
+  };
+}
