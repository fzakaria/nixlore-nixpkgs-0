From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.dbaeumer.vscode-eslint: 3.0.13 -> 3.0.15
Date: Tue, 29 Jul 2025 13:30:38 +0000
Message-ID: <429351.patch.5b0c037b12fa@nixpkgs.nixlore.dev>
In-Reply-To: <429351@nixpkgs.nixlore.dev>
References: <429351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429351/commits/5b0c037b12fa8cd42b10328735362772066f23c0
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also remove the obsolete code similar to https://github.com/NixOS/nixpkgs/pull/429239
---
 .../dbaeumer.vscode-eslint/default.nix        | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/dbaeumer.vscode-eslint/default.nix b/pkgs/applications/editors/vscode/extensions/dbaeumer.vscode-eslint/default.nix
index 1e4a7d7069a1..f491c138677b 100644
--- a/pkgs/applications/editors/vscode/extensions/dbaeumer.vscode-eslint/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/dbaeumer.vscode-eslint/default.nix
@@ -1,31 +1,16 @@
 {
-  jq,
   lib,
-  moreutils,
   vscode-utils,
-  eslint,
 }:
 
 vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "vscode-eslint";
     publisher = "dbaeumer";
-    version = "3.0.13";
-    hash = "sha256-l5VvhQPxPaQsPhXUbFW2yGJjaqnNvijn4QkXPjf1WXo=";
+    version = "3.0.15";
+    hash = "sha256-oeudNCBrHO3yvw3FrFA4EZk1yODcRRfF/y3U5tdEz4I=";
   };
 
-  nativeBuildInputs = [
-    jq
-    moreutils
-  ];
-
-  buildInputs = [ eslint ];
-
-  postInstall = ''
-    cd "$out/$installPrefix"
-    jq '.contributes.configuration.properties."eslint.nodePath".default = "${eslint}/lib/node_modules"' package.json | sponge package.json
-  '';
-
   meta = {
     changelog = "https://marketplace.visualstudio.com/items/dbaeumer.vscode-eslint/changelog";
     description = "Integrates ESLint JavaScript into VS Code";
