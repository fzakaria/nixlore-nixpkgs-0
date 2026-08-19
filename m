From: "RungChungo" <155569880+RungChungo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bolt-launcher: Apply code review and lint
Date: Wed, 19 Aug 2026 23:59:56 +0000
Message-ID: <554527.patch.9803f69478c9@nixpkgs.nixlore.dev>
In-Reply-To: <554527@nixpkgs.nixlore.dev>
References: <554527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554527/commits/9803f69478c91116ebb02b2675524e131957c55b
X-GitHub-Login: RungChungo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Rafael Ieda <60272+iedame@users.noreply.github.com>
---
 pkgs/by-name/bo/bolt-launcher/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
index a68b71daeb34..1322f4f4c510 100644
--- a/pkgs/by-name/bo/bolt-launcher/package.nix
+++ b/pkgs/by-name/bo/bolt-launcher/package.nix
@@ -25,6 +25,7 @@
   buildFHSEnv,
   makeDesktopItem,
   copyDesktopItems,
+  nix-update-script,
   enableRS3 ? false,
 }:
 let
@@ -111,8 +112,6 @@ in
 buildFHSEnv {
   inherit (bolt) pname version;
 
-  passthru.originalSrc = bolt.src;
-
   targetPkgs =
     pkgs:
     [ bolt ]
@@ -151,15 +150,19 @@ buildFHSEnv {
     ln -s ${bolt}/share/icons/hicolor/256x256/apps/*.png $out/share/icons/hicolor/256x256/apps/
   '';
 
+  passthru = {
+    inherit (bolt) src;
+    unwrapped = bolt;
+    updateScript = nix-update-script { };
+  };
+
   runScript = "${bolt.name}";
 
   meta = {
     homepage = "https://codeberg.org/Adamcake/Bolt";
     changelog = "https://codeberg.org/Adamcake/Bolt/releases/tag/${bolt.version}";
     description = "Alternative launcher for RuneScape";
-    longDescription = ''
-      Bolt Launcher supports HDOS/RuneLite by default with an optional feature flag for RS3 (enableRS3).
-    '';
+    longDescription = "Bolt Launcher supports HDOS/RuneLite by default with an optional feature flag for RS3 (enableRS3).";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
       nezia
