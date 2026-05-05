From: "Adam Ciuris" <adamciuris@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode-extensions.google.geminicodeassist: init at 2.79.0
Date: Tue, 05 May 2026 05:04:15 +0000
Message-ID: <516738.patch.c0e124f6df7d@nixpkgs.nixlore.dev>
In-Reply-To: <516738@nixpkgs.nixlore.dev>
References: <516738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516738/commits/c0e124f6df7d8ec1a114dda6a4a27d1c8db7c468
X-GitHub-Login: AdamCiuris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../Google.geminicodeassist/default.nix       | 21 +++++++++++++++++++
 .../editors/vscode/extensions/default.nix     |  4 +++-
 2 files changed, 24 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/editors/vscode/extensions/Google.geminicodeassist/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/Google.geminicodeassist/default.nix b/pkgs/applications/editors/vscode/extensions/Google.geminicodeassist/default.nix
new file mode 100644
index 000000000000..c66ac004ab3e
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
+    publisher = "Google";
+    name = "geminicodeassist";
+    version = "2.79.0";
+    hash = "sha256-/8QmCFtD7f/RNkNuZexvoevpLa9FqrZfxqmPo2Ss4zk=";
+  };
+
+  meta = {
+    description = "Gemini Code Assist: AI-first coding in your natural language in vscode!";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=Google.geminicodeassist";
+    homepage = "https://codeassist.google/";
+    license = lib.licenses.unfree; # https://developers.google.com/gemini-code-assist/resources/plugin-license?hl=en
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index ae4c144d6584..2c261c478d4c 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2045,7 +2045,9 @@ let
       google.colab = callPackage ./google.colab { };
 
       Google.gemini-cli-vscode-ide-companion = callPackage ./Google.gemini-cli-vscode-ide-companion { };
-
+      
+      Google.geminicodeassist = callPackage ./Google.geminicodeassist { };
+      
       gplane.wasm-language-tools = callPackage ./gplane.wasm-language-tools { };
 
       grapecity.gc-excelviewer = buildVscodeMarketplaceExtension {
