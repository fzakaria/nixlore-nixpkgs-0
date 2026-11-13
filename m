From: "utopiatopia" <98685984+utopiatopia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-editor: 21.7.2->21.9.0
Date: Fri, 13 Nov 2026 01:44:56 +0000
Message-ID: <587465.patch.57513f9d508b@nixpkgs.nixlore.dev>
In-Reply-To: <587465@nixpkgs.nixlore.dev>
References: <587465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587465/commits/57513f9d508b7e24c75202b754f9fb80cee07f01
X-GitHub-Login: utopiatopia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/auto-editor/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/auto-editor/package.nix b/pkgs/by-name/au/auto-editor/package.nix
index 6f3a1b0b595f..1d3383b4bbb9 100644
--- a/pkgs/by-name/au/auto-editor/package.nix
+++ b/pkgs/by-name/au/auto-editor/package.nix
@@ -12,6 +12,7 @@
   dav1d,
   zlib,
   alsa-lib,
+  libass,
 
   python3,
   python3Packages,
@@ -19,24 +20,25 @@
 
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
 
   buildInputs = [
     ffmpeg-full
-    lame # Upstream uses a minimal, unpackaged fork of `lame` named `lamer`.
+    lame # Upstream uses a minimal, unpackaged fork of `lame` named `bwlame`.
     libopus
     x264
     dav1d
     zlib
+    libass
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux alsa-lib;
 
@@ -47,8 +49,17 @@ buildNimPackage rec {
     DISABLE_VPX = "1";
     DISABLE_SVTAV1 = "1";
     DISABLE_VPL = "1";
+    DISABLE_LIBASS = "1"; # configs.nim also links downstream dependencies (for upstream packaging), this disables that
   };
 
+  nimDefines = [
+    "libass" # Required to get auto-editor to detect libass
+  ];
+
+  nimFlags = [
+    "--clib:ass"
+  ];
+
   postPatch = ''
     substituteInPlace src/log.nim \
       --replace-fail '"yt-dlp"' '"${lib.getExe yt-dlp}"'
