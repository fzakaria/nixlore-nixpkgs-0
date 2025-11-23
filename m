From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] tenacity: use pins.nix to pin ffmpeg_7
Date: Sun, 23 Nov 2025 21:57:50 +0000
Message-ID: <464396.patch.4e677cc308cc@nixpkgs.nixlore.dev>
In-Reply-To: <464396@nixpkgs.nixlore.dev>
References: <464396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464396/commits/4e677cc308cc8a260764e9e509e64bcf205ff787
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tenacity/package.nix | 6 +++---
 pkgs/by-name/te/tenacity/pins.nix    | 4 ++++
 2 files changed, 7 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/te/tenacity/pins.nix

diff --git a/pkgs/by-name/te/tenacity/package.nix b/pkgs/by-name/te/tenacity/package.nix
index 3636dc9342ee..f98250ed65f5 100644
--- a/pkgs/by-name/te/tenacity/package.nix
+++ b/pkgs/by-name/te/tenacity/package.nix
@@ -31,7 +31,7 @@
   expat,
   libid3tag,
   libopus,
-  ffmpeg_7,
+  ffmpeg,
   soundtouch,
   pcre,
   portaudio,
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     # looking only in a few specific directories.
     # Make sure it searches for our version of ffmpeg in the nix store.
     substituteInPlace libraries/lib-ffmpeg-support/FFmpegFunctions.cpp \
-      --replace-fail /usr/local/lib/tenacity ${lib.getLib ffmpeg_7}/lib
+      --replace-fail /usr/local/lib/tenacity ${lib.getLib ffmpeg}/lib
   '';
 
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
@@ -130,7 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     expat
-    ffmpeg_7
+    ffmpeg
     file
     flac
     glib
diff --git a/pkgs/by-name/te/tenacity/pins.nix b/pkgs/by-name/te/tenacity/pins.nix
new file mode 100644
index 000000000000..87892a11e15e
--- /dev/null
+++ b/pkgs/by-name/te/tenacity/pins.nix
@@ -0,0 +1,4 @@
+{ ffmpeg_7 }:
+{
+  ffmpeg = ffmpeg_7;
+}
