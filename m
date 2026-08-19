From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pokemmo: init at 32920
Date: Wed, 19 Aug 2026 19:08:22 +0000
Message-ID: <554418.patch.13c0c885f266@nixpkgs.nixlore.dev>
In-Reply-To: <554418@nixpkgs.nixlore.dev>
References: <554418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554418/commits/13c0c885f2661827ab2f013290781aed77148a3d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pokemmo/package.nix | 203 ++++++++++++++++++++++++++++
 pkgs/by-name/po/pokemmo/update.sh   |  67 +++++++++
 2 files changed, 270 insertions(+)
 create mode 100644 pkgs/by-name/po/pokemmo/package.nix
 create mode 100755 pkgs/by-name/po/pokemmo/update.sh

diff --git a/pkgs/by-name/po/pokemmo/package.nix b/pkgs/by-name/po/pokemmo/package.nix
new file mode 100644
index 000000000000..febb657065ef
--- /dev/null
+++ b/pkgs/by-name/po/pokemmo/package.nix
@@ -0,0 +1,203 @@
+{
+  alsa-lib,
+  autoPatchelfHook,
+  copyDesktopItems,
+  dbus,
+  fetchurl,
+  gccForLibs,
+  glib,
+  gtk4,
+  lib,
+  libGL,
+  libdecor,
+  libdrm,
+  libx11,
+  libxcursor,
+  libxext,
+  libxfixes,
+  libxi,
+  libxkbcommon,
+  libxrandr,
+  libxscrnsaver,
+  libxtst,
+  libz,
+  makeDesktopItem,
+  makeWrapper,
+  mesa,
+  stdenvNoCC,
+  undmg,
+  unzip,
+  wayland,
+}:
+
+let
+  gtk = gtk4;
+  launcherVersion = "62";
+in
+stdenvNoCC.mkDerivation (
+  finalAttrs:
+  {
+    pname = "pokemmo";
+    version = "32920"; # https://dl.pokemmo.com/live/current/revision.txt
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    src =
+      if stdenvNoCC.hostPlatform.isDarwin then
+        fetchurl {
+          url = "https://dl.pokemmo.com/PokeMMO-v${launcherVersion}.dmg";
+          hash = "sha256-2YUvrV2xaMJiJ3KaefIV/4PRj0b+5KRu5T4Y7bycj5s=";
+        }
+      else
+        fetchurl {
+          url = "https://dl.pokemmo.com/PokeMMO-Client.zip?r=${finalAttrs.version}";
+          hash = "sha256-eFJBIDbpawkRL2Zr3HE41+YY0bqvVCUqzQr0cdj2xM4=";
+        };
+
+    desktopItems = [
+      (makeDesktopItem (
+        with finalAttrs;
+        {
+          name = "pokemmo";
+          desktopName = "PokeMMO";
+          exec = meta.mainProgram;
+          icon = "pokemmo";
+          comment = meta.description;
+          categories = [
+            "Game"
+            "RolePlaying"
+          ];
+        }
+      ))
+    ];
+
+    passthru.updateScript = ./update.sh;
+
+    meta = {
+      description = "Free-to-play MMORPG";
+      longDescription = ''
+        Multiplayer online Pokémon game spanning Kanto, Johto, Hoenn,
+        Sinnoh and Unova.  PokeMMO does **NOT** distribute ROMs, and
+        the client requires importing your own copies of the supported
+        Pokémon ROMs at least once via the Client Management screen.
+        Game data and save files live in `$XDG_DATA_HOME/pokemmo`.
+      '';
+      homepage = "https://pokemmo.com";
+      license = lib.licenses.unfree;
+      platforms = lib.platforms.darwin ++ [
+        "aarch64-linux"
+        "x86_64-linux"
+      ];
+      mainProgram = "PokeMMO";
+      maintainers = with lib.maintainers; [ yiyu ];
+      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    };
+  }
+  // (
+    if stdenvNoCC.hostPlatform.isDarwin then
+      {
+        sourceRoot = "PokeMMO.app";
+
+        nativeBuildInputs = [ undmg ];
+
+        installPhase = ''
+          runHook preInstall
+
+          mkdir --parents "$out"/Applications/PokeMMO.app
+          cp --recursive Contents "$out"/Applications/PokeMMO.app
+
+          runHook postInstall
+        '';
+      }
+    else
+      {
+        nativeBuildInputs = [
+          autoPatchelfHook
+          copyDesktopItems
+          unzip
+          makeWrapper
+        ];
+
+        buildInputs = [ libz ];
+
+        unpackCmd = "unzip \"$curSrc\"";
+        sourceRoot = ".";
+
+        installPhase =
+          let
+            # The client uses its working directory as "Client Home"
+            # and needs it writable (config/, log/, data/mods/).
+            # Symlink the read-only game data from the store into a
+            # per-user directory, keeping data/mods writable (it is
+            # recreated on game updates).
+            setupClientHome = ''
+              POKEMMO_HOME="''${XDG_DATA_HOME:-$HOME/.local/share}/pokemmo"
+              mkdir --parents "$POKEMMO_HOME"
+
+              if [ ! -f "$POKEMMO_HOME/.data-path" ] || \
+                [ "$(cat "$POKEMMO_HOME/.data-path")" \
+                  != "$POKEMMO_DATA" ]; then
+                rm -rf "$POKEMMO_HOME/data"
+                mkdir --parents "$POKEMMO_HOME/data/mods"
+                for entry in "$POKEMMO_DATA"/data/*; do
+                  name=$(basename "$entry")
+                  [ "$name" = mods ] ||
+                    ln --symbolic --force --no-dereference "$entry" "$POKEMMO_HOME/data/$name"
+                done
+                printf '%s\n' "$POKEMMO_DATA" >"$POKEMMO_HOME/.data-path"
+              fi
+
+              cd "$POKEMMO_HOME" || exit
+            '';
+          in
+          ''
+            runHook preInstall
+
+            install -D \
+              bin/linux/${if stdenvNoCC.hostPlatform.isAarch64 then "arm64" else "x64"}/* \
+              --target-directory="$out"/bin
+
+            for size in 16 32 128; do
+              install -Dm644 data/icons/"$size"x"$size".png \
+                "$out"/share/icons/hicolor/"$size"x"$size"/apps/pokemmo.png
+            done
+
+            mkdir "$out"/share/pokemmo
+            cp --recursive data "$out"/share/pokemmo
+
+            wrapProgram "$out"/bin/PokeMMO \
+              --set POKEMMO_DATA "$out"/share/pokemmo \
+              --run ${lib.escapeShellArg setupClientHome} \
+              --set-default \
+              EGL_VENDOR_LIBRARY_DIRS "${mesa}/share/glvnd/egl_vendor.d" \
+              --set-default \
+              GSETTINGS_SCHEMA_DIR "${gtk}/share/gsettings-schemas/${gtk.name}/glib-2.0/schemas" \
+              --prefix LD_LIBRARY_PATH : "${
+                lib.makeLibraryPath [
+                  alsa-lib
+                  dbus
+                  gccForLibs
+                  glib
+                  gtk
+                  libGL
+                  libdecor
+                  libdrm
+                  libx11
+                  libxcursor
+                  libxext
+                  libxfixes
+                  libxi
+                  libxkbcommon
+                  libxrandr
+                  libxscrnsaver
+                  libxtst
+                  mesa
+                  wayland
+                ]
+              }"
+
+            runHook postInstall
+          '';
+      }
+  )
+)
diff --git a/pkgs/by-name/po/pokemmo/update.sh b/pkgs/by-name/po/pokemmo/update.sh
new file mode 100755
index 000000000000..1185a3e5fd96
--- /dev/null
+++ b/pkgs/by-name/po/pokemmo/update.sh
@@ -0,0 +1,67 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnused nix python3
+
+set -euo pipefail
+
+cd "$(readlink -e "$(dirname "${BASH_SOURCE[0]}")")"
+
+# Latest client revision, from the same endpoint the official launcher uses
+revision="$(curl -fsSL https://dl.pokemmo.com/live/current/revision.txt)"
+
+# The darwin launcher version is not exposed as a number anywhere; the
+# official darwin download redirects to PokeMMO-vN.dmg, so follow it
+launcher_url="$(curl -fsSI https://pokemmo.com/download_file/8/ |
+  sed -n 's/^[Ll]ocation: *\(.*\)\r\?$/\1/p')"
+launcher_version="$(printf '%s' "$launcher_url" |
+  sed -n 's|.*PokeMMO-v\([0-9][0-9]*\)\.dmg.*|\1|p')"
+
+if [ -z "$launcher_version" ]; then
+  echo "error: could not determine launcher version from $launcher_url" >&2
+  exit 1
+fi
+
+package_nix="$(<package.nix)"
+regex='version = "([0-9]+)";'
+[[ $package_nix =~ $regex ]] && old_revision=${BASH_REMATCH[1]}
+regex='launcherVersion = "([0-9]+)";'
+[[ $package_nix =~ $regex ]] && old_launcher_version=${BASH_REMATCH[1]}
+
+if [[ ${old_revision:-} == "$revision" && ${old_launcher_version:-} == "$launcher_version" ]]; then
+  echo "pokemmo is already up-to-date (revision $revision, launcher version $launcher_version)"
+  exit 0
+fi
+
+echo "Updating pokemmo: revision $old_revision -> $revision, launcher version $old_launcher_version -> $launcher_version"
+
+# The server ignores the r= query parameter, so prefetch from the
+# stable URL. The pinned hash covers the ?r= URL too, since the
+# content is the same.
+prefetch_out="$(nix-prefetch-url --print-path \
+  https://dl.pokemmo.com/live/current/PokeMMO-Client.zip)"
+zip_hash="$(printf '%s\n' "$prefetch_out" | sed -n 1p)"
+zip_store_path="$(printf '%s\n' "$prefetch_out" | sed -n 2p)"
+
+# The zip must contain the revision just fetched
+zip_revision="$(python3 -c '
+import sys, zipfile
+print(zipfile.ZipFile(sys.argv[1]).read("revision.txt").decode().strip())
+' "$zip_store_path")"
+if [ "$zip_revision" != "$revision" ]; then
+  echo "error: zip contains revision $zip_revision, expected $revision" >&2
+  exit 1
+fi
+
+zip_hash="$(nix --extra-experimental-features nix-command hash convert \
+  --hash-algo sha256 --to sri "$zip_hash")"
+
+dmg_hash="$(nix-prefetch-url --quiet \
+  "https://dl.pokemmo.com/PokeMMO-v${launcher_version}.dmg")"
+dmg_hash="$(nix --extra-experimental-features nix-command hash convert \
+  --hash-algo sha256 --to sri "$dmg_hash")"
+
+sed -i \
+  -e "s|  version = \"[0-9][0-9]*\";|  version = \"$revision\";|" \
+  -e "s|  launcherVersion = \"[0-9][0-9]*\";|  launcherVersion = \"$launcher_version\";|" \
+  -e '/PokeMMO-v/{n;s|hash = .*|hash = "'"$dmg_hash"'";|}' \
+  -e '/PokeMMO-Client.zip/{n;s|hash = .*|hash = "'"$zip_hash"'";|}' \
+  package.nix
