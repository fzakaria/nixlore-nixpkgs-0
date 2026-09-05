From: "ryota2357" <noreply@ryota2357.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-css-languageserver: 1.105.0 -> 1.136.1
Date: Sat, 05 Sep 2026 02:02:38 +0000
Message-ID: <560079.patch.56e66903aa4f@nixpkgs.nixlore.dev>
In-Reply-To: <560079@nixpkgs.nixlore.dev>
References: <560079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560079/commits/56e66903aa4f5bf8e64a1450b4ec59fb31e4d68e
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 .../vs/vscode-css-languageserver/package.nix    | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/vs/vscode-css-languageserver/package.nix b/pkgs/by-name/vs/vscode-css-languageserver/package.nix
index b141c0355428..db88ec9ba57d 100644
--- a/pkgs/by-name/vs/vscode-css-languageserver/package.nix
+++ b/pkgs/by-name/vs/vscode-css-languageserver/package.nix
@@ -9,18 +9,20 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "vscode-css-languageserver";
-  version = "1.105.0";
+  version = "1.136.1";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "vscode";
     tag = finalAttrs.version;
-    hash = "sha256-t3S8PHxuwz1DxJ+FPJkRCyaPm4tPW/fHKj3aiIaTuls=";
+    hash = "sha256-Y6FRttdpn353w/ykJbaE+NjM1NfXQewl9Fgux7m10lk=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/extensions/css-language-features/server";
 
-  npmDepsHash = "sha256-duYwm1Hf9oLyu0gapdEGbXqdwFV4svkX2tGhvyoZ5Lo=";
+  npmDepsHash = "sha256-12WHnmL68AmlZTIvghnBSsKn4zRLJaTtufkwdSbLRQE=";
+
+  __structuredAttrs = true;
 
   nativeBuildInputs = [
     makeBinaryWrapper
@@ -29,14 +31,19 @@ buildNpmPackage (finalAttrs: {
 
   buildPhase = ''
     runHook preBuild
-    tsc -p .
+
+    tsc -p . \
+      --typeRoots ./node_modules/@types \
+      --module nodenext \
+      --moduleResolution nodenext
+
     runHook postBuild
   '';
 
   dontNpmBuild = true;
 
   postInstall = ''
-    makeBinaryWrapper ${nodejs}/bin/node $out/bin/vscode-css-languageserver \
+    makeBinaryWrapper ${lib.getExe nodejs} $out/bin/vscode-css-languageserver \
       --add-flags $out/lib/node_modules/vscode-css-languageserver/out/node/cssServerMain.js
     ln -s $out/bin/vscode-css-languageserver $out/bin/vscode-css-language-server
   '';
