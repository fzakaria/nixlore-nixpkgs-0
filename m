From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: 2.15.0 -> 2.19.5
Date: Fri, 08 May 2026 22:27:52 +0000
Message-ID: <517583.c4410316142@nixpkgs.nixlore.dev>
In-Reply-To: <517583@nixpkgs.nixlore.dev>
References: <517583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517583#issuecomment-4410316142
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First bad upstream commit: https://github.com/n8n-io/n8n/commit/efc474cc01a7cc0c4bd3bf0afceb627f8237c26e

This can fix the problem:
```diff
diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
index 09777e7353b7..3b3ace52ce4f 100644
--- a/pkgs/by-name/n8/n8n/package.nix
+++ b/pkgs/by-name/n8/n8n/package.nix
@@ -14,6 +14,7 @@
   libkrb5,
   libmongocrypt,
   libpq,
+  dart-sass,
   makeWrapper,
 }:
 let
@@ -47,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3 # required to build sqlite3 bindings
     node-gyp # required to build sqlite3 bindings
     makeWrapper
+    dart-sass
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin [
     cctools
@@ -63,6 +65,10 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
+    # Force sass-embedded npm package to use our dart-sass instead of bundled binaries
+    substituteInPlace node_modules/sass-embedded/dist/lib/src/compiler-path.js \
+      --replace-fail 'compilerCommand = (() => {' 'compilerCommand = (() => { return ["${lib.getExe dart-sass}"];'
+
     pushd node_modules/sqlite3
     node-gyp rebuild
     popd
```
