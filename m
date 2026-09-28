From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst_all_1.gst-plugins-good: drop aalib dependency
Date: Mon, 28 Sep 2026 10:47:30 +0000
Message-ID: <567828.patch.edd9e93be32f@nixpkgs.nixlore.dev>
In-Reply-To: <567828@nixpkgs.nixlore.dev>
References: <567828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567828/commits/edd9e93be32f8d598814196fb9363e3b6bb710ed
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aalib hasn't been updated in 25 years, and it is arguably an exotic
feature to use GStreamer to view a video as ASCII art.
---
 pkgs/development/libraries/gstreamer/good/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index 0ebab99bc829..bd3330e584d6 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -24,7 +24,6 @@
   libshout,
   cairo,
   gdk-pixbuf,
-  aalib,
   libcaca,
   libsoup_3,
   libpulseaudio,
@@ -154,7 +153,6 @@ stdenv.mkDerivation (finalAttrs: {
     taglib
     cairo
     gdk-pixbuf
-    aalib
     libcaca
     libsoup_3
     libshout
@@ -237,6 +235,8 @@ stdenv.mkDerivation (finalAttrs: {
       ximagesrc = enableX11; # Linux-only
       jack = enableJack;
 
+      aalib = false;
+
       # Linux only
       dv1394 = enableFireWire;
       oss = enableOSS;
