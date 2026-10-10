From: "Matthew Donoughe" <mdonoughe@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] SDL2_mixer: organize configureFlags
Date: Sat, 10 Oct 2026 14:41:45 +0000
Message-ID: <572514.patch.99599a33fa8a@nixpkgs.nixlore.dev>
In-Reply-To: <572514@nixpkgs.nixlore.dev>
References: <572514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572514/commits/99599a33fa8ab76d3603f6040df41faffe02ca01
X-GitHub-Login: mdonoughe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2_mixer/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/SDL2_mixer/package.nix b/pkgs/by-name/sd/SDL2_mixer/package.nix
index 7c8727ce4e06..c03135a860a8 100644
--- a/pkgs/by-name/sd/SDL2_mixer/package.nix
+++ b/pkgs/by-name/sd/SDL2_mixer/package.nix
@@ -59,17 +59,21 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   configureFlags = [
+    # disable dynamic loading of dependencies
     (lib.enableFeature false "music-mod-modplug-shared")
     (lib.enableFeature false "music-mp3-mpg123-shared")
     (lib.enableFeature false "music-opus-shared")
     (lib.enableFeature false "music-midi-fluidsynth-shared")
+    (lib.enableFeature false "music-ogg-vorbis-shared")
+
     (lib.enableFeature enableSdltest "sdltest")
+
     # override default path to allow MIDI files to be played
     (lib.withFeatureAs true "timidity-cfg" "${timidity}/share/timidity/timidity.cfg")
+
     # even though we have libvorbisfile from the libvorbis package, configure will default to the stb implementation
     (lib.enableFeature false "music-ogg-stb")
     (lib.enableFeature true "music-ogg-vorbis")
-    (lib.enableFeature false "music-ogg-vorbis-shared")
   ];
 
   meta = {
