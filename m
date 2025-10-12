From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.prince781.vala: fix vala language server path
Date: Sun, 12 Oct 2025 08:53:25 +0000
Message-ID: <451273.patch.23dbe27a4422@nixpkgs.nixlore.dev>
In-Reply-To: <451273@nixpkgs.nixlore.dev>
References: <451273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451273/commits/23dbe27a44220fd3399c47bdbd83401c7e203f06
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/prince781.vala/default.nix       | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/prince781.vala/default.nix b/pkgs/applications/editors/vscode/extensions/prince781.vala/default.nix
index f59d515ff568..3e503d521bac 100644
--- a/pkgs/applications/editors/vscode/extensions/prince781.vala/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/prince781.vala/default.nix
@@ -2,6 +2,8 @@
   lib,
   vala-language-server,
   vscode-utils,
+  jq,
+  moreutils,
 }:
 
 vscode-utils.buildVscodeMarketplaceExtension {
@@ -13,9 +15,15 @@ vscode-utils.buildVscodeMarketplaceExtension {
   };
 
   nativeBuildInputs = [
-    vala-language-server
+    jq
+    moreutils
   ];
 
+  postInstall = ''
+    cd "$out/$installPrefix"
+    jq '.contributes.configuration.properties."vala.languageServerPath".default = "${lib.getExe vala-language-server}"' package.json | sponge package.json
+  '';
+
   meta = {
     changelog = "https://marketplace.visualstudio.com/items/prince781.vala/changelog";
     description = "Syntax highlighting and language support for the Vala / Genie languages";
