From: "dmfrpro" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.idanp.checkpatch: init at 0.0.9
Date: Sat, 10 Jan 2026 01:21:00 +0000
Message-ID: <478592.patch.5addc2dd5158@nixpkgs.nixlore.dev>
In-Reply-To: <478592@nixpkgs.nixlore.dev>
References: <478592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478592/commits/5addc2dd51588306a26bdf85b93e98efba5500b5
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/idanpa/vscode-checkpatch
Signed-off-by: dmfrpro <dmfr2021y@gmail.com>
---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../extensions/idanp.checkpatch/default.nix   | 21 +++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/idanp.checkpatch/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 8e270b905249..0f6bd1517911 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2272,6 +2272,8 @@ let
         };
       };
 
+      idanp.checkpatch = callPackage ./idanp.checkpatch { };
+
       iliazeus.vscode-ansi = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "vscode-ansi";
diff --git a/pkgs/applications/editors/vscode/extensions/idanp.checkpatch/default.nix b/pkgs/applications/editors/vscode/extensions/idanp.checkpatch/default.nix
new file mode 100644
index 000000000000..2cb0a04c7320
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/idanp.checkpatch/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  vscode-utils,
+}:
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "checkpatch";
+    publisher = "idanp";
+    version = "0.0.9";
+    hash = "sha256-l7YjQXl4SygawlZ0cXrY6A5tPrpbhZVZ8jUSItgfn80=";
+  };
+
+  meta = {
+    changelog = "https://marketplace.visualstudio.com/items/idanp.checkpatch/changelog";
+    description = "Using linux kernel checkpatch tool to lint code";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=idanp.checkpatch";
+    homepage = "https://github.com/idanpa/vscode-checkpatch";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
