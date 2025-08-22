From: "kivuno" <kivuno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] youtube-music: add updateScript
Date: Fri, 22 Aug 2025 13:09:07 +0000
Message-ID: <435879.patch.f102c789cc82@nixpkgs.nixlore.dev>
In-Reply-To: <435879@nixpkgs.nixlore.dev>
References: <435879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435879/commits/f102c789cc8274030013261660da7b74f72d59ca
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/youtube-music/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/audio/youtube-music/default.nix b/pkgs/applications/audio/youtube-music/default.nix
index b11d3d6a11fd..cde0d6cd26ad 100644
--- a/pkgs/applications/audio/youtube-music/default.nix
+++ b/pkgs/applications/audio/youtube-music/default.nix
@@ -9,6 +9,7 @@
   nodejs,
   pnpm,
   makeDesktopItem,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -100,6 +101,8 @@ stdenv.mkDerivation (finalAttrs: {
       --inherit-argv0
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Electron wrapper around YouTube Music";
     homepage = "https://th-ch.github.io/youtube-music/";
