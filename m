From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] audiobookshelf: clean up expression
Date: Sun, 18 Oct 2026 23:16:43 +0000
Message-ID: <575784.patch.42f780861cc4@nixpkgs.nixlore.dev>
In-Reply-To: <575784@nixpkgs.nixlore.dev>
References: <575784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575784/commits/42f780861cc404c796a48df9bf9fcb8e9cb3b666
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audiobookshelf/package.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/au/audiobookshelf/package.nix b/pkgs/by-name/au/audiobookshelf/package.nix
index 137ff2ca834b..9562f7ecd51e 100644
--- a/pkgs/by-name/au/audiobookshelf/package.nix
+++ b/pkgs/by-name/au/audiobookshelf/package.nix
@@ -6,8 +6,6 @@
   nodejs_24,
   ffmpeg_8-full,
   nunicode,
-  util-linux,
-  python3,
   typescript_5,
   jq,
   nixosTests,
@@ -15,9 +13,6 @@
   routerBasePath ? "/audiobookshelf",
 }:
 
-let
-  nodejs = nodejs_24;
-in
 buildNpmPackage (finalAttrs: {
   pname = "audiobookshelf";
   version = "2.37.1";
@@ -31,11 +26,9 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsHash = "sha256-xHjZ3E1DGeb5NueP67hEX3vHH0Qlk4LTeZkMEFBhGyE=";
 
-  inherit nodejs;
+  nodejs = nodejs_24;
 
-  buildInputs = [ util-linux ];
   nativeBuildInputs = [
-    python3
     typescript_5
     jq
   ];
@@ -94,8 +87,8 @@ buildNpmPackage (finalAttrs: {
   meta = {
     homepage = "https://www.audiobookshelf.org/";
     description = "Self-hosted audiobook and podcast server";
-    changelog = "https://github.com/advplyr/audiobookshelf/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl3;
+    changelog = "https://github.com/advplyr/audiobookshelf/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       jvanbruegge
       adamcstephens
@@ -104,5 +97,9 @@ buildNpmPackage (finalAttrs: {
     ];
     platforms = lib.platforms.linux;
     mainProgram = "audiobookshelf";
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode
+    ];
   };
 })
