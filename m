From: "Sean Missingham" <sean@missingham.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vscode-extensions.congyiwu.vscode-jupytext: init at 0.1.2
Date: Mon, 08 Sep 2025 20:34:58 +0000
Message-ID: <441298.patch.bcb42ae0c97d@nixpkgs.nixlore.dev>
In-Reply-To: <441298@nixpkgs.nixlore.dev>
References: <441298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441298/commits/bcb42ae0c97de25a92aa76681cafb56e67d031ba
X-GitHub-Login: smissingham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../congyiwu.vscode-jupytext/default.nix      | 21 +++++++++++++++++++
 .../editors/vscode/extensions/default.nix     |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/congyiwu.vscode-jupytext/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/congyiwu.vscode-jupytext/default.nix b/pkgs/applications/editors/vscode/extensions/congyiwu.vscode-jupytext/default.nix
new file mode 100644
index 000000000000..b03c7cafd3ac
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/congyiwu.vscode-jupytext/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "vscode-jupytext";
+    publisher = "congyiwu";
+    version = "0.1.2";
+    hash = "sha256-V9V4O1fdhY/ReKskixn113O0G1Mu1x9Z9SdChw9uVqU=";
+  };
+  meta = {
+    changelog = "https://marketplace.visualstudio.com/items/congyiwu.vscode-jupytext/changelog";
+    description = "Visual Studio Code extension for Jupytext support";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=congyiwu.vscode-jupytext";
+    homepage = "https://github.com/congyiwu/vscode-jupytext";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.smissingham ];
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 3879582b93b7..c91fd963a762 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1084,6 +1084,8 @@ let
         };
       };
 
+      congyiwu.vscode-jupytext = callPackage ./congyiwu.vscode-jupytext { };
+
       contextmapper.context-mapper-vscode-extension =
         callPackage ./contextmapper.context-mapper-vscode-extension
           { };
