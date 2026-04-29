From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vscode-utils.buildVscodeExtension: fix cross-compilation with `lib.getExe` Taken from 8378af45ea1d67233ad82885a799cc909d63a34c of https://redirect.github.com/NixOS/nixpkgs/pull/519759
Date: Wed, 29 Apr 2026 15:00:22 +0000
Message-ID: <514753.patch.53e2a4f555a1@nixpkgs.nixlore.dev>
In-Reply-To: <514753@nixpkgs.nixlore.dev>
References: <514753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514753/commits/53e2a4f555a1ddb110709e31e377c5406fdf9011
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/applications/editors/vscode/extensions/vscode-utils.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
index 82509c062747..d2d305a9e77a 100644
--- a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
+++ b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
@@ -9,7 +9,6 @@
   unzip,
   makeSetupHook,
   jq,
-  moreutils,
   vscode-extension-update-script,
 }:
 let
@@ -112,9 +111,9 @@ let
             original
             + ''
               cd "$out/$installPrefix"
-              ${lib.getExe jq} -e '
+              ${lib.getExe buildPackages.jq} -e '
                 ${jqExprs}' package.json |
-              ${lib.getExe' moreutils "sponge"} package.json
+              ${lib.getExe' buildPackages.moreutils "sponge"} package.json
             '';
       };
   };
