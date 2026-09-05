From: "ryota2357" <noreply@ryota2357.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-json-languageserver: 1.3.4 -> 1.136.1
Date: Sat, 05 Sep 2026 02:17:10 +0000
Message-ID: <560086.patch.f142a6c9b9aa@nixpkgs.nixlore.dev>
In-Reply-To: <560086@nixpkgs.nixlore.dev>
References: <560086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560086/commits/f142a6c9b9aacf18774fddee4996af69f8627d1c
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch versioning to track the VS Code release instead of the stagnant
npm package version.

Assisted-by: Claude Code (Claude Opus 5)
---
 .../vs/vscode-json-languageserver/package.nix | 29 +++++++++++++++----
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/vs/vscode-json-languageserver/package.nix b/pkgs/by-name/vs/vscode-json-languageserver/package.nix
index 1a524fdc3188..97b58d986daf 100644
--- a/pkgs/by-name/vs/vscode-json-languageserver/package.nix
+++ b/pkgs/by-name/vs/vscode-json-languageserver/package.nix
@@ -2,35 +2,52 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  makeBinaryWrapper,
+  nodejs,
   typescript,
 }:
 
 buildNpmPackage (finalAttrs: {
   pname = "vscode-json-languageserver";
-  version = "1.3.4";
+  version = "1.136.1";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "vscode";
-    tag = "1.101.2";
-    hash = "sha256-wdI6VlJ4WoSNnwgkb6dkVYcq/P/yzflv5mE9PuYBVx4=";
+    tag = finalAttrs.version;
+    hash = "sha256-Y6FRttdpn353w/ykJbaE+NjM1NfXQewl9Fgux7m10lk=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/extensions/json-language-features/server";
 
-  npmDepsHash = "sha256-akQukdYTe6um4xo+7T3wHxx+WrXfKYl5a1qwmqX72HQ=";
+  npmDepsHash = "sha256-kVZ7pnC/3m0I1jwuN3Ad6carWpj+O7IYnRZ3cx5W00g=";
 
-  nativeBuildInputs = [ typescript ];
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    typescript
+  ];
 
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
 
+  # Upstream's bin script still uses require() in a "type": "module" package.
   postInstall = ''
+    rm $out/bin/vscode-json-languageserver
+    makeBinaryWrapper ${lib.getExe nodejs} $out/bin/vscode-json-languageserver \
+      --add-flags $out/lib/node_modules/vscode-json-languageserver/out/node/jsonServerMain.js
+
     ln -s $out/bin/vscode-json-languageserver $out/bin/vscode-json-language-server
   '';
 
