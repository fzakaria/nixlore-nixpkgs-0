From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] stuntrally: switch to finalAttrs
Date: Sun, 21 Sep 2025 20:38:53 +0000
Message-ID: <445054.patch.b337d1f34c0c@nixpkgs.nixlore.dev>
In-Reply-To: <445054@nixpkgs.nixlore.dev>
References: <445054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445054/commits/b337d1f34c0ce590795359aaeaa1cd7dfb2be420
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stuntrally/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/st/stuntrally/package.nix b/pkgs/by-name/st/stuntrally/package.nix
index 1d4f8a87de7e..006391a14f03 100644
--- a/pkgs/by-name/st/stuntrally/package.nix
+++ b/pkgs/by-name/st/stuntrally/package.nix
@@ -21,21 +21,21 @@
 let
   mygui = callPackage ./mygui.nix { };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "stuntrally";
   version = "3.3";
 
   src = fetchFromGitHub {
     owner = "stuntrally";
     repo = "stuntrally3";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-BJMMsJ/ONZTpvXetaaHlgm6rih9oZmtJNBXv0IM855Y=";
   };
 
   tracks = fetchFromGitHub {
     owner = "stuntrally";
     repo = "tracks3";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-nvIN5hIfTfnuJdlLNlmpmYo3WQhUxYWz14OFra/55w4=";
   };
 
@@ -82,7 +82,7 @@ stdenv.mkDerivation rec {
     cp -r config $share_dir/config
     cp bin/Release/plugins.cfg $share_dir/config
     cp -r data $share_dir/data
-    cp -r ${tracks} $share_dir/data/tracks
+    cp -r ${finalAttrs.tracks} $share_dir/data/tracks
 
     mkdir -p $out/bin
     cp bin/Release/{sr-editor3,sr-translator,stuntrally3} $out/bin
@@ -104,4 +104,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ pSub ];
     platforms = lib.platforms.linux;
   };
-}
+})
