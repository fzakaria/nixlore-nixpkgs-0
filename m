From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.yoshi47.selection-path-copier: init at 1.5.0
Date: Sun, 05 Apr 2026 16:37:45 +0000
Message-ID: <506991.patch.ba9fa8db5c64@nixpkgs.nixlore.dev>
In-Reply-To: <506991@nixpkgs.nixlore.dev>
References: <506991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506991/commits/ba9fa8db5c64eb9cb8674f57d44f09995edac568
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../yoshi47.selection-path-copier/default.nix | 22 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/yoshi47.selection-path-copier/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index f09e11478cce..9cf32d16341b 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -5374,6 +5374,8 @@ let
         };
       };
 
+      yoshi47.selection-path-copier = callPackage ./yoshi47.selection-path-copier { };
+
       yy0931.vscode-sqlite3-editor = callPackage ./yy0931.vscode-sqlite3-editor { };
 
       yzane.markdown-pdf = callPackage ./yzane.markdown-pdf { };
diff --git a/pkgs/applications/editors/vscode/extensions/yoshi47.selection-path-copier/default.nix b/pkgs/applications/editors/vscode/extensions/yoshi47.selection-path-copier/default.nix
new file mode 100644
index 000000000000..bef7f62efedc
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/yoshi47.selection-path-copier/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  vscode-utils,
+  nix-update-script,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
+  mktplcRef = {
+    publisher = "yoshi47";
+    name = "selection-path-copier";
+    version = "1.5.0";
+    hash = "sha256-ip8dsU8B2vghINPSftvfC5OtM0bjIP0V3JAMt5skmdg=";
+  };
+  meta = {
+    description = "Copy file paths with line numbers, code snippets, and GitHub permalinks in multiple formats";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=yoshi47.selection-path-copier";
+    homepage = "https://github.com/yoshi47/selection-path-copier";
+    changelog = "https://github.com/yoshi47/selection-path-copier/releases/tag/release/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aduh95 ];
+  };
+})
