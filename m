From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] gerbera: sort dependencies and options
Date: Wed, 26 Aug 2026 13:40:18 +0000
Message-ID: <556738.patch.987af42d0bb9@nixpkgs.nixlore.dev>
In-Reply-To: <556738@nixpkgs.nixlore.dev>
References: <556738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556738/commits/987af42d0bb91839a9f98a044a9dcaa8b43f4c0a
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gerbera/package.nix | 63 +++++++++++++++++++----------
 1 file changed, 42 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/ge/gerbera/package.nix b/pkgs/by-name/ge/gerbera/package.nix
index 95d214060029..b69b08ceb63e 100644
--- a/pkgs/by-name/ge/gerbera/package.nix
+++ b/pkgs/by-name/ge/gerbera/package.nix
@@ -5,7 +5,12 @@
   cmake,
   pkg-config,
   nixosTests,
-  # required
+
+  # required deps
+  # keep-sorted start case=no numeric=no block=yes
+  fmt,
+  icu77,
+  jsoncpp,
   libiconv,
   libupnp,
   libuuid,
@@ -13,35 +18,47 @@
   spdlog,
   sqlite,
   zlib,
-  fmt,
-  jsoncpp,
-  icu77,
-  # options
-  enableMysql ? false,
-  libmysqlclient,
-  enableDuktape ? true,
-  duktape,
-  enableCurl ? true,
-  curl,
-  enableTaglib ? true,
-  taglib,
-  enableLibmagic ? true,
-  file,
-  enableLibmatroska ? true,
-  libmatroska,
-  libebml,
+  # keep-sorted end
+
+  # optional deps
+  # keep-sorted start case=no numeric=no group_start_regex=["^  enable"] newline_separated=2
   enableAvcodec ? false,
   ffmpeg,
-  enableLibexif ? true,
-  libexif,
+
+  enableCurl ? true,
+  curl,
+
+  enableDuktape ? true,
+  duktape,
+
   enableExiv2 ? false,
   exiv2,
+
   enableFFmpegThumbnailer ? false,
   ffmpegthumbnailer,
+
   enableInotifyTools ? true,
   inotify-tools,
-  wavpack,
+
+  enableLibexif ? true,
+  libexif,
+
+  enableLibmagic ? true,
+  file,
+
+  enableLibmatroska ? true,
+  libmatroska,
+  libebml,
+
+  enableMysql ? false,
+  libmysqlclient,
+
+  enableTaglib ? true,
+  taglib,
+
   enableWavPack ? false,
+  wavpack,
+  # keep-sorted end
 }:
 
 let
@@ -53,6 +70,7 @@ let
   });
 
   options = [
+    # keep-sorted start case=no numeric=no block=yes
     {
       name = "AVCODEC";
       enable = enableAvcodec;
@@ -116,6 +134,7 @@ let
       enable = enableWavPack;
       packages = [ wavpack ];
     }
+    # keep-sorted end
   ];
 
   inherit (lib) flatten;
@@ -157,6 +176,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    # keep-sorted start case=no numeric=no block=yes
     libiconv
     libupnp'
     libuuid
@@ -167,6 +187,7 @@ stdenv.mkDerivation (finalAttrs: {
     fmt
     jsoncpp
     icu77
+    # keep-sorted end
   ]
   ++ flatten (builtins.catAttrs "packages" (builtins.filter (e: e.enable) options));
 
