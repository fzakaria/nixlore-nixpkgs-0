From: "Rowan Goemans" <goemansrowan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-python.debugpy: per arch
Date: Wed, 20 Aug 2025 20:41:20 +0000
Message-ID: <435388.patch.f1cf373401a9@nixpkgs.nixlore.dev>
In-Reply-To: <435388@nixpkgs.nixlore.dev>
References: <435388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435388/commits/f1cf373401a98e30c5d701fa60b784e84c20700e
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/ms-python.debugpy/default.nix  | 30 +++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-python.debugpy/default.nix b/pkgs/applications/editors/vscode/extensions/ms-python.debugpy/default.nix
index 9e7d22319a7d..121e6a824b43 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-python.debugpy/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-python.debugpy/default.nix
@@ -1,14 +1,39 @@
 {
+  stdenv,
   lib,
   vscode-utils,
 }:
 
+let
+  supported = {
+    x86_64-linux = {
+      hash = "sha256-0Je6GvtL4ZrKML2KtGCIIauwOdbVHd/aw/PT4W8vCnQ=";
+      arch = "linux-x64";
+    };
+    x86_64-darwin = {
+      hash = "sha256-Xj0pqqE9RJ9UlBkePO4z4Rr43s0mLDnK8VDm0AQhSoM=";
+      arch = "darwin-x64";
+    };
+    aarch64-linux = {
+      hash = "sha256-WWn5UIEhP587tbF9zSGit3fzM9HJQ/G3y4MdyxrjPe8=";
+      arch = "linux-arm64";
+    };
+    aarch64-darwin = {
+      hash = "sha256-nKIA7h/1aLPV2jBUMm6Ni6tvjOKvdvFKnBgjX7BxjPo=";
+      arch = "darwin-arm64";
+    };
+  };
+
+  base =
+    supported.${stdenv.hostPlatform.system}
+      or (throw "unsupported platform ${stdenv.hostPlatform.system}");
+
+in
 vscode-utils.buildVscodeMarketplaceExtension {
-  mktplcRef = {
+  mktplcRef = base // {
     name = "debugpy";
     publisher = "ms-python";
     version = "2025.10.0";
-    hash = "sha256-NDCNiKLCU7/2VH43eTyOMBTZ3oxzA7JwCBit9+JHfmY=";
   };
 
   meta = {
@@ -16,6 +41,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     downloadPage = "https://marketplace.visualstudio.com/items?itemName=ms-python.debugpy";
     homepage = "https://github.com/Microsoft/vscode-python-debugger";
     license = lib.licenses.mit;
+    platforms = builtins.attrNames supported;
     maintainers = [ lib.maintainers.carlthome ];
   };
 }
