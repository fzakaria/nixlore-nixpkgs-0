From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.svtplay: drop
Date: Mon, 13 Oct 2025 01:55:20 +0000
Message-ID: <451525.patch.dd4bf1f1a6ea@nixpkgs.nixlore.dev>
In-Reply-To: <451525@nixpkgs.nixlore.dev>
References: <451525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451525/commits/dd4bf1f1a6ea9e94fdf0915cffde5dc5b027d411
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been marked broken since April 2024. Dropping per RFC 180.
---
 .../video/kodi/addons/svtplay/default.nix     | 33 -------------------
 pkgs/top-level/kodi-packages.nix              |  4 +--
 2 files changed, 2 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/applications/video/kodi/addons/svtplay/default.nix

diff --git a/pkgs/applications/video/kodi/addons/svtplay/default.nix b/pkgs/applications/video/kodi/addons/svtplay/default.nix
deleted file mode 100644
index 2c6e75fe86de..000000000000
--- a/pkgs/applications/video/kodi/addons/svtplay/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  buildKodiAddon,
-  fetchFromGitHub,
-}:
-buildKodiAddon rec {
-  pname = "svtplay";
-  namespace = "plugin.video.svtplay";
-  version = "5.1.21";
-
-  src = fetchFromGitHub {
-    owner = "nilzen";
-    repo = "xbmc-" + pname;
-    rev = "v${version}";
-    sha256 = "sha256-CZtBUqFaKtMmKcpfBQp0Mb8sVvpCTkqcpfdYe41YSJs=";
-  };
-
-  meta = with lib; {
-    homepage = "https://forum.kodi.tv/showthread.php?tid=67110";
-    description = "Watch content from SVT Play";
-    longDescription = ''
-      With this addon you can stream content from SVT Play
-      (svtplay.se). The plugin fetches the video URL from the SVT
-      Play website and feeds it to the Kodi video player. HLS (m3u8)
-      is the preferred video format by the plugin.
-    '';
-    platforms = platforms.all;
-    license = licenses.gpl3Plus;
-    teams = [ teams.kodi ];
-
-    broken = true; # no release for kodi 21
-  };
-}
diff --git a/pkgs/top-level/kodi-packages.nix b/pkgs/top-level/kodi-packages.nix
index b401629cda1b..3e966b4f6a37 100644
--- a/pkgs/top-level/kodi-packages.nix
+++ b/pkgs/top-level/kodi-packages.nix
@@ -143,8 +143,6 @@ let
 
     skyvideoitalia = callPackage ../applications/video/kodi/addons/skyvideoitalia { };
 
-    svtplay = callPackage ../applications/video/kodi/addons/svtplay { };
-
     steam-controller = callPackage ../applications/video/kodi/addons/steam-controller { };
 
     steam-launcher = callPackage ../applications/video/kodi/addons/steam-launcher { };
@@ -272,4 +270,6 @@ self
     throw
       "kodi.packages.controllers has been replaced with kodi.packages.controller-topology-project - a package which contains a large number of controller profiles."
       { };
+
+  svtplay = throw "kodiPackages.svtplay has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-12
 }
