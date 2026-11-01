From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kega-fusion: drop
Date: Sun, 01 Nov 2026 11:27:18 +0000
Message-ID: <581715.patch.1b3ebed815e8@nixpkgs.nixlore.dev>
In-Reply-To: <581715@nixpkgs.nixlore.dev>
References: <581715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581715/commits/1b3ebed815e871ca48472a19d635a92191abb5ba
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kega Fusion is a closed-source, unmaintained i686 binary that links
against GTK 2. gtk2 is marked broken and will be removed before
NixOS 27.05 (#410814), and without the source the binary can't be
ported to GTK 3. It has no maintainers in nixpkgs.

Sega emulators that remain packaged: libretro.genesis-plus-gx,
libretro.picodrive, ares, blastem, mednafen.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../emulators/kega-fusion/default.nix         | 111 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 1 insertion(+), 113 deletions(-)
 delete mode 100644 pkgs/applications/emulators/kega-fusion/default.nix

diff --git a/pkgs/applications/emulators/kega-fusion/default.nix b/pkgs/applications/emulators/kega-fusion/default.nix
deleted file mode 100644
index 2805290392ac..000000000000
--- a/pkgs/applications/emulators/kega-fusion/default.nix
+++ /dev/null
@@ -1,111 +0,0 @@
-{
-  stdenv,
-  lib,
-  writeText,
-  fetchurl,
-  upx,
-  libGL,
-  libGLU,
-  glib,
-  gtk2,
-  alsa-lib,
-  libsm,
-  libx11,
-  gdk-pixbuf,
-  pango,
-  libxinerama,
-  mpg123,
-  runtimeShell,
-}:
-
-let
-  libPath = lib.makeLibraryPath [
-    stdenv.cc.cc
-    libGL
-    libGLU
-    glib
-    gtk2
-    alsa-lib
-    libsm
-    libx11
-    gdk-pixbuf
-    pango
-    libxinerama
-  ];
-
-in
-stdenv.mkDerivation {
-  pname = "kega-fusion";
-  version = "3.63x";
-
-  src = fetchurl {
-    url = "https://www.carpeludum.com/download/Fusion363x.tar.gz";
-    sha256 = "14s6czy20h5khyy7q95hd7k77v17ssafv9l6lafkiysvj2nmw94g";
-  };
-
-  plugins = fetchurl {
-    url = "https://www.carpeludum.com/download/PluginsLinux.tar.gz";
-    sha256 = "0d623cvh6n5ijj3wb64g93mxx2xbichsn7hj7brbb0ndw5cs70qj";
-  };
-
-  runner = writeText "kega-fusion" ''
-    #!${runtimeShell} -ex
-
-    kega_libdir="@out@/lib/kega-fusion"
-    kega_localdir="$HOME/.Kega Fusion"
-
-    # create local plugins directory if not present
-    mkdir -p "$kega_localdir/Plugins"
-
-    # create links for every included plugin
-    if [ $(ls -1A $kega_libdir/plugins | wc -l) -gt 0 ]; then
-      for i in $kega_libdir/plugins/*; do
-        if [ ! -e "$kega_localdir/Plugins/$(basename "$i")" ]; then
-          ln -sf "$i" "$kega_localdir/Plugins/"
-        fi
-      done
-    fi
-
-    # copy configuration file if not present
-    if ! [ -f "$kega_localdir/Fusion.ini" ]; then
-      cat > "$kega_localdir/Fusion.ini" <<EOF
-    ALSADeviceName=default
-    libmpg123path=${lib.getLib mpg123}/lib/libmpg123.so.0
-    EOF
-    else
-      sed -i 's,^\(libmpg123path=\).*,\1${lib.getLib mpg123}/lib/libmpg123.so.0,' "$kega_localdir/Fusion.ini"
-    fi
-
-    # here we go!
-    exec "$kega_libdir/Fusion" "$@"
-  '';
-
-  dontStrip = true;
-  dontPatchELF = true;
-
-  nativeBuildInputs = [ upx ];
-
-  installPhase = ''
-    upx -d Fusion
-    install -Dm755 Fusion "$out/lib/kega-fusion/Fusion"
-    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" --set-rpath "${libPath}" "$out/lib/kega-fusion/Fusion"
-
-    tar -xaf $plugins
-    mkdir -p "$out/lib/kega-fusion/plugins"
-    cp -r Plugins/*.rpi "$out/lib/kega-fusion/plugins"
-
-    mkdir -p "$out/bin"
-    substitute "$runner" "$out/bin/kega-fusion" --subst-var out
-    chmod +x "$out/bin/kega-fusion"
-  '';
-
-  meta = {
-    description = "Sega SG1000, SC3000, SF7000, Master System, Game Gear, Genesis/Megadrive, SVP, Pico, SegaCD/MegaCD and 32X emulator";
-    homepage = "https://www.carpeludum.com/kega-fusion/";
-    maintainers = [ ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfreeRedistributable;
-    platforms = [ "i686-linux" ];
-    mainProgram = "kega-fusion";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e0e9acfa280a..cf15776473c0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1354,6 +1354,7 @@ mapAliases {
   keepkey-agent = throw "keepkey-agent has been removed because upstream dropped KeepKey support"; # Added 2026-03-11
   keepkey_agent = throw "keepkey-agent has been removed because upstream dropped KeepKey support"; # Added 2026-03-11
   keeweb = throw "'keeweb' has been removed because it was using an EOL electron version"; # Added 2026-09-17
+  kega-fusion = throw "'kega-fusion' has been removed, as it is unmaintained and depends on GTK 2. Consider using `mednafen` instead."; # Added 2026-11-01
   keydb = throw "'keydb' has been removed as it was broken, vulnerable, and unmaintained upstream"; # Added 2025-11-08
   kgraphviewer = throw "'kgraphviewer' has been removed due to outdated KF5 dependencies."; # Added 2026-05-01
   kgx = throw "'kgx' has been renamed to/replaced by 'gnome-console'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a01f39b8827..212b17bae2bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1108,8 +1108,6 @@ with pkgs;
   fceux-qt5 = fceux.override { ___qtVersion = "5"; };
   fceux-qt6 = fceux.override { ___qtVersion = "6"; };
 
-  kega-fusion = pkgsi686Linux.callPackage ../applications/emulators/kega-fusion { };
-
   mame-tools = lib.addMetaAttrs {
     description = mame.meta.description + " (tools only)";
   } (lib.getOutput "tools" mame);
