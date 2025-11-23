From: "Scott Devoid" <scott@d3void.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.google.colab: init at 0.1.1
Date: Sun, 23 Nov 2025 23:46:59 +0000
Message-ID: <464413.patch.468211f23cf6@nixpkgs.nixlore.dev>
In-Reply-To: <464413@nixpkgs.nixlore.dev>
References: <464413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464413/commits/468211f23cf6630971a346a1b7ee921d908e5e8d
X-GitHub-Login: devoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Google Colab's VS Code extension.
---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../extensions/google.colab/default.nix       | 21 +++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/google.colab/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index ed57aebd2d27..556db148fc31 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2009,6 +2009,8 @@ let
         };
       };
 
+      google.colab = callPackage ./google.colab { };
+
       Google.gemini-cli-vscode-ide-companion = callPackage ./Google.gemini-cli-vscode-ide-companion { };
 
       grapecity.gc-excelviewer = buildVscodeMarketplaceExtension {
diff --git a/pkgs/applications/editors/vscode/extensions/google.colab/default.nix b/pkgs/applications/editors/vscode/extensions/google.colab/default.nix
new file mode 100644
index 000000000000..270825ecc7bc
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/google.colab/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    publisher = "google";
+    name = "colab";
+    version = "0.1.1";
+    hash = "sha256-WzMZaS4Tr50VmOJY7jYdX4AK0hMnALp+LS+hyIurpx8=";
+  };
+
+  meta = {
+    description = "A VS Code extension providing access to Google Colab. Colab is a hosted Jupyter Notebook service that requires no setup to use and provides free access to computing resources, including GPUs and TPUs.";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=Google.colab";
+    homepage = "https://github.com/googlecolab/colab-vscode";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.devoid ];
+  };
+}
