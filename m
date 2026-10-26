From: "Etienne Robert" <etiennerobert33@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankama-launcher: 3.15.5 -> 3.15.10
Date: Mon, 26 Oct 2026 14:09:09 +0000
Message-ID: <579240.patch.1850e4b7e903@nixpkgs.nixlore.dev>
In-Reply-To: <579240@nixpkgs.nixlore.dev>
References: <579240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579240/commits/1850e4b7e90304b9f09c3dcfddb5b2b24a99d40c
X-GitHub-Login: etrobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ankama now serves 3.15.10, so 3.15.5 fails its self-update on startup
with "APPIMAGE env is not defined" and shows a blocking "An anomaly has
occurred" modal. Takes a 2026-11-02 Wayback Machine snapshot, whose
sha512 matches the one in Ankama's latest-linux.yml. The id_ suffix pins
that exact capture: without it the Wayback Machine redirects to an older
one.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/an/ankama-launcher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ankama-launcher/package.nix b/pkgs/by-name/an/ankama-launcher/package.nix
index 753b874c2de7..197d50bad995 100644
--- a/pkgs/by-name/an/ankama-launcher/package.nix
+++ b/pkgs/by-name/an/ankama-launcher/package.nix
@@ -5,15 +5,15 @@
 }:
 appimageTools.wrapType2 (finalAttrs: {
   pname = "ankama-launcher";
-  version = "3.15.5";
+  version = "3.15.10";
 
   # The original URL for the launcher is:
   # https://launcher.cdn.ankama.com/installers/production/Ankama%20Launcher-Setup-x86_64.AppImage
   # As it does not encode the version, we use the wayback machine (web.archive.org) to get a fixed URL.
   # To update the client, head to web.archive.org and create a new snapshot of the download page.
   src = fetchurl {
-    url = "https://web.archive.org/web/20260909143802/https://launcher.cdn.ankama.com/installers/production/Ankama%20Launcher-Setup-x86_64.AppImage";
-    hash = "sha256-6q0kAFXtrnud8rvxN6o6mIiwklzjZYAopf1MlS3ODbU=";
+    url = "https://web.archive.org/web/20261102153315id_/https://launcher.cdn.ankama.com/installers/production/Ankama%20Launcher-Setup-x86_64.AppImage";
+    hash = "sha256-JZRK3aZvo/oSrtLjJAIE7uEHwF0PhucjUwK7G840XKI=";
   };
 
   extraPkgs = pkgs: [ pkgs.wine ];
