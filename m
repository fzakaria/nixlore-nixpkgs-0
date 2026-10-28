From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wesnoth{,-devel}: clean up dependencies
Date: Wed, 28 Oct 2026 13:57:27 +0000
Message-ID: <580067.patch.1d93af891cfc@nixpkgs.nixlore.dev>
In-Reply-To: <580067@nixpkgs.nixlore.dev>
References: <580067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580067/commits/1d93af891cfcd7ad77e41ad6d717598d8a6d0d55
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wesnoth/package.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/we/wesnoth/package.nix b/pkgs/by-name/we/wesnoth/package.nix
index a3e817a7538d..1e95e0f562dc 100644
--- a/pkgs/by-name/we/wesnoth/package.nix
+++ b/pkgs/by-name/we/wesnoth/package.nix
@@ -7,30 +7,26 @@
   SDL2,
   SDL2_image,
   SDL2_mixer,
-  SDL2_net,
   makeBinaryWrapper,
-  SDL2_ttf,
   sdl3,
   sdl3-image,
   sdl3-mixer,
   pango,
   gettext,
-  boost186,
+  boost,
   libvorbis,
-  fribidi,
   dbus,
-  libpng,
   openssl,
   icu,
   lua5_4,
   curl,
+  readline,
   nix-update-script,
   versionCheckHook,
   enableDevel ? false,
 }:
 
 let
-  boost = boost186;
   suffix = lib.optionalString enableDevel "-devel";
 
   sdl =
@@ -45,8 +41,6 @@ let
         SDL2
         SDL2_image
         SDL2_mixer
-        SDL2_net
-        SDL2_ttf
       ];
 
   # wesnoth requires lua built with c++, see https://github.com/wesnoth/wesnoth/pull/8234
@@ -89,13 +83,12 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
     boost
     libvorbis
-    fribidi
     dbus
-    libpng
     openssl
     icu
     lua
     curl
+    readline
   ]
   ++ sdl;
 
