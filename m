From: "Ali Rizvi" <contact@frontear.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.boyswan.glsl-literal: init at 1.0.6
Date: Tue, 10 Nov 2026 02:00:31 +0000
Message-ID: <585858.patch.632617c62b14@nixpkgs.nixlore.dev>
In-Reply-To: <585858@nixpkgs.nixlore.dev>
References: <585858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585858/commits/632617c62b1499ec243378a7817f12af7b2a6ce6
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../boyswan.glsl-literal/default.nix          | 20 +++++++++++++++++++
 .../editors/vscode/extensions/default.nix     |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/boyswan.glsl-literal/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/boyswan.glsl-literal/default.nix b/pkgs/applications/editors/vscode/extensions/boyswan.glsl-literal/default.nix
new file mode 100644
index 000000000000..67df81b328cf
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/boyswan.glsl-literal/default.nix
@@ -0,0 +1,20 @@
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
+    description = "Syntax highlighting for GLSL inside of JavaScript tagged template strings";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=boyswan.glsl-literal";
+    homepage = "https://github.com/boyswan/vscode-glsl-literal";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.frontear ];
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index e7bd3952e057..ca923abefecb 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -770,6 +770,8 @@ let
 
       bodil.blueprint-gtk = callPackage ./bodil.blueprint-gtk { };
 
+      boyswan.glsl-literal = callPackage ./boyswan.glsl-literal { };
+
       bradgashler.htmltagwrap = buildVscodeMarketplaceExtension {
         mktplcRef = {
           publisher = "bradgashler";
