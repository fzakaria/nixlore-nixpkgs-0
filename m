From: "Jack Boykin" <jtboykin.jb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: select ffmpeg by the libavcodec each browser prefers
Date: Thu, 20 Aug 2026 10:27:49 +0000
Message-ID: <554652.patch.91d722aaccbc@nixpkgs.nixlore.dev>
In-Reply-To: <554652@nixpkgs.nixlore.dev>
References: <554652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554652/commits/91d722aaccbcf7c4a9b0e5c1401f4199ee5475e5
X-GitHub-Login: jackboykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox 154 and ESR 153.1 load libavcodec.so.63, so they get ffmpeg_9.
ESR 140.10.2 and later load libavcodec.so.62, leaving nothing on
libavcodec 61, so ffmpeg_7 goes and ffmpeg_8 becomes the floor.

Assisted-by: Claude Code (Claude Opus 5)
---
 .../applications/networking/browsers/firefox/wrapper.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 5976eb00cb86..f59895902aec 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -11,8 +11,8 @@
   writeText,
 
   ## various stuff that can be plugged in
-  ffmpeg_7,
   ffmpeg_8,
+  ffmpeg_9,
   libxxf86vm,
   libxxf86dga,
   libxt,
@@ -91,9 +91,10 @@ let
       ffmpegSupport = browser.ffmpegSupport or false;
       # Firefox dlopens libavcodec by hardcoded soname, so each ffmpeg major needs
       # explicit browser support; keep versioned pins here (never the ffmpeg alias)
-      # and add a tier when a release gains the next ABI. 146 added libavcodec 62
-      # (https://bugzilla.mozilla.org/show_bug.cgi?id=1962139), not uplifted to ESR 140.
-      ffmpegPackage = if lib.versionAtLeast browser.version "146" then ffmpeg_8 else ffmpeg_7;
+      # and add a tier when a release gains the next ABI.
+      # libavcodec 62: 146 (bug 1962139), uplifted to ESR 140.10.2 (bug 2036244).
+      # libavcodec 63: 154 (bug 2057577), uplifted to ESR 153.1 (bug 2057577).
+      ffmpegPackage = if lib.versionAtLeast browser.version "153.1" then ffmpeg_9 else ffmpeg_8;
       gssSupport = browser.gssSupport or false;
       alsaSupport = browser.alsaSupport or false;
       pipewireSupport = browser.pipewireSupport or false;
