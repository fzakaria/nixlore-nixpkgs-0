From: "Philipp Riegger" <philipp@riegger.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.vitest.explorer: init at 1.48.2
Date: Tue, 10 Feb 2026 17:29:26 +0000
Message-ID: <489151.patch.3ec22e3a58f7@nixpkgs.nixlore.dev>
In-Reply-To: <489151@nixpkgs.nixlore.dev>
References: <489151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489151/commits/3ec22e3a58f71723bb5432c916b830f23c210af3
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/vitest-dev/vscode/releases/tag/v1.48.2
---
 .../editors/vscode/extensions/default.nix       |  2 ++
 .../extensions/vitest.explorer/default.nix      | 17 +++++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/vitest.explorer/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 5c199aa23ca9..3e0b6bca75f6 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -5019,6 +5019,8 @@ let
         };
       };
 
+      vitest.explorer = callPackage ./vitest.explorer { };
+
       vlanguage.vscode-vlang = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "vscode-vlang";
diff --git a/pkgs/applications/editors/vscode/extensions/vitest.explorer/default.nix b/pkgs/applications/editors/vscode/extensions/vitest.explorer/default.nix
new file mode 100644
index 000000000000..725208505379
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/vitest.explorer/default.nix
@@ -0,0 +1,17 @@
+{ lib, vscode-utils }:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "explorer";
+    publisher = "vitest";
+    version = "1.48.2";
+    hash = "sha256-EaybAznwFjeFEmVW0v9iYCfqvqUKGkjmRBx7mZxvxWw=";
+  };
+  meta = {
+    changelog = "https://github.com/vitest-dev/vscode/releases";
+    description = "Vitest extension for Visual Studio Code";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=vitest.explorer";
+    homepage = "https://github.com/vitest-dev/vscode";
+    license = lib.licenses.mit;
+  };
+}
