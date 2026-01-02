From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasm-language-tools: VS Code ext in update script
Date: Fri, 02 Jan 2026 21:19:19 +0000
Message-ID: <476372.patch.ad337cf73b3e@nixpkgs.nixlore.dev>
In-Reply-To: <476372@nixpkgs.nixlore.dev>
References: <476372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476372/commits/ad337cf73b3e3e7955f085b9f2af024aa8effa29
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gplane.wasm-language-tools/default.nix          |  6 ++++++
 pkgs/by-name/wa/wasm-language-tools/package.nix     | 13 ++++++++++++-
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/gplane.wasm-language-tools/default.nix b/pkgs/applications/editors/vscode/extensions/gplane.wasm-language-tools/default.nix
index 5fe3da3cabb0..19546d9bd0ca 100644
--- a/pkgs/applications/editors/vscode/extensions/gplane.wasm-language-tools/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/gplane.wasm-language-tools/default.nix
@@ -4,6 +4,12 @@
   wasm-language-tools,
 }:
 
+# The update script for the wasm-language-tools package itself updates this
+# package too, so we disable nixpkgs-update for this package to avoid sometimes
+# accidentally updating just this package by itself.
+
+# nixpkgs-update: no auto update
+
 vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     publisher = "gplane";
diff --git a/pkgs/by-name/wa/wasm-language-tools/package.nix b/pkgs/by-name/wa/wasm-language-tools/package.nix
index 362d3f2efad0..028de3651040 100644
--- a/pkgs/by-name/wa/wasm-language-tools/package.nix
+++ b/pkgs/by-name/wa/wasm-language-tools/package.nix
@@ -3,7 +3,9 @@
   rustPlatform,
   fetchFromGitHub,
   versionCheckHook,
+  _experimental-update-script-combinators,
   nix-update-script,
+  vscode-extension-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -23,7 +25,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgram = "${placeholder "out"}/bin/wat_server";
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = _experimental-update-script-combinators.sequence [
+    (nix-update-script { })
+    (vscode-extension-update-script {
+      attrPath = "vscode-extensions.gplane.wasm-language-tools";
+      extraArgs = [
+        "--override-filename"
+        "pkgs/applications/editors/vscode/extensions/gplane.wasm-language-tools/default.nix"
+      ];
+    })
+  ];
 
   meta = {
     description = "Language server and other tools for WebAssembly";
