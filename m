From: "Ali Rizvi" <contact@frontear.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode-extensions.ms-python.debugpy: add platform-specific sources
Date: Tue, 10 Nov 2026 01:27:28 +0000
Message-ID: <585834.patch.2640581ee2f6@nixpkgs.nixlore.dev>
In-Reply-To: <585834@nixpkgs.nixlore.dev>
References: <585834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585834/commits/2640581ee2f657bdfd2cce74e8f60020aca52165
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/ms-python.debugpy/default.nix  | 25 ++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-python.debugpy/default.nix b/pkgs/applications/editors/vscode/extensions/ms-python.debugpy/default.nix
index e5f996c1c976..af7dcba7cbf4 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-python.debugpy/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-python.debugpy/default.nix
@@ -1,14 +1,33 @@
 {
   lib,
+  stdenv,
   vscode-utils,
 }:
+let
+  sources = {
+    "x86_64-linux" = {
+      arch = "linux-x64";
+      hash = "sha256-OuQX94vOF5krng77oWCkOoWotpW9OH4VDU3yTjZsewE=";
+    };
 
-vscode-utils.buildVscodeMarketplaceExtension {
-  mktplcRef = {
+    "aarch64-linux" = {
+      arch = "linux-arm64";
+      hash = "sha256-KUKuG0yENmmV0mIGQrcDxbOvUhLaSpczqYJp4111IwA=";
+    };
+
+    "aarch64-darwin" = {
+      arch = "darwin-arm64";
+      hash = "sha256-mmvbMMfwtgLXgZoIn+4wQ4IVbuo8gwFTplGcHkh3PuA=";
+    };
+  };
+
+  base = sources.${stdenv.hostPlatform.system}
+    or (throw "Unsupported platform ${stdenv.hostPlatform.system}");
+in vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = base // {
     name = "debugpy";
     publisher = "ms-python";
     version = "2026.6.0";
-    hash = "sha256-zgfBcgIKc78f9qpcl9ULoQTUQ1ETAxfwpH/SSOhyaZc=";
   };
 
   meta = {
