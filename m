From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] mpd: no with lib; in meta
Date: Sun, 03 Aug 2025 17:00:16 +0000
Message-ID: <430697.patch.922df659e154@nixpkgs.nixlore.dev>
In-Reply-To: <430697@nixpkgs.nixlore.dev>
References: <430697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430697/commits/922df659e154b3b63b26f319b20c02605af03ae6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mpd/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
index 11cc489902b0..fffb649c5970 100644
--- a/pkgs/servers/mpd/default.nix
+++ b/pkgs/servers/mpd/default.nix
@@ -273,14 +273,14 @@ let
 
       passthru.tests.nixos = nixosTests.mpd;
 
-      meta = with lib; {
+      meta = {
         description = "Flexible, powerful daemon for playing music";
         homepage = "https://www.musicpd.org/";
-        license = licenses.gpl2Only;
-        maintainers = with maintainers; [
+        license = lib.licenses.gpl2Only;
+        maintainers = with lib.maintainers; [
           tobim
         ];
-        platforms = platforms.unix;
+        platforms = lib.platforms.unix;
         mainProgram = "mpd";
 
         longDescription = ''
