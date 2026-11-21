From: "Ali Rizvi" <contact@frontear.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] vscode-extensions.basdp.language-gas-x86: init at 0.0.2
Date: Sat, 21 Nov 2026 23:33:47 +0000
Message-ID: <591522.patch.976b57b906a9@nixpkgs.nixlore.dev>
In-Reply-To: <591522@nixpkgs.nixlore.dev>
References: <591522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591522/commits/976b57b906a9e275dc3c480e04e31fb1c1c1fd34
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../basdp.language-gas-x86/default.nix        | 22 +++++++++++++++++++
 .../editors/vscode/extensions/default.nix     |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/basdp.language-gas-x86/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/basdp.language-gas-x86/default.nix b/pkgs/applications/editors/vscode/extensions/basdp.language-gas-x86/default.nix
new file mode 100644
index 000000000000..8df3b392fd02
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/basdp.language-gas-x86/default.nix
@@ -0,0 +1,22 @@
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
+    description = "GNU Assembler x86/x86_64 language support for Visual Studio Code";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=basdp.language-gas-x86";
+    homepage = "https://github.com/basdp/vscode-language-gas-x86";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      frontear
+    ];
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 156dc524aee9..26b15bec05cd 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -513,6 +513,8 @@ let
         };
       };
 
+      basdp.language-gas-x86 = callPackage ./basdp.language-gas-x86 { };
+
       batisteo.vscode-django = buildVscodeMarketplaceExtension {
         mktplcRef = {
           publisher = "batisteo";
