From: "nemeott" <123220311+nemeott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musescore-evolution: 3.7.0-unstable-2026-03-03 -> 3.7.0-unstable-2026-06-10
Date: Wed, 10 Jun 2026 18:48:35 +0000
Message-ID: <530469.patch.e05f6640a284@nixpkgs.nixlore.dev>
In-Reply-To: <530469@nixpkgs.nixlore.dev>
References: <530469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530469/commits/e05f6640a28480bed85e253b1f3f218c3dcc3c7a
X-GitHub-Login: nemeott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated package
Removed patch (fixed in upstream Musescore Evolution now)
Fixed binary name conflict with musescore
Made renaming scheme more consistent
---
 .../mu/musescore-evolution/package.nix        | 82 +++++++++----------
 1 file changed, 37 insertions(+), 45 deletions(-)

diff --git a/pkgs/by-name/mu/musescore-evolution/package.nix b/pkgs/by-name/mu/musescore-evolution/package.nix
index 833ca12c694d..03f01633f930 100644
--- a/pkgs/by-name/mu/musescore-evolution/package.nix
+++ b/pkgs/by-name/mu/musescore-evolution/package.nix
@@ -22,33 +22,30 @@
   libopus,
   tinyxml-2,
   qt5, # Needed for musescore 3.X
-  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "musescore-evolution";
-  version = "3.7.0-unstable-2026-03-03";
+  version = "3.7.0-unstable-2026-06-10";
 
   src = fetchFromGitHub {
     owner = "Jojo-Schmitz";
     repo = "MuseScore";
-    rev = "67504236fa073783f6616545185ec8bde6c22647";
-    hash = "sha256-QUUvUkdrJ4iL6cgDob+PdVRZp44kzHeoOi2N0Xb51To=";
+    rev = "ec719c0152fbb0fb57758a14a3754ad08d31dfc7";
+    hash = "sha256-yXVKjaY/utXA3617ik4misxeOVFp+0oo0RSU3yPUA00=";
   };
 
   patches = [
     ./musescore-evolution-pch-fix.patch
-    (fetchpatch {
-      url = "https://github.com/Jojo-Schmitz/MuseScore/commit/bbaa38ba2babb339043f87d50cec3240ca49fe0b.patch";
-      hash = "sha256-TbbrBo4uWCHeAs0Er3eYL+i0JWafI0zhetLpFjN0xg8=";
-    })
   ];
 
   # From top-level CMakeLists.txt:
   # - DOWNLOAD_SOUNDFONT defaults ON and tries to fetch from the network.
   # Download manually at Help > Manage Resources
   cmakeFlags = [
-    "-DDOWNLOAD_SOUNDFONT=OFF"
+    (lib.cmakeBool "DOWNLOAD_SOUNDFONT" false)
   ];
 
   qtWrapperArgs = [
@@ -57,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
       lib.makeLibraryPath [ libjack2 ]
     }"
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux) [
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     "--set ALSA_PLUGIN_DIR ${alsa-plugins}/lib/alsa-lib"
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
@@ -68,21 +65,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   preFixup = ''
     qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
-
-    # Recreate correct symlinks (let fixupPhase handle compression)
-    if [ -e "$manDir/mscore-evo.1" ]; then
-      ln -sf "mscore-evo.1" "$manDir/musescore-evo.1"
-    fi
   '';
 
   dontWrapGApps = true;
 
   nativeBuildInputs = [
-    qt5.wrapQtAppsHook
     cmake
-    qt5.qttools
-    pkg-config
     ninja
+    pkg-config
+    qt5.qttools
+    qt5.wrapQtAppsHook
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     # Since https://github.com/musescore/MuseScore/pull/13847/commits/685ac998
@@ -91,25 +83,25 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    libjack2
+    flac
     freetype
     lame
+    libjack2
     libogg
+    libopus
+    libopusenc
     libpulseaudio
     libsndfile
     libvorbis
     portaudio
     portmidi
-    flac
-    libopusenc
-    libopus
-    tinyxml-2
     qt5.qtbase
     qt5.qtdeclarative
+    qt5.qtgraphicaleffects
+    qt5.qtquickcontrols2
     qt5.qtsvg
     qt5.qtxmlpatterns
-    qt5.qtquickcontrols2
-    qt5.qtgraphicaleffects
+    tinyxml-2
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
@@ -145,14 +137,18 @@ stdenv.mkDerivation (finalAttrs: {
   # On Linux, let CMake + wrapQtAppsHook install/wrap "mscore", then rename it
   # and adjust the .desktop file so it doesn't clash with the main musescore package.
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    # 1) Rename the binaries
     mv "$out/bin/mscore" "$out/bin/mscore-evo"
+    rm "$out/bin/musescore"
+    ln -s "$out/bin/mscore-evo" "$out/bin/musescore-evolution"
 
     # 2) Fix desktop entry to point to mscore-evo and avoid ID clash
     desktop="$out/share/applications/mscore.desktop"
     substitute "$desktop" "$out/share/applications/mscore-evo.desktop" \
-      --replace "Exec=mscore" "Exec=mscore-evo" \
-      --replace "Name=MuseScore 3.7" "Name=MuseScore 3.7 (Evolution)" \
-      --replace "Icon=mscore" "Icon=mscore-evo"
+      --replace-fail "Exec=mscore" "Exec=mscore-evo" \
+      --replace-fail "Name=MuseScore 3.7" "Name=MuseScore 3.7 (Evolution)" \
+      --replace-fail "Icon=mscore" "Icon=mscore-evo" \
+      --replace-fail "StartupWMClass=mscore" "StartupWMClass=MuseScore3"
     rm $desktop
 
     # 3) Rename app icons (apps/)
@@ -169,33 +165,29 @@ stdenv.mkDerivation (finalAttrs: {
                 "$out"/share/icons/hicolor/*/mimetypes/application-x-musescore+xml.*; do
       dir="''${icon%/*}"; base="''${icon##*/}"; ext="''${base##*.}"
       case "$base" in
-        application-x-musescore.*) mv "$icon" "$dir/application-x-musescore-evo.$ext" ;;
-        application-x-musescore+xml.*) mv "$icon" "$dir/application-x-musescore-evo+xml.$ext" ;;
+        application-x-musescore.*) mv "$icon" "$dir/application-x-musescore-evolution.$ext" ;;
+        application-x-musescore+xml.*) mv "$icon" "$dir/application-x-musescore-evolution+xml.$ext" ;;
       esac
     done
 
     # 4) Rename MIME XML and point icons to the new names
-    mv "$out/share/mime/packages/musescore.xml" "$out/share/mime/packages/musescore-evo.xml"
+    mv "$out/share/mime/packages/musescore.xml" "$out/share/mime/packages/musescore-evolution.xml"
     sed -i \
-      -e 's|<icon>application-x-musescore\(\+xml\)\?</icon>|<icon>application-x-musescore-evo\1</icon>|g' \
+      -e 's|<icon>application-x-musescore\(\+xml\)\?</icon>|<icon>application-x-musescore-evolution\1</icon>|g' \
       -e 's|<icon>musescore</icon>|<icon>mscore-evo</icon>|g' \
-      "$out/share/mime/packages/musescore-evo.xml"
+      "$out/share/mime/packages/musescore-evolution.xml"
 
     # 5) Rename man pages to match mscore-evo and remove legacy symlinks
     manDir="$out/share/man/man1"
 
-    # Remove all old musescore/mscore symlinks first (gzip may have created them)
-    find "$manDir" -type l \
-      \( -name 'mscore.1*' -o -name 'musescore.1*' \) \
-      -exec rm -f {} +
-
-    # Rename real files
-    find "$manDir" \( -name 'mscore.1*' -o -name 'musescore.1*' \) -type f |
-    while IFS= read -r man; do
-      base="$(basename "$man")"
-      newname=$(echo "$base" | sed -e 's/^mscore/mscore-evo/' -e 's/^musescore/mscore-evo/')
-      mv "$man" "$manDir/$newname"
-    done
+    # Fix existing dangling aliases
+    if [ -f "$manDir/mscore.1.gz" ]; then
+      mv "$manDir/mscore.1.gz" "$manDir/mscore-evo.1.gz"
+    fi
+
+    # Replace old musescore.1.gz alias
+    rm -f "$manDir/musescore.1.gz"
+    ln -s "$manDir/mscore-evo.1.gz" "$manDir/musescore-evolution.1.gz"
 
     # 6) Rename AppStream metadata and its IDs
     meta="$out/share/metainfo/org.musescore.MuseScore.appdata.xml"
