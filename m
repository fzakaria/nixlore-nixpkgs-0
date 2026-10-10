From: "Matthew Donoughe" <mdonoughe@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] SDL2_mixer: use vorbisfile
Date: Sat, 10 Oct 2026 14:41:44 +0000
Message-ID: <572514.patch.004ff775e5bb@nixpkgs.nixlore.dev>
In-Reply-To: <572514@nixpkgs.nixlore.dev>
References: <572514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572514/commits/004ff775e5bb083182ed91b990f9de1070529b47
X-GitHub-Login: mdonoughe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2_mixer/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sd/SDL2_mixer/package.nix b/pkgs/by-name/sd/SDL2_mixer/package.nix
index f272e58b1e8d..7c8727ce4e06 100644
--- a/pkgs/by-name/sd/SDL2_mixer/package.nix
+++ b/pkgs/by-name/sd/SDL2_mixer/package.nix
@@ -66,6 +66,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.enableFeature enableSdltest "sdltest")
     # override default path to allow MIDI files to be played
     (lib.withFeatureAs true "timidity-cfg" "${timidity}/share/timidity/timidity.cfg")
+    # even though we have libvorbisfile from the libvorbis package, configure will default to the stb implementation
+    (lib.enableFeature false "music-ogg-stb")
+    (lib.enableFeature true "music-ogg-vorbis")
+    (lib.enableFeature false "music-ogg-vorbis-shared")
   ];
 
   meta = {
