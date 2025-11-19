From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] vscode-extensions.sourcegraph.amp: init at 0.0.1763727068
Date: Wed, 19 Nov 2025 16:55:52 +0000
Message-ID: <463237.patch.53e6eb61de86@nixpkgs.nixlore.dev>
In-Reply-To: <463237@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237/commits/53e6eb61de869eee54a72023e446e3fbb1397115
X-GitHub-Login: YongDo-Hyun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../extensions/sourcegraph.amp/default.nix    | 21 +++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/sourcegraph.amp/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 3277398a67af..5bbcd9c4f20f 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4337,6 +4337,8 @@ let
         meta.license = lib.licenses.lgpl3Only;
       };
 
+      sourcegraph.amp = callPackage ./sourcegraph.amp { };
+
       sourcery.sourcery = callPackage ./sourcery.sourcery { };
 
       spywhere.guides = buildVscodeMarketplaceExtension {
diff --git a/pkgs/applications/editors/vscode/extensions/sourcegraph.amp/default.nix b/pkgs/applications/editors/vscode/extensions/sourcegraph.amp/default.nix
new file mode 100644
index 000000000000..b8d22ee338a6
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/sourcegraph.amp/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    publisher = "sourcegraph";
+    name = "amp";
+    version = "0.0.1763727068";
+    hash = "sha256-rbL0i6JS/I59NiOlkt6v3GVea4vLyzN7BMFYkbDpWho=";
+  };
+
+  meta = {
+    description = "Amp is a frontier coding agent for your editor and terminal, built by Sourcegraph.";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=sourcegraph.amp";
+    homepage = "https://ampcode.com/";
+    license = lib.licenses.unfree;
+    maintainers = [ lib.maintainers.katexochen ];
+  };
+}
