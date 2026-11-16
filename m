From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-editor: 31.7.2 -> 31.9.0
Date: Mon, 16 Nov 2026 16:02:13 +0000
Message-ID: <589076.patch.1cecd8154e7a@nixpkgs.nixlore.dev>
In-Reply-To: <589076@nixpkgs.nixlore.dev>
References: <589076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589076/commits/1cecd8154e7ac30397251c668e8c2539a13f3c70
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/WyattBlue/auto-editor/compare/refs/tags/31.7.2...31.9.0

Changelog: https://github.com/WyattBlue/auto-editor/releases/tag/31.9.0
---
 pkgs/by-name/au/auto-editor/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/auto-editor/package.nix b/pkgs/by-name/au/auto-editor/package.nix
index 6f3a1b0b595f..71f775fd3a6c 100644
--- a/pkgs/by-name/au/auto-editor/package.nix
+++ b/pkgs/by-name/au/auto-editor/package.nix
@@ -8,6 +8,11 @@
   yt-dlp,
   lame,
   libopus,
+  libass,
+  harfbuzz,
+  fribidi,
+  freetype,
+  libunibreak,
   x264,
   dav1d,
   zlib,
@@ -19,13 +24,13 @@
 
 buildNimPackage rec {
   pname = "auto-editor";
-  version = "31.7.2";
+  version = "31.9.0";
 
   src = fetchFromGitHub {
     owner = "WyattBlue";
     repo = "auto-editor";
     tag = version;
-    hash = "sha256-lbVF0PT48cxnm6hR43ULLx7QWV4nIUPeGUkeOuRr2Y0=";
+    hash = "sha256-F7br3bk0lpzPaIHnXMpGIbla2IriDyc2nyITjqj9O6Q=";
   };
 
   lockFile = ./lock.json;
@@ -33,7 +38,12 @@ buildNimPackage rec {
   buildInputs = [
     ffmpeg-full
     lame # Upstream uses a minimal, unpackaged fork of `lame` named `lamer`.
+    libass
     libopus
+    harfbuzz
+    fribidi
+    freetype
+    libunibreak
     x264
     dav1d
     zlib
