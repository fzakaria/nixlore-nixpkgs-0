From: "KuzushiCat" <kuzushicat-nixpkgs.postwar333@passmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.jetpack-io.devbox: init at 0.1.6
Date: Wed, 01 Oct 2025 18:14:29 +0000
Message-ID: <447799.patch.8c1d4bb5316a@nixpkgs.nixlore.dev>
In-Reply-To: <447799@nixpkgs.nixlore.dev>
References: <447799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447799/commits/8c1d4bb5316ae19827b7a29dddfb645240691049
X-GitHub-Login: KuzushiCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../extensions/jetpack-io.devbox/default.nix  | 22 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/jetpack-io.devbox/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 4c7bfd58c56d..67c75d3330a5 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2540,6 +2540,8 @@ let
         };
       };
 
+      jetpack-io.devbox = callPackage ./jetpack-io.devbox { };
+
       jkillian.custom-local-formatters = buildVscodeMarketplaceExtension {
         mktplcRef = {
           publisher = "jkillian";
diff --git a/pkgs/applications/editors/vscode/extensions/jetpack-io.devbox/default.nix b/pkgs/applications/editors/vscode/extensions/jetpack-io.devbox/default.nix
new file mode 100644
index 000000000000..ae2cdec7fd9a
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/jetpack-io.devbox/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "devbox";
+    publisher = "jetpack-io";
+    version = "0.1.6";
+    hash = "sha256-cPlMZzF3UNVJCz16TNPoiGknukEWXNNXnjZVMyp/Dz8=";
+  };
+
+  meta = {
+    description = "Official VSCode extension for devbox open source project by jetify.com";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=jetpack-io.devbox";
+    homepage = "https://github.com/jetify-com/devbox#readme";
+    changelog = "https://marketplace.visualstudio.com/items/jetpack-io.devbox/changelog";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kuzushicat ];
+  };
+}
