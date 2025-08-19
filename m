From: "kaptcha0" <50426223+kaptcha0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] decent-sampler: 1.12.14 -> 1.13.5
Date: Tue, 19 Aug 2025 04:21:58 +0000
Message-ID: <434901.patch.a25676b5795d@nixpkgs.nixlore.dev>
In-Reply-To: <434901@nixpkgs.nixlore.dev>
References: <434901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434901/commits/a25676b5795d40f0067bcc88e4bbd68fedae8394
X-GitHub-Login: kaptcha0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Decent sampler was missing some major updates and improvements, including a fix for a bug that caused it to crash when editing parameters using MIDI CC from an external device.

decent-sampler: add expat

decent-sampler: fixed formatting
---
 pkgs/by-name/de/decent-sampler/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/decent-sampler/package.nix b/pkgs/by-name/de/decent-sampler/package.nix
index 5742b06a596c..75991b41bcec 100644
--- a/pkgs/by-name/de/decent-sampler/package.nix
+++ b/pkgs/by-name/de/decent-sampler/package.nix
@@ -10,11 +10,13 @@
   freetype,
   nghttp2,
   libX11,
+  expat,
 }:
 
 let
   pname = "decent-sampler";
-  version = "1.12.14";
+  version = "1.13.5";
+  rlkey = "orvjprslmwn0dkfs0ncx6nxnm";
 
   icon = fetchurl {
     url = "https://www.decentsamples.com/wp-content/uploads/2018/09/cropped-Favicon_512x512.png";
@@ -26,8 +28,8 @@ let
 
     src = fetchzip {
       # dropbox links: https://www.dropbox.com/sh/dwyry6xpy5uut07/AABBJ84bjTTSQWzXGG5TOQpfa\
-      url = "https://www.dropbox.com/scl/fo/a0i0udw7ggfwnjoi05hh3/AFAQQGWSQ-kxJv5JggeMTrE/Decent_Sampler-1.12.14-Linux-Static-x86_64.tar.gz?rlkey=orvjprslmwn0dkfs0ncx6nxnm&dl=0";
-      hash = "sha256-n9WTR11chK9oCz84uYhymov1axTVRr4OLo6W0cRpdWc=";
+      url = "https://www.dropbox.com/scl/fo/a0i0udw7ggfwnjoi05hh3/AHWDqpqSKIsmfX6wyJdBhlU/Decent_Sampler-${version}-Linux-Static-x86_64.tar.gz?rlkey=${rlkey}&dl=0";
+      hash = "sha256-B7iw0NK74p1GXPS0wh+m3HyFsnqgODbt41rXZPo3/rE=";
     };
 
     nativeBuildInputs = [ copyDesktopItems ];
@@ -70,6 +72,7 @@ buildFHSEnv {
     freetype
     nghttp2
     libX11
+    expat
   ];
 
   runScript = "decent-sampler";
@@ -96,6 +99,7 @@ buildFHSEnv {
     maintainers = with maintainers; [
       adam248
       chewblacka
+      kaptcha0
     ];
   };
 }
