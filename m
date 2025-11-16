From: =?utf-8?q?Alexander_St=C3=A4ding?= <alex@staeding.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.leanprover.lean4: init at 0.0.221
Date: Sun, 16 Nov 2025 14:00:16 +0000
Message-ID: <462241.patch.7c85b6ada051@nixpkgs.nixlore.dev>
In-Reply-To: <462241@nixpkgs.nixlore.dev>
References: <462241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462241/commits/7c85b6ada0516e80b3608e1ebe9a76f87661c5a2
X-GitHub-Login: alexstaeding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../extensions/leanprover.lean4/default.nix   | 21 +++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/leanprover.lean4/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 3a8068db189a..ffaf40631fd4 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2800,6 +2800,8 @@ let
         };
       };
 
+      leanprover.lean4 = callPackage ./leanprover.lean4 { };
+
       leonardssh.vscord = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "vscord";
diff --git a/pkgs/applications/editors/vscode/extensions/leanprover.lean4/default.nix b/pkgs/applications/editors/vscode/extensions/leanprover.lean4/default.nix
new file mode 100644
index 000000000000..b081e16eceb7
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/leanprover.lean4/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "lean4";
+    publisher = "leanprover";
+    version = "0.0.221";
+    hash = "sha256-OoDM9PuhQBRln41OHdVbI8EcXaqIQPArnqgFt+63aJg=";
+  };
+
+  meta = {
+    description = "This extension provides VS Code support for the Lean 4 theorem prover and programming language";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=leanprover.lean4";
+    homepage = "https://github.com/leanprover/vscode-lean4";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ alexstaeding ];
+  };
+}
