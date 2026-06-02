From: "Blind Guess Senior" <94767867+Blind-Guess-Senior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.yltx.vscode-luogu: init at 4.13.0
Date: Tue, 02 Jun 2026 14:34:26 +0000
Message-ID: <527161.patch.498d5d1f1418@nixpkgs.nixlore.dev>
In-Reply-To: <527161@nixpkgs.nixlore.dev>
References: <527161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527161/commits/498d5d1f14181649cd97e57381fb862b33aa871d
X-GitHub-Login: Blind-Guess-Senior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/yltx/vscode-luogu/releases/tag/v4.13.0
---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../extensions/yltx.vscode-luogu/default.nix  | 21 +++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/yltx.vscode-luogu/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index e6fa410221a4..c3b0a6173687 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -5413,6 +5413,8 @@ let
         };
       };
 
+      yltx.vscode-luogu = callPackage ./yltx.vscode-luogu { };
+
       yoshi47.selection-path-copier = callPackage ./yoshi47.selection-path-copier { };
 
       yy0931.vscode-sqlite3-editor = callPackage ./yy0931.vscode-sqlite3-editor { };
diff --git a/pkgs/applications/editors/vscode/extensions/yltx.vscode-luogu/default.nix b/pkgs/applications/editors/vscode/extensions/yltx.vscode-luogu/default.nix
new file mode 100644
index 000000000000..89e4eac0c080
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/yltx.vscode-luogu/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
+  mktplcRef = {
+    publisher = "yltx";
+    name = "vscode-luogu";
+    version = "4.13.0";
+    hash = "sha256-tNEsG6Lp0V9+qZSLPuwpEaRRuEQQmkjjS8CFgrergQ4=";
+  };
+  meta = {
+    description = "Solve Luogu Problems in VSCode";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=yltx.vscode-luogu";
+    homepage = "https://github.com/yltx/vscode-luogu";
+    changelog = "https://github.com/yltx/vscode-luogu/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Blind-Guess-Senior ];
+  };
+})
