From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "vscode-extensions.oracle.oracle-java: init at 24.0.0"
Date: Tue, 14 Oct 2025 19:33:37 +0000
Message-ID: <452037.patch.08183a41c7c1@nixpkgs.nixlore.dev>
In-Reply-To: <452037@nixpkgs.nixlore.dev>
References: <452037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452037/commits/08183a41c7c19e53c5860f84be6009848587ad5b
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 --
 .../extensions/oracle.oracle-java/default.nix | 26 -------------------
 2 files changed, 28 deletions(-)
 delete mode 100644 pkgs/applications/editors/vscode/extensions/oracle.oracle-java/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 1c3c62270a7b..828eff8aef60 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3676,8 +3676,6 @@ let
 
       oops418.nix-env-picker = callPackage ./oops418.nix-env-picker { };
 
-      oracle.oracle-java = callPackage ./oracle.oracle-java { };
-
       ph-hawkins.arc-plus = callPackage ./ph-hawkins.arc-plus { };
 
       phind.phind = buildVscodeMarketplaceExtension {
diff --git a/pkgs/applications/editors/vscode/extensions/oracle.oracle-java/default.nix b/pkgs/applications/editors/vscode/extensions/oracle.oracle-java/default.nix
deleted file mode 100644
index 9c0a0780c4c7..000000000000
--- a/pkgs/applications/editors/vscode/extensions/oracle.oracle-java/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  vscode-utils,
-  jdk24,
-}:
-
-vscode-utils.buildVscodeMarketplaceExtension {
-  mktplcRef = {
-    name = "oracle-java";
-    publisher = "oracle";
-    version = "24.0.0";
-    hash = "sha256-sw+FJbpdkHABKgnRsA5tS6FYEjBD0/iVRCHHzf49Xx4=";
-  };
-
-  buildInputs = [
-    jdk24
-  ];
-
-  meta = {
-    description = "Java Platform Extension for Visual Studio Code";
-    downloadPage = "https://marketplace.visualstudio.com/items?itemName=oracle.oracle-java";
-    homepage = "https://github.com/oracle/javavscode/";
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.kiyotoko ];
-  };
-}
