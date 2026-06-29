From: "MatthieuGomes" <matthieu.gomes@ensea.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vscode-extensions.zhiyuan-lin.simple-perl: init 0.0.4
Date: Mon, 29 Jun 2026 14:48:45 +0000
Message-ID: <536690.patch.1b2cedbfd061@nixpkgs.nixlore.dev>
In-Reply-To: <536690@nixpkgs.nixlore.dev>
References: <536690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536690/commits/1b2cedbfd061451029a8ec9d4ada5d6c607d8d8d
X-GitHub-Login: MatthieuGomes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../zhiyuan-lin.simple-perl/default.nix       | 19 +++++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/zhiyuan-lin.simple-perl/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 0eb23dcf58a0..2c09434df72f 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -5530,6 +5530,8 @@ let
         };
       };
 
+      zhiyuan-lin.simple-perl = callPackage ./zhiyuan-lin.simple-perl { };
+
       zhuangtongfa.material-theme = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "material-theme";
diff --git a/pkgs/applications/editors/vscode/extensions/zhiyuan-lin.simple-perl/default.nix b/pkgs/applications/editors/vscode/extensions/zhiyuan-lin.simple-perl/default.nix
new file mode 100644
index 000000000000..b85ee7d7e565
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/zhiyuan-lin.simple-perl/default.nix
@@ -0,0 +1,19 @@
+{
+  lib,
+  vscode-utils,
+}:
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "simple-perl";
+    publisher = "zhiyuan-lin";
+    version = "0.0.4";
+    hash = "sha256-rXpAWnB6NNLfYqkxPe9TF3uog7+thnt7O7vphH4dtmA=";
+  };
+  meta = {
+    description = "Supports perltidy and perlcritic.";
+    homepage = "https://github.com/itsuki-hayashi/vscode-perl#readme";
+    changelog = "https://github.com/itsuki-hayashi/vscode-perl/blob/master/CHANGELOG.md";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=zhiyuan-lin.simple-perl";
+    license = lib.licenses.mit;
+  };
+}
