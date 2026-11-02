From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellystat: update to nodejs_24
Date: Mon, 02 Nov 2026 06:16:18 +0000
Message-ID: <582102.patch.1820c2c61f51@nixpkgs.nixlore.dev>
In-Reply-To: <582102@nixpkgs.nixlore.dev>
References: <582102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582102/commits/1820c2c61f518fb3d970d1448b9f2e589fd33cd5
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellystat/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/je/jellystat/package.nix b/pkgs/by-name/je/jellystat/package.nix
index 1f8057856e8e..dddf283f65f7 100644
--- a/pkgs/by-name/je/jellystat/package.nix
+++ b/pkgs/by-name/je/jellystat/package.nix
@@ -3,7 +3,7 @@
   buildNpmPackage,
   fetchFromGitHub,
   makeWrapper,
-  nodejs_22,
+  nodejs_24,
   nix-update-script,
 }:
 buildNpmPackage (finalAttrs: {
@@ -29,10 +29,9 @@ buildNpmPackage (finalAttrs: {
 
   makeCacheWritable = true;
 
-  nodejs = nodejs_22;
+  nodejs = nodejs_24;
 
   npmPackFlags = [ "--ignore-scripts" ];
-  npmFlags = [ "--legacy-peer-deps" ];
 
   env.NODE_OPTIONS = "--openssl-legacy-provider";
 
@@ -49,7 +48,7 @@ buildNpmPackage (finalAttrs: {
     mkdir -p $out/share/jellystat $out/bin
     cp -r . $out/share/jellystat/
 
-    makeWrapper ${nodejs_22}/bin/node $out/bin/jellystat \
+    makeWrapper ${nodejs_24}/bin/node $out/bin/jellystat \
       --chdir $out/share/jellystat \
       --add-flags $out/share/jellystat/backend/server.js
 
