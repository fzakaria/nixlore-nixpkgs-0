From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] midisheetmusic: move icon to spec-compliant location
Date: Mon, 02 Mar 2026 10:25:51 +0000
Message-ID: <495780.patch.dd74a96fcd25@nixpkgs.nixlore.dev>
In-Reply-To: <495780@nixpkgs.nixlore.dev>
References: <495780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495780/commits/dd74a96fcd253f8c98465ea4b73d503fc54895d0
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/midisheetmusic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/midisheetmusic/package.nix b/pkgs/by-name/mi/midisheetmusic/package.nix
index 4ce1d6558f35..5e89914676a0 100644
--- a/pkgs/by-name/mi/midisheetmusic/package.nix
+++ b/pkgs/by-name/mi/midisheetmusic/package.nix
@@ -77,10 +77,10 @@ stdenv.mkDerivation {
   env.FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ ]; };
 
   installPhase = ''
-    mkdir -p $out/share/applications $out/share/pixmaps $out/bin
+    mkdir -p $out/share/applications $out/bin
 
     cp deb/midisheetmusic.desktop $out/share/applications
-    cp NotePair.png $out/share/pixmaps/midisheetmusic.png
+    install -D NotePair.png $out/share/icons/hicolor/256x256/apps/midisheetmusic.png
     cp bin/Debug/MidiSheetMusic.exe $out/bin/.MidiSheetMusic.exe
 
     makeWrapper ${mono}/bin/mono $out/bin/midisheetmusic.mono.exe \
