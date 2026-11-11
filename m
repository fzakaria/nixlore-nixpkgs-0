From: "Antoine Pietri" <antoine.pietri1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.google.google-antigravity: init at 1.11.0
Date: Wed, 11 Nov 2026 15:34:49 +0000
Message-ID: <586775.patch.c67c97ee2468@nixpkgs.nixlore.dev>
In-Reply-To: <586775@nixpkgs.nixlore.dev>
References: <586775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586775/commits/c67c97ee2468a892da658984ca2b20f90126dfd1
X-GitHub-Login: seirl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity CLI (Gemini 3.8 Flash)
---
 .../editors/vscode/extensions/default.nix     |  2 +
 .../google.google-antigravity/default.nix     | 37 +++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/google.google-antigravity/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 79f0e0a06fdc..9c74094b6f59 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2097,6 +2097,8 @@ let
 
       Google.gemini-cli-vscode-ide-companion = callPackage ./Google.gemini-cli-vscode-ide-companion { };
 
+      google.google-antigravity = callPackage ./google.google-antigravity { };
+
       gplane.wasm-language-tools = callPackage ./gplane.wasm-language-tools { };
 
       grafana.grafana-alloy = buildVscodeMarketplaceExtension {
diff --git a/pkgs/applications/editors/vscode/extensions/google.google-antigravity/default.nix b/pkgs/applications/editors/vscode/extensions/google.google-antigravity/default.nix
new file mode 100644
index 000000000000..f4e838461bdc
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/google.google-antigravity/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  vscode-utils,
+  antigravity-cli,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "google-antigravity";
+    publisher = "google";
+    version = "1.11.0";
+    hash = "sha256-KKhUKxsPYvuZhgkFTZemm2fMm/rLbrl0US7G5Jbo9Lg=";
+  };
+
+  postPatch = ''
+    substituteInPlace extension.js \
+      --replace-fail \
+        'Va.CDE_PREINSTALLED_BINARY_PATH="/usr/bin/agy"' \
+        'Va.CDE_PREINSTALLED_BINARY_PATH="${lib.getExe antigravity-cli}"' \
+      --replace-fail \
+        'oa.CdeAuthService.getInstance().isCdeEnvironment()&&(0,la.existsSync)(a)?a:cc()' \
+        '(0,la.existsSync)(a)?a:cc()' \
+      --replace-fail \
+        'if(oa.CdeAuthService.getInstance().isCdeEnvironment()){let qc=q!=null?q:Va.CDE_PREINSTALLED_BINARY_PATH;' \
+        'if(true){let qc=q!=null?q:Va.CDE_PREINSTALLED_BINARY_PATH;'
+  '';
+
+  meta = {
+    changelog = "https://antigravity.google/docs/changelog?tab=extensions&ide=vscode";
+    description = "Visual Studio Code extension to bring Google's agent-first development platform to VS Code";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=Google.google-antigravity";
+    homepage = "https://antigravity.google";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ seirl ];
+    platforms = antigravity-cli.meta.platforms;
+  };
+}
