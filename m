From: "Gaetan Pawlowski" <gaetan@gaetinux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.meta.pyrefly: init at 1.3.1
Date: Tue, 15 Sep 2026 20:26:03 +0000
Message-ID: <563694.patch.42deb67992a6@nixpkgs.nixlore.dev>
In-Reply-To: <563694@nixpkgs.nixlore.dev>
References: <563694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563694/commits/42deb67992a698ea3274ee3272540a1c2ab2cd0a
X-GitHub-Login: gaetinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ChatGPT (GPT-5.6 Sol)
---
 .../editors/vscode/extensions/default.nix     |  2 +
 .../extensions/meta.pyrefly/default.nix       | 46 +++++++++++++++++++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/meta.pyrefly/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 4823fbc3dd12..ceec2ecc8f1b 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3129,6 +3129,8 @@ let
         };
       };
 
+      meta.pyrefly = callPackage ./meta.pyrefly { };
+
       mhutchie.git-graph = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "git-graph";
diff --git a/pkgs/applications/editors/vscode/extensions/meta.pyrefly/default.nix b/pkgs/applications/editors/vscode/extensions/meta.pyrefly/default.nix
new file mode 100644
index 000000000000..83174f61bfef
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/meta.pyrefly/default.nix
@@ -0,0 +1,46 @@
+{
+  stdenvNoCC,
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef =
+    let
+      sources = {
+        "x86_64-linux" = {
+          arch = "linux-x64";
+          hash = "sha256-tSAlLJ7CoJIzAXdeqU6ZTo7UglZpCtgvUeGgRwq+EaE=";
+        };
+        "aarch64-linux" = {
+          arch = "linux-arm64";
+          hash = "sha256-En+Uxv+pgKLX7XmQCAWWNqSoBbcAkcITLikhKYy7eV4=";
+        };
+        "aarch64-darwin" = {
+          arch = "darwin-arm64";
+          hash = "sha256-CnsDPXl0uZnt/dGqJ0Z7k4W89CfkfpKQxa7mXXc0qo8=";
+        };
+      };
+    in
+    {
+      publisher = "meta";
+      name = "pyrefly";
+      version = "1.3.1";
+    }
+    // sources.${stdenvNoCC.hostPlatform.system}
+      or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
+
+  meta = {
+    description = "Visual Studio Code extension for Pyrefly Python language tooling";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=meta.pyrefly";
+    homepage = "https://github.com/facebook/pyrefly";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.gaetinux ];
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
