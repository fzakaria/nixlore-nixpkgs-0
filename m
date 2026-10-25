From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paseo: 0.12.0 -> 0.13.0
Date: Sun, 25 Oct 2026 16:37:54 +0000
Message-ID: <578882.patch.49d8379a8cda@nixpkgs.nixlore.dev>
In-Reply-To: <578882@nixpkgs.nixlore.dev>
References: <578882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578882/commits/49d8379a8cda8df0dbf10a1707400fa5d5648fcf
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/getpaseo/paseo/blob/refs/tags/v0.13.0/CHANGELOG.md
---
 pkgs/by-name/pa/paseo/desktop.nix | 2 ++
 pkgs/by-name/pa/paseo/package.nix | 8 +++++---
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paseo/desktop.nix b/pkgs/by-name/pa/paseo/desktop.nix
index 2c69c94a0c64..b5b249d65abe 100644
--- a/pkgs/by-name/pa/paseo/desktop.nix
+++ b/pkgs/by-name/pa/paseo/desktop.nix
@@ -64,6 +64,8 @@ buildNpmPackage {
   buildPhase = ''
     runHook preBuild
 
+    npm run postinstall
+
     npm_config_build_from_source=true npm_config_nodedir=${nodejs} \
       npm rebuild node-pty --workspace @getpaseo/server
 
diff --git a/pkgs/by-name/pa/paseo/package.nix b/pkgs/by-name/pa/paseo/package.nix
index 27b86e41d7a7..59539ef20abb 100644
--- a/pkgs/by-name/pa/paseo/package.nix
+++ b/pkgs/by-name/pa/paseo/package.nix
@@ -14,7 +14,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "paseo";
-  version = "0.12.0";
+  version = "0.13.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -23,12 +23,12 @@ buildNpmPackage (finalAttrs: {
     owner = "getpaseo";
     repo = "paseo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vi1LplKz2f4bRQgJi5PFwJSih4WEv6Uh0CRfwi1oEuU=";
+    hash = "sha256-f3hXjwjenlXr8c8FmXMnz6PZ8QGyeyouJ/CtRwO8OdM=";
   };
 
   nodejs = nodejs_22;
 
-  npmDepsHash = "sha256-ObBdUmNSW+vDjzA7EbCDfZrB0nYDmcWmWe+UCoTMh/M=";
+  npmDepsHash = "sha256-DZOPOf81PkUxdD65BrfkTZhs6/DkfDWCFZ/SU+QrZbg=";
 
   npmRebuildFlags = [ "--ignore-scripts" ];
 
@@ -50,6 +50,8 @@ buildNpmPackage (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
+    npm run postinstall
+
     npm_config_build_from_source=true npm_config_nodedir=${finalAttrs.nodejs} \
       npm rebuild node-pty --workspace @getpaseo/server
 
