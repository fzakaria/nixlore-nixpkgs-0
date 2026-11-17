From: "Matthijs De Smedt" <matthijs@anji.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vlc: enable dav1d decoder for av1
Date: Tue, 17 Nov 2026 22:40:42 +0000
Message-ID: <589666.patch.7c3dec9eaf93@nixpkgs.nixlore.dev>
In-Reply-To: <589666@nixpkgs.nixlore.dev>
References: <589666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589666/commits/7c3dec9eaf93df6c35748dfc0378ae90367a424d
X-GitHub-Login: mdesmedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the native dav1d plugin for av1 decoding, AV1 is decoded through
a wrapper. MP4 files without a ctts box get no PTS in this mode. For
these files, this results in every decoded frame being dropped and the
video staying black. Using dav1d directly fixes this.
---
 pkgs/by-name/vl/vlc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index 924d1bfb6e1c..a474cb764d74 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -5,6 +5,7 @@
   avahi,
   bison,
   cairo,
+  dav1d,
   dbus,
   faad2,
   fetchFromGitLab,
@@ -137,6 +138,7 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
     avahi
     cairo
+    dav1d
     dbus
     faad2
     ffmpeg_8
