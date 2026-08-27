From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] vscode-extensions.sourcegraph.amp: remove
Date: Thu, 27 Aug 2026 10:25:08 +0000
Message-ID: <557003.patch.cab82d1604cc@nixpkgs.nixlore.dev>
In-Reply-To: <557003@nixpkgs.nixlore.dev>
References: <557003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557003/commits/cab82d1604ccbed925006e38cbe403a0c9e1a015
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extension discontinued.

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 .../editors/vscode/extensions/default.nix     |  2 --
 .../extensions/sourcegraph.amp/default.nix    | 21 -------------------
 2 files changed, 23 deletions(-)
 delete mode 100644 pkgs/applications/editors/vscode/extensions/sourcegraph.amp/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index c3cb299341e6..f6c30e3a17da 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4443,8 +4443,6 @@ let
         meta.license = lib.licenses.lgpl3Only;
       };
 
-      sourcegraph.amp = callPackage ./sourcegraph.amp { };
-
       sourcery.sourcery = callPackage ./sourcery.sourcery { };
 
       spywhere.guides = buildVscodeMarketplaceExtension {
diff --git a/pkgs/applications/editors/vscode/extensions/sourcegraph.amp/default.nix b/pkgs/applications/editors/vscode/extensions/sourcegraph.amp/default.nix
deleted file mode 100644
index 5d1ae78fcfbd..000000000000
--- a/pkgs/applications/editors/vscode/extensions/sourcegraph.amp/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{
-  lib,
-  vscode-utils,
-}:
-
-vscode-utils.buildVscodeMarketplaceExtension {
-  mktplcRef = {
-    publisher = "sourcegraph";
-    name = "amp";
-    version = "0.0.1772799397";
-    hash = "sha256-O3OnTWazDpdxSQuQo6VS0O8OsfK4WoPMs2w1LCV9Nyc=";
-  };
-
-  meta = {
-    description = "Amp is a frontier coding agent for your editor and terminal, built by Sourcegraph.";
-    downloadPage = "https://marketplace.visualstudio.com/items?itemName=sourcegraph.amp";
-    homepage = "https://ampcode.com/";
-    license = lib.licenses.unfree;
-    maintainers = [ lib.maintainers.katexochen ];
-  };
-}
