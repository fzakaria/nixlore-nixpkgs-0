From: "Roman Balashov" <ubermailbox@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.pranaygp.vscode-css-peek: init at 4.4.3
Date: Fri, 03 Oct 2025 00:11:14 +0000
Message-ID: <448099.patch.344edf9368ca@nixpkgs.nixlore.dev>
In-Reply-To: <448099@nixpkgs.nixlore.dev>
References: <448099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448099/commits/344edf9368ca4e1807c7180301d1f3160d370176
X-GitHub-Login: kozm9000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../pranaygp.vscode-css-peek/default.nix      | 25 +++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/pranaygp.vscode-css-peek/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 4f50d9fdef85..e46115639104 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3764,6 +3764,8 @@ let
 
       prince781.vala = callPackage ./prince781.vala { };
 
+      pranaygp.vscode-css-peek = callPackage ./pranaygp.vscode-css-peek { };
+
       prisma.prisma = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "prisma";
diff --git a/pkgs/applications/editors/vscode/extensions/pranaygp.vscode-css-peek/default.nix b/pkgs/applications/editors/vscode/extensions/pranaygp.vscode-css-peek/default.nix
new file mode 100644
index 000000000000..4c4726f733a0
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/pranaygp.vscode-css-peek/default.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  vscode-utils,
+}:
+let
+  version = "4.4.3";
+in
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    publisher = "pranaygp";
+    name = "vscode-css-peek";
+    inherit version;
+    hash = "sha256-oY+mpDv2OTy5hFEk2DMNHi9epFm4Ay4qi0drCXPuYhU=";
+  };
+
+  meta = {
+    description = "Allow peeking to css ID and class strings as definitions from html files to respective CSS";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=pranaygp.vscode-css-peek";
+    homepage = "https://github.com/pranaygp/vscode-css-peek";
+    changelog = "https://github.com/pranaygp/vscode-css-peek/blob/v${version}/README.md#changelog";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.kozm9000 ];
+  };
+}
