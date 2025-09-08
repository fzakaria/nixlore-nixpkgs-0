From: "Sean Missingham" <sean@missingham.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vscode-extensions.joshmu.periscope: init at 1.15.1
Date: Mon, 08 Sep 2025 20:34:59 +0000
Message-ID: <441298.patch.eff8cb3bffa1@nixpkgs.nixlore.dev>
In-Reply-To: <441298@nixpkgs.nixlore.dev>
References: <441298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441298/commits/eff8cb3bffa1a0b0f20dd225af1e6a6668f9fc8b
X-GitHub-Login: smissingham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../extensions/joshmu.periscope/default.nix   | 21 +++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/joshmu.periscope/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index c91fd963a762..d21bf9488b97 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2660,6 +2660,8 @@ let
 
       johnpapa.winteriscoming = callPackage ./johnpapa.winteriscoming { };
 
+      joshmu.periscope = callPackage ./joshmu.periscope { };
+
       jgclark.vscode-todo-highlight = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "vscode-todo-highlight";
diff --git a/pkgs/applications/editors/vscode/extensions/joshmu.periscope/default.nix b/pkgs/applications/editors/vscode/extensions/joshmu.periscope/default.nix
new file mode 100644
index 000000000000..d86d2c6c259f
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/joshmu.periscope/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "periscope";
+    publisher = "joshmu";
+    version = "1.15.1";
+    hash = "sha256-Ssa3qoookSa/JnmZl1AmlT48exAgd6pbwdzzsmTcEqs=";
+  };
+  meta = {
+    changelog = "https://marketplace.visualstudio.com/items/joshmu.periscope/changelog";
+    description = "Visual Studio Code extension for fuzzy search and navigation";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=joshmu.periscope";
+    homepage = "https://github.com/joshmu/periscope";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.smissingham ];
+  };
+}
