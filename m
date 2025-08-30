From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.biomejs.biome: 2025.2.72227 -> 2025.7.41733
Date: Sat, 30 Aug 2025 00:13:05 +0000
Message-ID: <438442.patch.cae6777cc114@nixpkgs.nixlore.dev>
In-Reply-To: <438442@nixpkgs.nixlore.dev>
References: <438442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438442/commits/cae6777cc114fb0f47639ef326faa59beec6791f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/biomejs.biome/default.nix      | 39 +++++++++++++++++++
 .../editors/vscode/extensions/default.nix     | 21 +---------
 2 files changed, 40 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/applications/editors/vscode/extensions/biomejs.biome/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/biomejs.biome/default.nix b/pkgs/applications/editors/vscode/extensions/biomejs.biome/default.nix
new file mode 100644
index 000000000000..ab7ec182ce25
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/biomejs.biome/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  vscode-utils,
+  jq,
+  biome,
+  moreutils,
+  vscode-extension-update-script,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "biome";
+    publisher = "biomejs";
+    version = "2025.7.41733";
+    hash = "sha256-wWyLIjNOBjIe72ed+wwfQWGH7Vzuea/0Xux0XJkhAkY=";
+  };
+
+  postInstall = ''
+    cd "$out/$installPrefix"
+    ${lib.getExe jq} '.contributes.configuration.properties."biome.lsp.bin".oneOf[0].default = "${lib.getExe biome}"' package.json | ${lib.getExe' moreutils "sponge"} package.json
+  '';
+
+  passthru.updateScript = vscode-extension-update-script {
+    extraArgs = [ "--pre-release" ];
+  };
+
+  meta = {
+    changelog = "https://github.com/biomejs/biome-vscode/blob/main/CHANGELOG.md";
+    description = "Biome LSP extension for Visual Studio Code";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=biomejs.biome";
+    homepage = "https://github.com/biomejs/biome-vscode";
+    license = with lib.licenses; [
+      mit
+      # or
+      asl20
+    ];
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 205276584175..b45b13010abc 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -700,26 +700,7 @@ let
         };
       };
 
-      biomejs.biome = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "biome";
-          publisher = "biomejs";
-          version = "2025.2.72227";
-          hash = "sha256-Lj5+Vy8IbU70y6ee42cjxyz/mwpIAhWSF4KtL9OYo2Q=";
-        };
-        meta = {
-          changelog = "https://github.com/biomejs/biome-vscode/blob/main/CHANGELOG.md";
-          description = "Biome LSP extension for Visual Studio Code";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=biomejs.biome";
-          homepage = "https://github.com/biomejs/biome-vscode";
-          license = with lib.licenses; [
-            mit
-            # or
-            asl20
-          ];
-          maintainers = [ ];
-        };
-      };
+      biomejs.biome = callPackage ./biomejs.biome { };
 
       bmalehorn.vscode-fish = buildVscodeMarketplaceExtension {
         mktplcRef = {
