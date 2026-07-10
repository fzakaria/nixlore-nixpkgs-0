From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] vscode-extensions.pflannery.vscode-versionlens: init at 1.28.0
Date: Fri, 10 Jul 2026 17:26:14 +0000
Message-ID: <540448.patch.9307d7ada3ad@nixpkgs.nixlore.dev>
In-Reply-To: <540448@nixpkgs.nixlore.dev>
References: <540448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540448/commits/9307d7ada3adab8e657d1039054841a5e39c611d
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../pflannery.vscode-versionlens/default.nix  | 21 +++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/pflannery.vscode-versionlens/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index e94a5d1a09bf..32fb4aae695f 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3737,6 +3737,8 @@ let
 
       oxc.oxc-vscode = callPackage ./oxc.oxc-vscode { };
 
+      pflannery.vscode-versionlens = callPackage ./pflannery.vscode-versionlens { };
+
       ph-hawkins.arc-plus = callPackage ./ph-hawkins.arc-plus { };
 
       phind.phind = buildVscodeMarketplaceExtension {
diff --git a/pkgs/applications/editors/vscode/extensions/pflannery.vscode-versionlens/default.nix b/pkgs/applications/editors/vscode/extensions/pflannery.vscode-versionlens/default.nix
new file mode 100644
index 000000000000..e39cded3c0eb
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/pflannery.vscode-versionlens/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "vscode-versionlens";
+    publisher = "pflannery";
+    version = "1.28.0";
+    hash = "sha256-IZjTHE51hdrQpDndsz5bBCKre0zmWkCAJa/v8k4iLy0=";
+  };
+
+  meta = {
+    description = "Shows the latest version for each package using code lens";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=pflannery.vscode-versionlens";
+    homepage = "https://gitlab.com/versionlens/vscode-versionlens";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ AlexAntonik ];
+  };
+}
