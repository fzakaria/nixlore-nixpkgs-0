From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etlegacy: remove symlinks
Date: Tue, 30 Sep 2025 19:50:11 +0000
Message-ID: <447567.patch.22b16b7a6178@nixpkgs.nixlore.dev>
In-Reply-To: <447567@nixpkgs.nixlore.dev>
References: <447567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447567/commits/22b16b7a61784dc4050482a535bfa733094bcaf0
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will facilitate the installation of both 32 and 64bits version of the game
---
 pkgs/by-name/et/etlegacy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/et/etlegacy/package.nix b/pkgs/by-name/et/etlegacy/package.nix
index 82831ad81481..ac9927f3b810 100644
--- a/pkgs/by-name/et/etlegacy/package.nix
+++ b/pkgs/by-name/et/etlegacy/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   symlinkJoin,
   etlegacy-assets,
   etlegacy-unwrapped,
@@ -9,6 +10,7 @@
 symlinkJoin {
   name = "etlegacy";
   version = "2.83.2";
+
   paths = [
     etlegacy-assets
     etlegacy-unwrapped
@@ -23,8 +25,6 @@ symlinkJoin {
       --add-flags "+set fs_basepath ${placeholder "out"}/lib/etlegacy"
     wrapProgram $out/bin/etlded.* \
       --add-flags "+set fs_basepath ${placeholder "out"}/lib/etlegacy"
-    makeWrapper $out/bin/etl.* $out/bin/etl
-    makeWrapper $out/bin/etlded.* $out/bin/etlded
   '';
 
   meta = {
@@ -39,7 +39,7 @@ symlinkJoin {
       for the popular online FPS game Wolfenstein: Enemy Territory - whose
       gameplay is still considered unmatched by many, despite its great age.
     '';
-    mainProgram = "etl";
+    mainProgram = "etl." + (if stdenv.hostPlatform.isi686 then "i386" else "x86_64");
     maintainers = with lib.maintainers; [
       ashleyghooper
     ];
