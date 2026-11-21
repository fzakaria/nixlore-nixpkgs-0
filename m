From: "Ali Rizvi" <contact@frontear.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] vscode-extensions.boyswan.glsl-literal: init at 1.0.6
Date: Sat, 21 Nov 2026 23:33:49 +0000
Message-ID: <591522.patch.2553bd9ce857@nixpkgs.nixlore.dev>
In-Reply-To: <591522@nixpkgs.nixlore.dev>
References: <591522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591522/commits/2553bd9ce857ce686690df456ff6df88cc70f897
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../boyswan.glsl-literal/default.nix          | 22 +++++++++++++++++++
 .../editors/vscode/extensions/default.nix     |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/boyswan.glsl-literal/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/boyswan.glsl-literal/default.nix b/pkgs/applications/editors/vscode/extensions/boyswan.glsl-literal/default.nix
new file mode 100644
index 000000000000..5096c2e81d06
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/boyswan.glsl-literal/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  vscode-utils,
+}:
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "glsl-literal";
+    publisher = "boyswan";
+    version = "1.0.6";
+    hash = "sha256-xprVNva0UOZBiCxxhnd71L+nLbtCbYfy4v6z8x685ck=";
+  };
+
+  meta = {
+    description = "Syntax highlighting for GLSL inside of JavaScript tagged template strings for Visual Studio Code";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=boyswan.glsl-literal";
+    homepage = "https://github.com/boyswan/vscode-glsl-literal";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      frontear
+    ];
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 314e3af9e21d..8b622c82356a 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -759,6 +759,8 @@ let
 
       bodil.blueprint-gtk = callPackage ./bodil.blueprint-gtk { };
 
+      boyswan.glsl-literal = callPackage ./boyswan.glsl-literal { };
+
       bradgashler.htmltagwrap = buildVscodeMarketplaceExtension {
         mktplcRef = {
           publisher = "bradgashler";
