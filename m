From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epgstation: enable structured attributes
Date: Sun, 29 Nov 2026 22:38:18 +0000
Message-ID: <595261.patch.c1f3aa008231@nixpkgs.nixlore.dev>
In-Reply-To: <595261@nixpkgs.nixlore.dev>
References: <595261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595261/commits/c1f3aa008231468f0b249aa80a7ede0c82cf67e6
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move NODE_OPTIONS to env so it stays exported. Pass prune flags with
concatTo, since `$npmFlags` is only the first element of an array, and
read npmPruneFlags like npmInstallHook.
---
 pkgs/by-name/ep/epgstation/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ep/epgstation/package.nix b/pkgs/by-name/ep/epgstation/package.nix
index 09fa45ca2aa9..6107054e6e7e 100644
--- a/pkgs/by-name/ep/epgstation/package.nix
+++ b/pkgs/by-name/ep/epgstation/package.nix
@@ -40,6 +40,8 @@ buildNpmPackage rec {
   npmBuildScript = "build-server";
   npmRootPath = "/lib/node_modules/epgstation";
 
+  __structuredAttrs = true;
+
   buildInputs = [ bash ];
   nativeBuildInputs = [
     installShellFiles
@@ -60,7 +62,9 @@ buildNpmPackage rec {
     npmRootPath = "";
 
     sourceRoot = "${src.name}/client";
-    NODE_OPTIONS = "--openssl-legacy-provider";
+    env.NODE_OPTIONS = "--openssl-legacy-provider";
+
+    __structuredAttrs = true;
   };
 
   postBuild = ''
@@ -72,11 +76,9 @@ buildNpmPackage rec {
   installPhase = ''
     runHook preInstall
 
-    npm prune --omit dev --no-save \
-      $npmInstallFlags \
-      "''${npmInstallFlagsArray[@]}" \
-      $npmFlags \
-      "''${npmFlagsArray[@]}"
+    local flagsArray=()
+    concatTo flagsArray npmPruneFlags npmPruneFlagsArray npmFlags npmFlagsArray
+    npm prune --omit dev --no-save "''${flagsArray[@]}"
 
     mkdir -p $out$npmRootPath
     cp -r . $out$npmRootPath
