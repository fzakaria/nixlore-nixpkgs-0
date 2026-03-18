From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rescript-language-server, vscode-extensions.chenglou92.rescript-vscode: 1.62.0 -> 1.72.0
Date: Wed, 18 Mar 2026 18:08:48 +0000
Message-ID: <501085.patch.9f4b7e319c0f@nixpkgs.nixlore.dev>
In-Reply-To: <501085@nixpkgs.nixlore.dev>
References: <501085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501085/commits/9f4b7e319c0febb5e9c4c1b95c3fc8290b3b38dd
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/chenglou92.rescript-vscode/default.nix | 4 ++--
 .../chenglou92.rescript-vscode/rescript-editor-analysis.nix  | 4 ++--
 pkgs/by-name/re/rescript-language-server/package.nix         | 5 +++--
 3 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/default.nix
index be00fdce3e53..51ed72c94f5c 100644
--- a/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/default.nix
@@ -5,7 +5,7 @@
   callPackage,
 }:
 let
-  extVersion = "1.62.0";
+  extVersion = "1.72.0";
   rescript-editor-analysis = callPackage ./rescript-editor-analysis.nix { };
 
   # Ensure the versions match
@@ -30,7 +30,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     name = "rescript-vscode";
     publisher = "chenglou92";
     inherit version;
-    hash = "sha256-yUAhysTM9FXo9ZAzrto+tnjnofIUEQAGBg3tjIainrY=";
+    hash = "sha256-2fN8bq6X1Lm9/5+wNMzL8I0bUVMFetXDWVObUJeVYbU=";
   };
 
   # For rescript-language-server
diff --git a/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/rescript-editor-analysis.nix b/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/rescript-editor-analysis.nix
index eb54c2761c67..4e697e23b3dd 100644
--- a/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/rescript-editor-analysis.nix
+++ b/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/rescript-editor-analysis.nix
@@ -7,7 +7,7 @@
 
 ocamlPackages.buildDunePackage (finalAttrs: {
   pname = "analysis";
-  version = "1.62.0";
+  version = "1.72.0";
 
   minimalOCamlVersion = "4.10";
 
@@ -15,7 +15,7 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     owner = "rescript-lang";
     repo = "rescript-vscode";
     tag = finalAttrs.version;
-    hash = "sha256-Tox5Qq0Kpqikac90sQww2cGr9RHlXnVy7GMnRA18CoA=";
+    hash = "sha256-bGCQ/HC6ItQMR0v0wLsF9pNX/Y1sBnp7E+Am0flWhGk=";
   };
 
   strictDeps = true;
diff --git a/pkgs/by-name/re/rescript-language-server/package.nix b/pkgs/by-name/re/rescript-language-server/package.nix
index 143d0ffc0211..b03be0306020 100644
--- a/pkgs/by-name/re/rescript-language-server/package.nix
+++ b/pkgs/by-name/re/rescript-language-server/package.nix
@@ -29,7 +29,8 @@ buildNpmPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/server";
 
-  npmDepsHash = "sha256-Qi41qDJ0WR0QWw7guhuz1imT51SqI7mORGjNbmZWnio";
+  npmDepsFetcherVersion = 2;
+  npmDepsHash = "sha256-BUR/gln9yyKGa05FvxOF6vIcCz8BCQWGr/fzfmOPdj0=";
 
   strictDeps = true;
   nativeBuildInputs = [ esbuild ];
@@ -39,7 +40,7 @@ buildNpmPackage (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
-    # https://github.com/rescript-lang/rescript-vscode/blob/1.62.0/package.json#L252
+    # https://github.com/rescript-lang/rescript-vscode/blob/1.72.0/package.json#L286
     esbuild src/cli.ts --bundle --sourcemap --outfile=out/cli.js --format=cjs --platform=node --loader:.node=file --minify
 
     runHook postBuild
