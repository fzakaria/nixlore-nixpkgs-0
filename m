From: "den.aspects.pol" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.jakestanger.corn: init at 0.1.0
Date: Sat, 11 Apr 2026 18:57:40 +0000
Message-ID: <509058.patch.3a0f8b3bf43b@nixpkgs.nixlore.dev>
In-Reply-To: <509058@nixpkgs.nixlore.dev>
References: <509058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509058/commits/3a0f8b3bf43bbecb812317063e675e85e36ff22f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../extensions/jakestanger.corn/default.nix   | 22 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/jakestanger.corn/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 6ef9add065ec..fb750256bfb6 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2398,6 +2398,8 @@ let
 
       jackmacwindows.craftos-pc = callPackage ./jackmacwindows.craftos-pc { };
 
+      jakestanger.corn = callPackage ./jakestanger.corn { };
+
       james-yu.latex-workshop = callPackage ./james-yu.latex-workshop { };
 
       jamesyang999.vscode-emacs-minimum = buildVscodeMarketplaceExtension {
diff --git a/pkgs/applications/editors/vscode/extensions/jakestanger.corn/default.nix b/pkgs/applications/editors/vscode/extensions/jakestanger.corn/default.nix
new file mode 100644
index 000000000000..00c88b1ab1df
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/jakestanger.corn/default.nix
@@ -0,0 +1,22 @@
+{
+  vscode-utils,
+  lib,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "corn";
+    publisher = "JakeStanger";
+    version = "0.1.0";
+    hash = "sha256-6c9lxwJDVUuT3VKAbIohd0mRHFbfmfDgKfYJ+XET5hQ=";
+  };
+
+  meta = {
+    changelog = "https://marketplace.visualstudio.com/items/JakeStanger.corn/changelog";
+    description = "Visual Studio Code extension for Cornlang";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=JakeStanger.corn";
+    homepage = "https://github.com/corn-config/corn-vscode";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
