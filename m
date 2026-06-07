From: "Myzel394" <github.7a2op@simplelogin.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] navidrome: Rename buildNavidromePlugin to buildNavidromeGoPlugin
Date: Sun, 07 Jun 2026 10:22:45 +0000
Message-ID: <529095.patch.bd3fdf03c222@nixpkgs.nixlore.dev>
In-Reply-To: <529095@nixpkgs.nixlore.dev>
References: <529095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529095/commits/bd3fdf03c222973ff915c585c5b0f04e2684edfe
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/navidrome/plugins/apple-music/package.nix     | 4 ++--
 .../na/navidrome/plugins/discord-rich-presence/package.nix    | 4 ++--
 .../navidrome/plugins/listenbrainz-daily-playlist/package.nix | 4 ++--
 pkgs/top-level/all-packages.nix                               | 2 +-
 4 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/na/navidrome/plugins/apple-music/package.nix b/pkgs/by-name/na/navidrome/plugins/apple-music/package.nix
index 0796270459da..bff55025f870 100644
--- a/pkgs/by-name/na/navidrome/plugins/apple-music/package.nix
+++ b/pkgs/by-name/na/navidrome/plugins/apple-music/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
   pkgs,
-  buildNavidromePlugin,
+  buildNavidromeGoPlugin,
 }:
 
-buildNavidromePlugin rec {
+buildNavidromeGoPlugin rec {
   pname = "apple-music-plugin";
   version = "0.2.0";
 
diff --git a/pkgs/by-name/na/navidrome/plugins/discord-rich-presence/package.nix b/pkgs/by-name/na/navidrome/plugins/discord-rich-presence/package.nix
index 07ebe9440af5..5aa2d3d5745b 100644
--- a/pkgs/by-name/na/navidrome/plugins/discord-rich-presence/package.nix
+++ b/pkgs/by-name/na/navidrome/plugins/discord-rich-presence/package.nix
@@ -1,9 +1,9 @@
 {
   lib,
   pkgs,
-  buildNavidromePlugin,
+  buildNavidromeGoPlugin,
 }:
-buildNavidromePlugin rec {
+buildNavidromeGoPlugin rec {
   pname = "discord-rich-presence-plugin";
   version = "1.0.0";
 
diff --git a/pkgs/by-name/na/navidrome/plugins/listenbrainz-daily-playlist/package.nix b/pkgs/by-name/na/navidrome/plugins/listenbrainz-daily-playlist/package.nix
index ae2fc72d2e33..43c8b0bf6c26 100644
--- a/pkgs/by-name/na/navidrome/plugins/listenbrainz-daily-playlist/package.nix
+++ b/pkgs/by-name/na/navidrome/plugins/listenbrainz-daily-playlist/package.nix
@@ -1,9 +1,9 @@
 {
   lib,
   pkgs,
-  buildNavidromePlugin,
+  buildNavidromeGoPlugin,
 }:
-buildNavidromePlugin rec {
+buildNavidromeGoPlugin rec {
   pname = "listenbrainz-daily-playlist";
   version = "5.0.2";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f918116c6fa..a2ba53fd378b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2547,7 +2547,7 @@ with pkgs;
 
   nanoemoji = with python3Packages; toPythonApplication nanoemoji;
 
-  buildNavidromePlugin = callPackage ../by-name/na/navidrome/plugins/build-plugin.nix { };
+  buildNavidromeGoPlugin = callPackage ../by-name/na/navidrome/plugins/build-plugin.nix { };
   navidromePlugins = recurseIntoAttrs (
     lib.makeExtensible (
       self:
