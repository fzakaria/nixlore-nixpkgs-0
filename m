From: "karlz" <karl.zschiebsch@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.redhat.vscode-xml: add linux arm and metadata
Date: Thu, 26 Nov 2026 14:54:49 +0000
Message-ID: <593672.patch.1ff2971f6c14@nixpkgs.nixlore.dev>
In-Reply-To: <593672@nixpkgs.nixlore.dev>
References: <593672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593672/commits/1ff2971f6c14794586f820ef36291c9f64d318f1
X-GitHub-Login: Kiyotoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/redhat.vscode-xml/default.nix    | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/redhat.vscode-xml/default.nix b/pkgs/applications/editors/vscode/extensions/redhat.vscode-xml/default.nix
index 1df127e0fd59..36d9efb85f29 100644
--- a/pkgs/applications/editors/vscode/extensions/redhat.vscode-xml/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/redhat.vscode-xml/default.nix
@@ -13,6 +13,10 @@ vscode-utils.buildVscodeMarketplaceExtension {
           arch = "linux-x64";
           hash = "sha256-cP/oFn19CZ/G3kjdHNZGqXvoDE1qUtg6xrg/2MO14Lo=";
         };
+        "aarch64-linux" = {
+          arch = "linux-arm64";
+          hash = "sha256-o3u7wu04JL1ezyYn7tleuXXqLQbFKLjygiZTA5rv92U=";
+        };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
           hash = "sha256-XYdwVoDqK+88ZYUm6APyamFNx6XlYjy0R4CIhSMuRmU=";
@@ -34,9 +38,15 @@ vscode-utils.buildVscodeMarketplaceExtension {
   };
 
   meta = {
+    changelog = "https://marketplace.visualstudio.com/items/redhat.vscode-xml/changelog";
+    description = "XML Language Support by Red Hat";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=redhat.vscode-xml";
+    homepage = "https://github.com/redhat-developer/vscode-xml";
+    maintainers = [ lib.maintainers.kiyotoko ];
     license = lib.licenses.epl20;
     platforms = [
       "x86_64-linux"
+      "aarch64-linux"
       "aarch64-darwin"
     ];
   };
