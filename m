From: "Etienne Robert" <etiennerobert33@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankama-launcher: 3.14.14 -> 3.15.5
Date: Wed, 09 Sep 2026 19:27:21 +0000
Message-ID: <561705.patch.91f22e86b081@nixpkgs.nixlore.dev>
In-Reply-To: <561705@nixpkgs.nixlore.dev>
References: <561705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561705/commits/91f22e86b081edf349bf2f298c4be6c650201d2a
X-GitHub-Login: etrobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ankama now serves 3.15.5, so 3.14.14 finds a newer release on startup and
tries to self-update by rewriting $APPIMAGE, which does not exist when the
AppImage is run extracted from the store. It fails with "APPIMAGE env is
not defined" and puts up a blocking "An anomaly has occurred. The Launcher
needs to be restarted." modal over the UI.

The Wayback Machine archives the download URL again, so this takes a new
snapshot as the package comment describes.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/an/ankama-launcher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ankama-launcher/package.nix b/pkgs/by-name/an/ankama-launcher/package.nix
index c0791db9e72e..5b6e0d5aefce 100644
--- a/pkgs/by-name/an/ankama-launcher/package.nix
+++ b/pkgs/by-name/an/ankama-launcher/package.nix
@@ -5,15 +5,15 @@
 }:
 let
   pname = "ankama-launcher";
-  version = "3.14.14";
+  version = "3.15.5";
 
   # The original URL for the launcher is:
   # https://launcher.cdn.ankama.com/installers/production/Ankama%20Launcher-Setup-x86_64.AppImage
   # As it does not encode the version, we use the wayback machine (web.archive.org) to get a fixed URL.
   # To update the client, head to web.archive.org and create a new snapshot of the download page.
   src = fetchurl {
-    url = "https://web.archive.org/web/20260605015300/https://launcher.cdn.ankama.com/installers/production/Ankama%20Launcher-Setup-x86_64.AppImage";
-    hash = "sha256-9w1ho9DZvDHXQbXjpMY1wnWDwYlMKO1igrJcCahQkVQ=";
+    url = "https://web.archive.org/web/20260909143802/https://launcher.cdn.ankama.com/installers/production/Ankama%20Launcher-Setup-x86_64.AppImage";
+    hash = "sha256-6q0kAFXtrnud8rvxN6o6mIiwklzjZYAopf1MlS3ODbU=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
