From: "Ali Rizvi" <contact@frontear.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.basdq.language-gas-x86: init at 0.0.2
Date: Tue, 10 Nov 2026 01:59:53 +0000
Message-ID: <585856.patch.c320e147a6c6@nixpkgs.nixlore.dev>
In-Reply-To: <585856@nixpkgs.nixlore.dev>
References: <585856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585856/commits/c320e147a6c6b70a4d202a2343ae64a32daa0a3b
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../basdp.language-gas-x86/default.nix        | 20 +++++++++++++++++++
 .../editors/vscode/extensions/default.nix     |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/basdp.language-gas-x86/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/basdp.language-gas-x86/default.nix b/pkgs/applications/editors/vscode/extensions/basdp.language-gas-x86/default.nix
new file mode 100644
index 000000000000..735ebe744893
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/basdp.language-gas-x86/default.nix
@@ -0,0 +1,20 @@
+{
+  lib,
+  vscode-utils,
+}:
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "language-gas-x86";
+    publisher = "basdp";
+    version = "0.0.2";
+    hash = "sha256-PbXhOsoR0/5wXuFrzwCcauM1uGgfQoSRTj0gPVVZ4Kg=";
+  };
+
+  meta = {
+    description = "GNU Assembler x86/x86_64 language support";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=basdp.language-gas-x86";
+    homepage = "https://github.com/basdp/vscode-language-gas-x86";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.frontear ];
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index e7bd3952e057..dec5cfb0b021 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -528,6 +528,8 @@ let
         };
       };
 
+      basdp.language-gas-x86 = callPackage ./basdp.language-gas-x86 { };
+
       batisteo.vscode-django = buildVscodeMarketplaceExtension {
         mktplcRef = {
           publisher = "batisteo";
