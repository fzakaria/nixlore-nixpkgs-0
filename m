From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vscode-extensions.{hashicorp.terraform,kamadorueda.alejandra,reditorsupport.r}: fix cross-compilation with `lib.getExe` Taken from bd36a617cbbb8e03342a322bbcca3490f26b2481 of https://redirect.github.com/NixOS/nixpkgs/pull/519759
Date: Wed, 29 Apr 2026 15:00:23 +0000
Message-ID: <514753.patch.31136e67ca96@nixpkgs.nixlore.dev>
In-Reply-To: <514753@nixpkgs.nixlore.dev>
References: <514753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514753/commits/31136e67ca963ee67dd8e6997df0c3d5758242ac
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 .../vscode/extensions/hashicorp.terraform/default.nix      | 5 ++---
 .../vscode/extensions/kamadorueda.alejandra/default.nix    | 7 +++----
 .../editors/vscode/extensions/reditorsupport.r/default.nix | 7 +++----
 3 files changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/hashicorp.terraform/default.nix b/pkgs/applications/editors/vscode/extensions/hashicorp.terraform/default.nix
index d2d5e0995972..f38cf7e09b9f 100644
--- a/pkgs/applications/editors/vscode/extensions/hashicorp.terraform/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/hashicorp.terraform/default.nix
@@ -1,8 +1,7 @@
 {
   lib,
   vscode-utils,
-  jq,
-  moreutils,
+  buildPackages,
   terraform-ls,
   vscode-extension-update-script,
 }:
@@ -17,7 +16,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
 
   postInstall = ''
     cd "$out/$installPrefix"
-    ${lib.getExe jq} '.contributes.configuration[0].properties."terraform.languageServer.path".default = "${terraform-ls}/bin/terraform-ls"' package.json | ${lib.getExe' moreutils "sponge"} package.json
+    ${lib.getExe buildPackages.jq} '.contributes.configuration[0].properties."terraform.languageServer.path".default = "${terraform-ls}/bin/terraform-ls"' package.json | ${lib.getExe' buildPackages.moreutils "sponge"} package.json
   '';
 
   passthru.updateScript = vscode-extension-update-script {
diff --git a/pkgs/applications/editors/vscode/extensions/kamadorueda.alejandra/default.nix b/pkgs/applications/editors/vscode/extensions/kamadorueda.alejandra/default.nix
index fc1823c74bc6..70d4b5ada4e1 100644
--- a/pkgs/applications/editors/vscode/extensions/kamadorueda.alejandra/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/kamadorueda.alejandra/default.nix
@@ -2,8 +2,7 @@
   alejandra,
   lib,
   vscode-utils,
-  jq,
-  moreutils,
+  buildPackages,
 }:
 
 vscode-utils.buildVscodeMarketplaceExtension {
@@ -16,10 +15,10 @@ vscode-utils.buildVscodeMarketplaceExtension {
   defaultConfig."alejandra.program" = alejandra;
   postInstall = ''
     cd "$out/$installPrefix"
-    ${lib.getExe jq} -e '
+    ${lib.getExe buildPackages.jq} -e '
       .contributes.configurationDefaults."alejandra.program" =
         "${lib.getExe alejandra}"
-    ' package.json | ${lib.getExe' moreutils "sponge"} package.json
+    ' package.json | ${lib.getExe' buildPackages.moreutils "sponge"} package.json
   '';
   meta = {
     description = "Uncompromising Nix Code Formatter";
diff --git a/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix b/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix
index c75f1df07be6..6639cdb3cfe0 100644
--- a/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix
@@ -5,8 +5,7 @@
   R,
   radian,
   rPackages,
-  jq,
-  moreutils,
+  buildPackages,
 }:
 
 vscode-utils.buildVscodeMarketplaceExtension {
@@ -24,10 +23,10 @@ vscode-utils.buildVscodeMarketplaceExtension {
   };
   postInstall = ''
     cd "$out/$installPrefix"
-    ${lib.getExe jq} -e '
+    ${lib.getExe buildPackages.jq} -e '
       .contributes.configuration.properties."r.libPaths".default =
         [ "${languageserver}/library" ]
-    ' package.json | ${lib.getExe' moreutils "sponge"} package.json
+    ' package.json | ${lib.getExe' buildPackages.moreutils "sponge"} package.json
   '';
   meta = {
     changelog = "https://marketplace.visualstudio.com/items/REditorSupport.r/changelog";
