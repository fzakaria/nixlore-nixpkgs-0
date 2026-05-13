From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode-utils.buildVscodeExtension: fix cross-compilation
Date: Wed, 13 May 2026 11:31:20 +0000
Message-ID: <519759.patch.8378af45ea1d@nixpkgs.nixlore.dev>
In-Reply-To: <519759@nixpkgs.nixlore.dev>
References: <519759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519759/commits/8378af45ea1d67233ad82885a799cc909d63a34c
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/vscode-utils.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
index 3805fd0af1c6..b95723b7e49d 100644
--- a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
+++ b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
@@ -5,6 +5,7 @@
   writeShellScriptBin,
   fetchurl,
   vscode,
+  buildPackages,
   unzip,
   makeSetupHook,
   writeScript,
@@ -15,7 +16,7 @@ let
   unpackVsixSetupHook = makeSetupHook {
     name = "unpack-vsix-setup-hook";
     substitutions = {
-      unzip = "${unzip}/bin/unzip";
+      unzip = "${buildPackages.unzip}/bin/unzip";
     };
   } ./unpack-vsix-setup-hook.sh;
   buildVscodeExtension = lib.extendMkDerivation {
