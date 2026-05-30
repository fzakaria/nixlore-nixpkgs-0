From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] teams-for-linux: factor out electron pin
Date: Sat, 30 May 2026 18:17:14 +0000
Message-ID: <526058.patch.bee01c5707d8@nixpkgs.nixlore.dev>
In-Reply-To: <526058@nixpkgs.nixlore.dev>
References: <526058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526058/commits/bee01c5707d828ee966cc66cf1c7c8e9faeafd12
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c9c32344ae6db87bf26a494db3a9c7be1b48980a)
---
 pkgs/by-name/te/teams-for-linux/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/teams-for-linux/package.nix b/pkgs/by-name/te/teams-for-linux/package.nix
index d412e0435433..bcd9728178fc 100644
--- a/pkgs/by-name/te/teams-for-linux/package.nix
+++ b/pkgs/by-name/te/teams-for-linux/package.nix
@@ -13,6 +13,9 @@
   which,
 }:
 
+let
+  electron = electron_41;
+in
 buildNpmPackage rec {
   pname = "teams-for-linux";
   version = "2.10.0";
@@ -46,7 +49,7 @@ buildNpmPackage rec {
     runHook preBuild
 
     electron_dist="$(mktemp -d)"
-    cp -r ${electron_41.dist}/. "$electron_dist"
+    cp -r ${electron.dist}/. "$electron_dist"
     chmod -R u+w "$electron_dist"
 
     npm exec electron-builder -- \
@@ -54,7 +57,7 @@ buildNpmPackage rec {
         -c.npmRebuild=true \
         -c.asarUnpack="**/*.node" \
         -c.electronDist="$electron_dist" \
-        -c.electronVersion=${electron_41.version} \
+        -c.electronVersion=${electron.version} \
         -c.mac.identity=null
 
     runHook postBuild
@@ -76,7 +79,7 @@ buildNpmPackage rec {
     popd
 
     # Linux needs 'aplay' for notification sounds
-    makeWrapper '${lib.getExe electron_41}' "$out/bin/teams-for-linux" \
+    makeWrapper '${lib.getExe electron}' "$out/bin/teams-for-linux" \
       --prefix PATH : ${
         lib.makeBinPath [
           alsa-utils
