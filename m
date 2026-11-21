From: "Ali Rizvi" <contact@frontear.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] vscode-extensions.dmitry-korobchenko.prototxt: init at 0.0.6
Date: Sat, 21 Nov 2026 23:33:52 +0000
Message-ID: <591522.patch.cde032fb91f4@nixpkgs.nixlore.dev>
In-Reply-To: <591522@nixpkgs.nixlore.dev>
References: <591522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591522/commits/cde032fb91f40bae41c5f87785affbad8a1ea5ac
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../dmitry-korobchenko.prototxt/default.nix   | 22 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/dmitry-korobchenko.prototxt/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index c108ce6f5cad..9a8af7917d9a 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1401,6 +1401,8 @@ let
         };
       };
 
+      dmitry-korobchenko.prototxt = callPackage ./dmitry-korobchenko.prototxt { };
+
       docker.docker = callPackage ./docker.docker { };
 
       donjayamanne.githistory = buildVscodeMarketplaceExtension {
diff --git a/pkgs/applications/editors/vscode/extensions/dmitry-korobchenko.prototxt/default.nix b/pkgs/applications/editors/vscode/extensions/dmitry-korobchenko.prototxt/default.nix
new file mode 100644
index 000000000000..033c5cb78eec
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/dmitry-korobchenko.prototxt/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  vscode-utils,
+}:
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "prototxt";
+    publisher = "dmitry-korobchenko";
+    version = "0.0.6";
+    hash = "sha256-za8JuECOPp1PyyhgqDH+r7UGqcR59gVYqH8BaRRd9I8=";
+  };
+
+  meta = {
+    changelog = "https://marketplace.visualstudio.com/items/dmitry-korobchenko.prototxt/changelog";
+    description = "prototxt syntax highlighting, useful for Caffe users, for Visual Studio Code";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=dmitry-korobchenko.prototxt";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      frontear
+    ];
+  };
+}
