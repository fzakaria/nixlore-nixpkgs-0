From: "Kiyotoko" <karl.zschiebsch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.oracle.oracle-java: init at 24.1.2
Date: Tue, 14 Oct 2025 20:48:47 +0000
Message-ID: <452061.patch.9d2ea77076be@nixpkgs.nixlore.dev>
In-Reply-To: <452061@nixpkgs.nixlore.dev>
References: <452061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452061/commits/9d2ea77076beea788ca8de42a78fd51953cd6e1c
X-GitHub-Login: Kiyotoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../extensions/oracle.oracle-java/default.nix | 22 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/oracle.oracle-java/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 828eff8aef60..1c3c62270a7b 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3676,6 +3676,8 @@ let
 
       oops418.nix-env-picker = callPackage ./oops418.nix-env-picker { };
 
+      oracle.oracle-java = callPackage ./oracle.oracle-java { };
+
       ph-hawkins.arc-plus = callPackage ./ph-hawkins.arc-plus { };
 
       phind.phind = buildVscodeMarketplaceExtension {
diff --git a/pkgs/applications/editors/vscode/extensions/oracle.oracle-java/default.nix b/pkgs/applications/editors/vscode/extensions/oracle.oracle-java/default.nix
new file mode 100644
index 000000000000..5fc3cec8a9c9
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/oracle.oracle-java/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension rec {
+  mktplcRef = {
+    name = "oracle-java";
+    publisher = "oracle";
+    version = "24.1.2";
+    hash = "sha256-sw+FJbpdkHABKgnRsA5tS6FYEjBD0/iVRCHHzf49Xx4=";
+  };
+
+  meta = {
+    changelog = "https://github.com/oracle/javavscode/releases/tag/v${mktplcRef.version}";
+    description = "Java Platform Extension for Visual Studio Code";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=oracle.oracle-java";
+    homepage = "https://github.com/oracle/javavscode/";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.kiyotoko ];
+  };
+}
