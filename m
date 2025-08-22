From: "kivuno" <kivuno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] youtube-music: remove with lib
Date: Fri, 22 Aug 2025 13:09:04 +0000
Message-ID: <435879.patch.8586b9b7b4f4@nixpkgs.nixlore.dev>
In-Reply-To: <435879@nixpkgs.nixlore.dev>
References: <435879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435879/commits/8586b9b7b4f4e29ddb78919041e0f3bdf9ef370a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/youtube-music/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/youtube-music/default.nix b/pkgs/applications/audio/youtube-music/default.nix
index fd747fb36438..bb1099f554ee 100644
--- a/pkgs/applications/audio/youtube-music/default.nix
+++ b/pkgs/applications/audio/youtube-music/default.nix
@@ -100,14 +100,14 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Electron wrapper around YouTube Music";
     homepage = "https://th-ch.github.io/youtube-music/";
     changelog = "https://github.com/th-ch/youtube-music/blob/master/changelog.md#${
       lib.replaceStrings [ "." ] [ "" ] finalAttrs.src.tag
     }";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       aacebedo
       SuperSandro2000
     ];
