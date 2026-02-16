From: =?utf-8?q?Ila=C3=AF_Deutel?= <root@ilai.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vscode-extensions.claui.packaging: init at 0.2.5
Date: Mon, 16 Feb 2026 04:12:37 +0000
Message-ID: <490932.patch.4a66d892ba55@nixpkgs.nixlore.dev>
In-Reply-To: <490932@nixpkgs.nixlore.dev>
References: <490932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490932/commits/4a66d892ba559a06dac5b728be3796d551d6740a
X-GitHub-Login: ilai-deutel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/claui.packaging/default.nix    | 21 +++++++++++++++++++
 .../editors/vscode/extensions/default.nix     |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/claui.packaging/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/claui.packaging/default.nix b/pkgs/applications/editors/vscode/extensions/claui.packaging/default.nix
new file mode 100644
index 000000000000..59e593f824a4
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/claui.packaging/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "packaging";
+    publisher = "claui";
+    version = "0.2.5";
+    hash = "sha256-WGs00Q1oa8Nz9dpKn3iZSjrhR0VKUwJWPGdm+wWtoxs=";
+  };
+  meta = {
+    changelog = "https://github.com/claui/vscode-packaging/releases";
+    description = "Visual Studio Code extension for PKGBUILDs in the Arch User Repository (AUR)";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=claui.packaging";
+    homepage = "https://github.com/claui/vscode-packaging";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ilai-deutel ];
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 7dedbb0b9259..cd13ad2fa55d 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -989,6 +989,8 @@ let
         };
       };
 
+      claui.packaging = callPackage ./claui.packaging { };
+
       cmschuetz12.wal = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "wal";
