From: "cassis163" <c.aangeenbrug@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vscode-extensions.sst-dev.opencode-beta: 0.1.1
Date: Sun, 15 Mar 2026 17:10:11 +0000
Message-ID: <500150.patch.32201d5bac2f@nixpkgs.nixlore.dev>
In-Reply-To: <500150@nixpkgs.nixlore.dev>
References: <500150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500150/commits/32201d5bac2ffea129285fca4f8f4bb1f4e164a4
X-GitHub-Login: cassis163
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  4 ++++
 .../sst-dev.opencode-beta/default.nix         | 21 +++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/sst-dev.opencode-beta/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index ee5195fe46d2..0abfc9fa507a 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4334,6 +4334,10 @@ let
 
       sourcery.sourcery = callPackage ./sourcery.sourcery { };
 
+      sst-dev.opencode = callPackage ./sst-dev.opencode { };
+
+      sst-dev.opencode-beta = callPackage ./sst-dev.opencode-beta { };
+
       spywhere.guides = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "guides";
diff --git a/pkgs/applications/editors/vscode/extensions/sst-dev.opencode-beta/default.nix b/pkgs/applications/editors/vscode/extensions/sst-dev.opencode-beta/default.nix
new file mode 100644
index 000000000000..f8cd972b29a0
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/sst-dev.opencode-beta/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "opencode-v2";
+    publisher = "sst-dev";
+    version = "0.1.1";
+    hash = "sha256-11a8JaishNyy6XkTeh6s36efdt1tSNYclOdkglx8x30=";
+  };
+  meta = {
+    changelog = "https://opencode.ai/changelog/";
+    description = "A Visual Studio Code extension that integrates opencode directly into your development workflow with an enhanced chat interface.";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=sst-dev.opencode-v2";
+    homepage = "https://github.com/anomalyco/opencode";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [cassis163];
+  };
+}
