From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.miguelsolorio.fluent-icons: init at 0.0.19
Date: Sun, 11 Jan 2026 04:16:26 +0000
Message-ID: <478918.patch.61d8498fd914@nixpkgs.nixlore.dev>
In-Reply-To: <478918@nixpkgs.nixlore.dev>
References: <478918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478918/commits/61d8498fd914461a84e8e86be2f83520556153b0
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../miguelsolorio.fluent-icons/default.nix    | 19 +++++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/miguelsolorio.fluent-icons/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 8e270b905249..0373804d7649 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3040,6 +3040,8 @@ let
         };
       };
 
+      miguelsolorio.fluent-icons = callPackage ./miguelsolorio.fluent-icons { };
+
       miguelsolorio.min-theme = callPackage ./miguelsolorio.min-theme { };
 
       mikestead.dotenv = buildVscodeMarketplaceExtension {
diff --git a/pkgs/applications/editors/vscode/extensions/miguelsolorio.fluent-icons/default.nix b/pkgs/applications/editors/vscode/extensions/miguelsolorio.fluent-icons/default.nix
new file mode 100644
index 000000000000..90e175ffab11
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/miguelsolorio.fluent-icons/default.nix
@@ -0,0 +1,19 @@
+{ lib, vscode-utils }:
+
+vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
+  mktplcRef = {
+    name = "fluent-icons";
+    publisher = "miguelsolorio";
+    version = "0.0.19";
+    hash = "sha256-OfPSh0SapT+YOfi0cz3ep8hEhgCTHpjs1FfmgAyjN58=";
+  };
+
+  meta = {
+    changelog = "https://github.com/miguelsolorio/vscode-fluent-icons/releases/tag/${finalAttrs.version}";
+    description = "Fluent product icons for Visual Studio Code";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=miguelsolorio.fluent-icons";
+    homepage = "https://github.com/miguelsolorio/vscode-fluent-icons";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.iamanaws ];
+  };
+})
