From: "ryota2357" <noreply@ryota2357.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-html-languageserver: fix loading TypeScript lib files
Date: Mon, 23 Nov 2026 11:25:10 +0000
Message-ID: <592083.patch.4ae2e5278bbd@nixpkgs.nixlore.dev>
In-Reply-To: <592083@nixpkgs.nixlore.dev>
References: <592083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592083/commits/4ae2e5278bbd5bf8e807e96e7682128680929b64
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/vs/vscode-html-languageserver/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vs/vscode-html-languageserver/package.nix b/pkgs/by-name/vs/vscode-html-languageserver/package.nix
index cf8690268639..c1fff3f47e7b 100644
--- a/pkgs/by-name/vs/vscode-html-languageserver/package.nix
+++ b/pkgs/by-name/vs/vscode-html-languageserver/package.nix
@@ -69,6 +69,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.pnpm_config_virtual_store_dir = "extensions/html-language-features/server/node_modules/.pnpm";
 
+  # Upstream reads TypeScript's lib .d.ts files from VS Code's extensions/node_modules
+  preBuild = ''
+    substituteInPlace extensions/html-language-features/server/src/modes/javascriptLibs.ts \
+      --replace-fail "'../../node_modules/typescript/lib'" "'node_modules/typescript/lib'"
+  '';
+
   buildPhase = ''
     runHook preBuild
 
@@ -94,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
       --frozen-lockfile
 
     mkdir -p $out/lib/node_modules/vscode-html-languageserver
-    cp -r extensions/html-language-features/server/{package.json,out,node_modules} \
+    cp -r extensions/html-language-features/server/{package.json,out,lib,node_modules} \
       $out/lib/node_modules/vscode-html-languageserver
 
     # The server loads TypeScript at runtime for JavaScript in <script>.
