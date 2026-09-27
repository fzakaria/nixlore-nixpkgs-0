From: "gamebeaker" <play4freenew@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinymediamanager: 5.3.2 -> 5.3.3 add nix-update-script
Date: Sun, 27 Sep 2026 15:00:25 +0000
Message-ID: <567531.patch.36c51e902524@nixpkgs.nixlore.dev>
In-Reply-To: <567531@nixpkgs.nixlore.dev>
References: <567531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567531/commits/36c51e9025247494d7560e6ba2d891db2a3d3c97
X-GitHub-Login: gamebeaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinymediamanager/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tinymediamanager/package.nix b/pkgs/by-name/ti/tinymediamanager/package.nix
index 78f6f47fda5a..950f0495d2be 100644
--- a/pkgs/by-name/ti/tinymediamanager/package.nix
+++ b/pkgs/by-name/ti/tinymediamanager/package.nix
@@ -21,6 +21,7 @@
   makeDesktopItem,
   makeWrapper,
   maven,
+  nix-update-script,
   pipewire,
   yt-dlp,
   zenity,
@@ -47,15 +48,15 @@ let
 in
 maven.buildMavenPackage rec {
   pname = "tinyMediaManager";
-  version = "5.3.2";
+  version = "5.3.3";
 
-  mvnHash = "sha256-1JRA/5bXR/SpVpYBkqTT5RjQTNRzkhxgRoNSWr0O1fg=";
+  mvnHash = "sha256-pLySrUiZz55ZpTn2JABtnFjoVa1iUlLN7oDeaIg9O8s=";
 
   src = fetchFromGitLab {
     owner = "tinyMediaManager";
     repo = "tinyMediaManager";
     tag = "tinyMediaManager-${version}";
-    hash = "sha256-t6QcETlKFkahEzE4oY2InKZkvo7YToaV02ZUCvqT0Uw=";
+    hash = "sha256-Z6UAhfJdDy9nfk4R+JBpQfeSTMQZWX4Shhtnaf2Q578=";
   };
 
   # remove other builds from pom.xml to speed up build
@@ -153,6 +154,8 @@ maven.buildMavenPackage rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Media management tool";
     homepage = "https://www.tinymediamanager.org/";
