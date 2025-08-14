From: "Jean Lucas" <jean@4ray.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.google.geminicodeassist: init at 2.48.0
Date: Thu, 14 Aug 2025 15:25:21 +0000
Message-ID: <433711.patch.728fb48f4859@nixpkgs.nixlore.dev>
In-Reply-To: <433711@nixpkgs.nixlore.dev>
References: <433711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433711/commits/728fb48f48594f67e3b8dcbc2a2e96d2ea2c98d3
X-GitHub-Login: flacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../Google.geminicodeassist/default.nix       | 21 +++++++++++++++++++
 .../editors/vscode/extensions/default.nix     |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/Google.geminicodeassist/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/Google.geminicodeassist/default.nix b/pkgs/applications/editors/vscode/extensions/Google.geminicodeassist/default.nix
new file mode 100644
index 000000000000..ad9a999ec7c1
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/Google.geminicodeassist/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "geminicodeassist";
+    publisher = "Google";
+    version = "2.48.0";
+    hash = "sha256-Pcq8NpfgokmyQmMO6fA0AU8/ytjdUFYBcIG2HsEBLaU=";
+  };
+  meta = {
+    changelog = "https://marketplace.visualstudio.com/items/Google.geminicodeassist/changelog";
+    description = "AI-assisted development powered by Gemini";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=Google.geminicodeassist";
+    homepage = "https://gemini.google.com";
+    license = lib.licenses.unfree;
+    maintainers = [ lib.maintainers.flacks ];
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 3900df43fb75..8f81fc1e858d 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2031,6 +2031,8 @@ let
 
       Google.gemini-cli-vscode-ide-companion = callPackage ./Google.gemini-cli-vscode-ide-companion { };
 
+      Google.geminicodeassist = callPackage ./Google.geminicodeassist { };
+
       grapecity.gc-excelviewer = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "gc-excelviewer";
