From: "Matthew Wilding" <mbwilding@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.rogalmic.bash-debug: init at 0.3.9
Date: Sat, 03 Oct 2026 11:01:21 +0000
Message-ID: <569754.patch.c2d7fa8ef69c@nixpkgs.nixlore.dev>
In-Reply-To: <569754@nixpkgs.nixlore.dev>
References: <569754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569754/commits/c2d7fa8ef69c7e0532867a82e7aaaebd873e4525
X-GitHub-Login: mbwilding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code:claude-sonnet-5-5
---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../rogalmic.bash-debug/default.nix           | 35 +++++++++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/rogalmic.bash-debug/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 2c73a208877f..77b5f9a3f6b6 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4061,6 +4061,8 @@ let
         };
       };
 
+      rogalmic.bash-debug = callPackage ./rogalmic.bash-debug { };
+
       roman.ayu-next = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "ayu-next";
diff --git a/pkgs/applications/editors/vscode/extensions/rogalmic.bash-debug/default.nix b/pkgs/applications/editors/vscode/extensions/rogalmic.bash-debug/default.nix
new file mode 100644
index 000000000000..b622db2fcfd0
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/rogalmic.bash-debug/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  vscode-utils,
+  bashdb,
+  coreutils,
+  procps,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "bash-debug";
+    publisher = "rogalmic";
+    version = "0.3.9";
+    hash = "sha256-f8FUZCvz/PonqQP9RCNbyQLZPnN5Oce0Eezm/hD19Fg=";
+  };
+
+  postPatch = ''
+    rm -r bashdb_dir
+
+    substituteInPlace out/extension.js \
+      --replace-fail 'path_1.normalize(path_1.join(__dirname, "..", "bashdb_dir", "bashdb"))' '"${lib.getExe bashdb}"' \
+      --replace-fail 'path_1.normalize(path_1.join(__dirname, "..", "bashdb_dir"))' '"${bashdb}/share/bashdb"' \
+      --replace-fail 'config.pathCat = "cat"' 'config.pathCat = "${lib.getExe' coreutils "cat"}"' \
+      --replace-fail 'config.pathMkfifo = "mkfifo"' 'config.pathMkfifo = "${lib.getExe' coreutils "mkfifo"}"' \
+      --replace-fail 'config.pathPkill = "pkill"' 'config.pathPkill = "${lib.getExe' procps "pkill"}"'
+  '';
+
+  meta = {
+    description = "Visual Studio Code extension for debugging bash scripts using bashdb";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=rogalmic.bash-debug";
+    homepage = "https://github.com/rogalmic/vscode-bash-debug";
+    changelog = "https://github.com/rogalmic/vscode-bash-debug/blob/master/CHANGELOG.md";
+    license = lib.licenses.mit;
+  };
+}
