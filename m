From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] stuntrally: force X11 due to crashes on wayland
Date: Sun, 21 Sep 2025 20:38:56 +0000
Message-ID: <445054.patch.29a8f35d1f46@nixpkgs.nixlore.dev>
In-Reply-To: <445054@nixpkgs.nixlore.dev>
References: <445054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445054/commits/29a8f35d1f46bcb03014772aacbc85ba1ecf8e89
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/st/stuntrally/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stuntrally/package.nix b/pkgs/by-name/st/stuntrally/package.nix
index 204132e7deb1..fe08e88d83e1 100644
--- a/pkgs/by-name/st/stuntrally/package.nix
+++ b/pkgs/by-name/st/stuntrally/package.nix
@@ -8,6 +8,7 @@
   SDL2,
   libvorbis,
   pkg-config,
+  makeWrapper,
   enet,
   bullet,
   openal,
@@ -57,6 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     pkg-config
     ninja
+    makeWrapper
   ];
 
   buildInputs = [
@@ -85,8 +87,13 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r data $share_dir/data
     cp -r ${finalAttrs.tracks} $share_dir/data/tracks
 
-    mkdir -p $out/bin
-    cp bin/Release/{sr-editor3,sr-translator,stuntrally3} $out/bin
+    for binary in sr-editor3 sr-translator stuntrally3
+    do
+      install -Dm755 -t $out/bin bin/Release/$binary
+      # Force X11, otherwise fails with `OGRE EXCEPTION(9:UnimplementedException)`
+      wrapProgram $out/bin/$binary \
+        --set SDL_VIDEODRIVER x11
+    done
 
     popd
 
