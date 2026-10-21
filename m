From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] audiobookshelf: use nodejs-slim at runtime
Date: Wed, 21 Oct 2026 06:58:44 +0000
Message-ID: <576710.patch.5b135e448167@nixpkgs.nixlore.dev>
In-Reply-To: <576710@nixpkgs.nixlore.dev>
References: <576710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576710/commits/5b135e44816713193a6003cca66fe778dc9a50d5
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audiobookshelf/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/audiobookshelf/package.nix b/pkgs/by-name/au/audiobookshelf/package.nix
index 6768adcf4bf3..2fdcb7c105ab 100644
--- a/pkgs/by-name/au/audiobookshelf/package.nix
+++ b/pkgs/by-name/au/audiobookshelf/package.nix
@@ -2,8 +2,10 @@
   lib,
   fetchFromGitHub,
   buildNpmPackage,
+  buildPackages,
   callPackage,
   nodejs_24,
+  nodejs-slim_24,
   ffmpeg_8-headless,
   nunicode,
   sqlite,
@@ -34,7 +36,12 @@ buildNpmPackage (finalAttrs: {
     jq
   ];
 
-  buildInputs = [ sqlite ];
+  buildInputs = [
+    nodejs-slim_24
+    sqlite
+  ];
+
+  inherit (buildPackages.npmHooks.override { nodejs = nodejs-slim_24; }) npmInstallHook;
 
   npmInstallFlags = [
     "--omit=dev"
@@ -77,6 +84,8 @@ buildNpmPackage (finalAttrs: {
     shopt -s globstar
     rm node_modules/**/*.{map,ts,mts,cts}
     shopt -u globstar
+
+    patchShebangs --host --update node_modules
   '';
 
   installPhase = ''
@@ -94,6 +103,8 @@ buildNpmPackage (finalAttrs: {
     runHook postInstall
   '';
 
+  disallowedReferences = [ finalAttrs.nodejs ];
+
   passthru = {
     client = callPackage ./client.nix {
       inherit (finalAttrs) src version nodejs;
