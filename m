From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vscode-extensions.gruntfuggly.todo-tree: bundle ripgrep
Date: Mon, 08 Jun 2026 22:55:16 +0000
Message-ID: <529696.patch.4f1d484e4ee9@nixpkgs.nixlore.dev>
In-Reply-To: <529696@nixpkgs.nixlore.dev>
References: <529696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529696/commits/4f1d484e4ee91eb5dd5043fafd8d60b4dbec892b
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gruntfuggly.todo-tree/default.nix           | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/gruntfuggly.todo-tree/default.nix b/pkgs/applications/editors/vscode/extensions/gruntfuggly.todo-tree/default.nix
index a44e0a948242..5a169aee2a20 100644
--- a/pkgs/applications/editors/vscode/extensions/gruntfuggly.todo-tree/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/gruntfuggly.todo-tree/default.nix
@@ -1,5 +1,8 @@
 {
+  jq,
   lib,
+  moreutils,
+  ripgrep,
   vscode-utils,
   vscode-extension-update-script,
 }:
@@ -15,6 +18,20 @@ vscode-utils.buildVscodeMarketplaceExtension {
   __structuredAttrs = true;
   strictDeps = true;
 
+  nativeBuildInputs = [
+    jq
+    moreutils
+  ];
+
+  buildInputs = [ ripgrep ];
+
+  postInstall = ''
+    cd "$out/$installPrefix"
+    jq '(.contributes.configuration[] | select(.title == "%todo-tree.configuration.regex%") | .properties."todo-tree.ripgrep.ripgrep".default) = $s' \
+      --arg s "${lib.getExe ripgrep}" \
+      package.json | sponge package.json
+  '';
+
   passthru.updateScript = vscode-extension-update-script { };
 
   meta = {
