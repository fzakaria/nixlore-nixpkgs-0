From: "Ali Rizvi" <contact@frontear.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] vscode-extensions.dtsvet.vscode-wasm: init at 1.4.1
Date: Sat, 21 Nov 2026 23:33:53 +0000
Message-ID: <591522.patch.faf0cf008d6a@nixpkgs.nixlore.dev>
In-Reply-To: <591522@nixpkgs.nixlore.dev>
References: <591522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591522/commits/faf0cf008d6ac46e87dd5f96698c74aba3df4c76
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../extensions/dtsvet.vscode-wasm/default.nix | 23 +++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/dtsvet.vscode-wasm/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 9a8af7917d9a..338a3bbb4eb2 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1483,6 +1483,8 @@ let
         };
       };
 
+      dtsvet.vscode-wasm = callPackage ./dtsvet.vscode-wasm { };
+
       eamodio.gitlens = callPackage ./eamodio.gitlens { };
 
       earthly.earthfile-syntax-highlighting = buildVscodeMarketplaceExtension {
diff --git a/pkgs/applications/editors/vscode/extensions/dtsvet.vscode-wasm/default.nix b/pkgs/applications/editors/vscode/extensions/dtsvet.vscode-wasm/default.nix
new file mode 100644
index 000000000000..205de80440d5
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/dtsvet.vscode-wasm/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  vscode-utils,
+}:
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "vscode-wasm";
+    publisher = "dtsvet";
+    version = "1.4.1";
+    hash = "sha256-zs7E3pxf4P8kb3J+5zLoAO2dvTeepuCuBJi5s354k0I=";
+  };
+
+  meta = {
+    changelog = "https://marketplace.visualstudio.com/items/dtsvet.vscode-wasm/changelog";
+    description = "WebAssembly Toolkit for VSCode";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=dtsvet.vscode-wasm";
+    homepage = "https://github.com/wasmerio/vscode-wasm";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      frontear
+    ];
+  };
+}
