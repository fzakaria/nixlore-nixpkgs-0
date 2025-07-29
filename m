From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.esbenp.prettier-vscode: don't block local module
Date: Tue, 29 Jul 2025 01:46:25 +0000
Message-ID: <429239.patch.eb25dc645fcc@nixpkgs.nixlore.dev>
In-Reply-To: <429239@nixpkgs.nixlore.dev>
References: <429239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429239/commits/eb25dc645fccbbfe8f7be843a80c29b906bd551b
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/esbenp.prettier-vscode/default.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/esbenp.prettier-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/esbenp.prettier-vscode/default.nix
index 5272f895e38f..50a8fe24498a 100644
--- a/pkgs/applications/editors/vscode/extensions/esbenp.prettier-vscode/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/esbenp.prettier-vscode/default.nix
@@ -1,8 +1,5 @@
 {
-  jq,
   lib,
-  moreutils,
-  prettier,
   vscode-utils,
 }:
 
@@ -14,18 +11,6 @@ vscode-utils.buildVscodeMarketplaceExtension {
     hash = "sha256-pNjkJhof19cuK0PsXJ/Q/Zb2H7eoIkfXJMLZJ4lDn7k=";
   };
 
-  nativeBuildInputs = [
-    jq
-    moreutils
-  ];
-
-  buildInputs = [ prettier ];
-
-  postInstall = ''
-    cd "$out/$installPrefix"
-    jq '.contributes.configuration.properties."prettier.prettierPath".default = "${prettier}"' package.json | sponge package.json
-  '';
-
   meta = {
     changelog = "https://marketplace.visualstudio.com/items/esbenp.prettier-vscode/changelog";
     description = "Code formatter using prettier";
