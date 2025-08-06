From: "Kiyotoko" <karl.zschiebsch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.oracle.oracle-java: init at 24.0.0
Date: Wed, 06 Aug 2025 13:46:42 +0000
Message-ID: <431463.patch.7b05143104ba@nixpkgs.nixlore.dev>
In-Reply-To: <431463@nixpkgs.nixlore.dev>
References: <431463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431463/commits/7b05143104ba75480aedb79732715aaad67d63e4
X-GitHub-Login: Kiyotoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../extensions/oracle.oracle-java/default.nix | 26 +++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/oracle.oracle-java/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index bccdce35177f..7cf8645ccc1b 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3772,6 +3772,8 @@ let
 
       oops418.nix-env-picker = callPackage ./oops418.nix-env-picker { };
 
+      oracle.oracle-java = callPackage ./oracle.oracle-java { };
+
       ph-hawkins.arc-plus = callPackage ./ph-hawkins.arc-plus { };
 
       phind.phind = buildVscodeMarketplaceExtension {
diff --git a/pkgs/applications/editors/vscode/extensions/oracle.oracle-java/default.nix b/pkgs/applications/editors/vscode/extensions/oracle.oracle-java/default.nix
new file mode 100644
index 000000000000..9c0a0780c4c7
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/oracle.oracle-java/default.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  vscode-utils,
+  jdk24,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "oracle-java";
+    publisher = "oracle";
+    version = "24.0.0";
+    hash = "sha256-sw+FJbpdkHABKgnRsA5tS6FYEjBD0/iVRCHHzf49Xx4=";
+  };
+
+  buildInputs = [
+    jdk24
+  ];
+
+  meta = {
+    description = "Java Platform Extension for Visual Studio Code";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=oracle.oracle-java";
+    homepage = "https://github.com/oracle/javavscode/";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.kiyotoko ];
+  };
+}
