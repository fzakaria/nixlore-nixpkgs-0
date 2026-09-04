From: "JeanCASPAR" <55629512+JeanCASPAR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.tecosaur.latex-utilities: do not set default `texcount` path
Date: Fri, 04 Sep 2026 14:55:45 +0000
Message-ID: <559921.patch.b8cb3d291459@nixpkgs.nixlore.dev>
In-Reply-To: <559921@nixpkgs.nixlore.dev>
References: <559921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559921/commits/b8cb3d29145960bae63c65a82fbbabdd588f6166
X-GitHub-Login: JeanCASPAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/tecosaur.latex-utilities/default.nix       | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/tecosaur.latex-utilities/default.nix b/pkgs/applications/editors/vscode/extensions/tecosaur.latex-utilities/default.nix
index 61a582529ba2..6f8e7d6e7f4a 100644
--- a/pkgs/applications/editors/vscode/extensions/tecosaur.latex-utilities/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/tecosaur.latex-utilities/default.nix
@@ -14,17 +14,9 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
     hash = "sha256-GsbHzFcN56UbcaqFN9s+6u/KjUBn8tmks2ihK0pg3Ds=";
   };
 
-  nativeBuildInputs = [
-    jq
-    moreutils
-  ];
-
-  buildInputs = [ texlivePackages.texcount ];
-
   postInstall = ''
     cd "$out/$installPrefix"
     echo -n ${finalAttrs.version} > VERSION
-    jq '.contributes.configuration.properties."latex-utilities.countWord.path".default = "${texlivePackages.texcount}/bin/texcount"' package.json | sponge package.json
   '';
 
   meta = {
