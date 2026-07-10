From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vscode-extensions.rangav.vscode-thunder-client: init at 2.41.0
Date: Fri, 10 Jul 2026 17:26:13 +0000
Message-ID: <540448.patch.1ba3fa905ae1@nixpkgs.nixlore.dev>
In-Reply-To: <540448@nixpkgs.nixlore.dev>
References: <540448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540448/commits/1ba3fa905ae18753d9085208c7e2f9db7717bf52
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../rangav.vscode-thunder-client/default.nix  | 21 +++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 864d9a12268c..e94a5d1a09bf 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3876,6 +3876,8 @@ let
         };
       };
 
+      rangav.vscode-thunder-client = callPackage ./rangav.vscode-thunder-client { };
+
       rebornix.ruby = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "ruby";
diff --git a/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix b/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix
new file mode 100644
index 000000000000..53033e8dee08
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "vscode-thunder-client";
+    publisher = "rangav";
+    version = "2.41.0";
+    hash = "sha256-c5oEaRMeTEWT0dtd6bzWMumhTEchOsLDXp+D76orL+k=";
+  };
+
+  meta = {
+    description = "Lightweight Rest API Client for VS Code";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=rangav.vscode-thunder-client";
+    homepage = "https://github.com/thunderclient/thunder-client-support";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ AlexAntonik ];
+  };
+}
