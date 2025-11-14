From: "aware70" <7832566+aware70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tenacity: fix build with ffmpeg 7 pin
Date: Fri, 14 Nov 2025 16:55:21 +0000
Message-ID: <461636.patch.f2763dced491@nixpkgs.nixlore.dev>
In-Reply-To: <461636@nixpkgs.nixlore.dev>
References: <461636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461636/commits/f2763dced491fe0005033874ec8e475353fd395b
X-GitHub-Login: aware70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tenacity/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/tenacity/package.nix b/pkgs/by-name/te/tenacity/package.nix
index f98250ed65f5..3636dc9342ee 100644
--- a/pkgs/by-name/te/tenacity/package.nix
+++ b/pkgs/by-name/te/tenacity/package.nix
@@ -31,7 +31,7 @@
   expat,
   libid3tag,
   libopus,
-  ffmpeg,
+  ffmpeg_7,
   soundtouch,
   pcre,
   portaudio,
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     # looking only in a few specific directories.
     # Make sure it searches for our version of ffmpeg in the nix store.
     substituteInPlace libraries/lib-ffmpeg-support/FFmpegFunctions.cpp \
-      --replace-fail /usr/local/lib/tenacity ${lib.getLib ffmpeg}/lib
+      --replace-fail /usr/local/lib/tenacity ${lib.getLib ffmpeg_7}/lib
   '';
 
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
@@ -130,7 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     expat
-    ffmpeg
+    ffmpeg_7
     file
     flac
     glib
