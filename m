From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kodiPackages.sendtokodi: add deno to kodi PATH
Date: Fri, 28 Nov 2025 18:22:28 +0000
Message-ID: <466014.patch.331c3f48df7d@nixpkgs.nixlore.dev>
In-Reply-To: <466014@nixpkgs.nixlore.dev>
References: <466014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466014/commits/331c3f48df7d86aad2df8c7c878bc6d123b413dc
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed to properly support YouTube by solving JavaScript
challenges. yt-dlp just searches in the PATH for deno. This commit adds
deno to the overall Kodi PATH.
---
 pkgs/applications/video/kodi/addons/sendtokodi/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/video/kodi/addons/sendtokodi/default.nix b/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
index 1fa75900b7d4..2383b514c80e 100644
--- a/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
+++ b/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
@@ -5,6 +5,7 @@
   kodi,
   inputstreamhelper,
   requests,
+  deno,
 }:
 
 buildKodiAddon rec {
@@ -39,6 +40,8 @@ buildKodiAddon rec {
     ln -s ${kodi.pythonPackages.yt-dlp}/${kodi.pythonPackages.python.sitePackages}/yt_dlp lib/
   '';
 
+  passthru.pathPackages = [ deno ];
+
   meta = with lib; {
     homepage = "https://github.com/firsttris/plugin.video.sendtokodi";
     description = "Plays various stream sites on Kodi using yt-dlp";
