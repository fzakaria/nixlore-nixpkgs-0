From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plexamp: migrate to by-name
Date: Thu, 09 Oct 2025 14:48:46 +0000
Message-ID: <450328.patch.d9cbf28ebdc1@nixpkgs.nixlore.dev>
In-Reply-To: <450328@nixpkgs.nixlore.dev>
References: <450328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450328/commits/d9cbf28ebdc17761335e6d8a2a304d24f266cf2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/plexamp/default.nix   | 50 -----------------
 .../audio/plexamp/update-plexamp.sh           | 55 -------------------
 pkgs/by-name/pl/plexamp/package.nix           | 50 +++++++++++++++++
 pkgs/by-name/pl/plexamp/update-plexamp.sh     | 55 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 105 insertions(+), 107 deletions(-)
 delete mode 100644 pkgs/applications/audio/plexamp/default.nix
 delete mode 100755 pkgs/applications/audio/plexamp/update-plexamp.sh
 create mode 100644 pkgs/by-name/pl/plexamp/package.nix
 create mode 100755 pkgs/by-name/pl/plexamp/update-plexamp.sh

diff --git a/pkgs/applications/audio/plexamp/default.nix b/pkgs/applications/audio/plexamp/default.nix
deleted file mode 100644
index d3eee3c7651e..000000000000
--- a/pkgs/applications/audio/plexamp/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  fetchurl,
-  appimageTools,
-  makeWrapper,
-}:
-
-let
-  pname = "plexamp";
-  version = "4.13.0";
-
-  src = fetchurl {
-    url = "https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}.AppImage";
-    name = "${pname}-${version}.AppImage";
-    hash = "sha512-3Blgl3t21hH6lgDe5u3vy3I/3k9b4VM1CvoZg2oashkGXSDwV8q7MATN9YjsBgWysNXwdm7nQ/yrFQ7DiRfdYg==";
-  };
-
-  appimageContents = appimageTools.extractType2 {
-    inherit pname version src;
-  };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
-  extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/plexamp.desktop $out/share/applications/plexamp.desktop
-    install -m 444 -D ${appimageContents}/plexamp.svg \
-      $out/share/icons/hicolor/scalable/apps/plexamp.svg
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
-    source "${makeWrapper}/nix-support/setup-hook"
-    wrapProgram "$out/bin/plexamp" \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
-  '';
-
-  passthru.updateScript = ./update-plexamp.sh;
-
-  meta = with lib; {
-    description = "Beautiful Plex music player for audiophiles, curators, and hipsters";
-    homepage = "https://plexamp.com/";
-    changelog = "https://forums.plex.tv/t/plexamp-release-notes/221280/82";
-    license = licenses.unfree;
-    maintainers = with maintainers; [
-      killercup
-      redhawk
-      synthetica
-    ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/applications/audio/plexamp/update-plexamp.sh b/pkgs/applications/audio/plexamp/update-plexamp.sh
deleted file mode 100755
index 44ad9b925014..000000000000
--- a/pkgs/applications/audio/plexamp/update-plexamp.sh
+++ /dev/null
@@ -1,55 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -p yq bash curl bc ripgrep
-#! nix-shell -i bash
-
-set -Eeuxo pipefail
-
-cleanup() {
-  rm -rf "$TMPDIR"
-}
-
-trap cleanup EXIT
-
-ROOT="$(dirname "$(readlink -f "$0")")"
-if [ ! -f "$ROOT/default.nix" ]; then
-  echo "ERROR: cannot find default.nix in $ROOT"
-  exit 1
-fi
-
-if [ "$(basename "$ROOT")" != plexamp ]; then
-  echo "ERROR: folder not named plexamp"
-  exit 1
-fi
-
-TMPDIR="$(mktemp -d)"
-
-VERSION_FILE="$TMPDIR/version.yml"
-VERSION_URL="https://plexamp.plex.tv/plexamp.plex.tv/desktop/latest-linux.yml"
-curl "$VERSION_URL" -o "$VERSION_FILE"
-
-VERSION="$(yq -r .version "$VERSION_FILE")"
-SHA512="$(yq -r .sha512 "$VERSION_FILE")"
-
-DEFAULT_NIX="$ROOT/default.nix"
-WORKING_NIX="$TMPDIR/default.nix"
-cp "$DEFAULT_NIX" "$WORKING_NIX"
-
-sed -i "s@version = .*;@version = \"$VERSION\";@g" "$WORKING_NIX"
-
-if diff "$DEFAULT_NIX" "$WORKING_NIX"; then
-  echo "WARNING: no changes"
-  exit 0
-fi
-
-# update sha hash (convenietly provided)
-sed -i "s@hash.* = .*;@hash = \"sha512-$SHA512\";@g" "$WORKING_NIX"
-
-# update the changelog ("just" increment the number)
-# manually check that the changelog corresponds to our Plexamp version
-CHANGELOG_URL=$(rg --only-matching 'changelog = "(.+)";' --replace '$1' $WORKING_NIX)
-CHANGELOG_NUMBER=$(rg --only-matching '.*/([0-9]+)' --replace '$1' <<< $CHANGELOG_URL)
-NEXT_CHANGELOG=$(($CHANGELOG_NUMBER + 1))
-NEXT_URL=$(rg --only-matching '(.*)/[0-9]+' --replace "\$1/$NEXT_CHANGELOG" <<< $CHANGELOG_URL)
-sed -i "s@changelog = \".*\";@changelog = \"$NEXT_URL\";@" $WORKING_NIX
-
-mv $WORKING_NIX $DEFAULT_NIX
diff --git a/pkgs/by-name/pl/plexamp/package.nix b/pkgs/by-name/pl/plexamp/package.nix
new file mode 100644
index 000000000000..d3eee3c7651e
--- /dev/null
+++ b/pkgs/by-name/pl/plexamp/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchurl,
+  appimageTools,
+  makeWrapper,
+}:
+
+let
+  pname = "plexamp";
+  version = "4.13.0";
+
+  src = fetchurl {
+    url = "https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}.AppImage";
+    name = "${pname}-${version}.AppImage";
+    hash = "sha512-3Blgl3t21hH6lgDe5u3vy3I/3k9b4VM1CvoZg2oashkGXSDwV8q7MATN9YjsBgWysNXwdm7nQ/yrFQ7DiRfdYg==";
+  };
+
+  appimageContents = appimageTools.extractType2 {
+    inherit pname version src;
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/plexamp.desktop $out/share/applications/plexamp.desktop
+    install -m 444 -D ${appimageContents}/plexamp.svg \
+      $out/share/icons/hicolor/scalable/apps/plexamp.svg
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace 'Exec=AppRun' 'Exec=${pname}'
+    source "${makeWrapper}/nix-support/setup-hook"
+    wrapProgram "$out/bin/plexamp" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+  '';
+
+  passthru.updateScript = ./update-plexamp.sh;
+
+  meta = with lib; {
+    description = "Beautiful Plex music player for audiophiles, curators, and hipsters";
+    homepage = "https://plexamp.com/";
+    changelog = "https://forums.plex.tv/t/plexamp-release-notes/221280/82";
+    license = licenses.unfree;
+    maintainers = with maintainers; [
+      killercup
+      redhawk
+      synthetica
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/by-name/pl/plexamp/update-plexamp.sh b/pkgs/by-name/pl/plexamp/update-plexamp.sh
new file mode 100755
index 000000000000..e241d92b5d87
--- /dev/null
+++ b/pkgs/by-name/pl/plexamp/update-plexamp.sh
@@ -0,0 +1,55 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -p yq bash curl bc ripgrep
+#! nix-shell -i bash
+
+set -Eeuxo pipefail
+
+cleanup() {
+  rm -rf "$TMPDIR"
+}
+
+trap cleanup EXIT
+
+ROOT="$(dirname "$(readlink -f "$0")")"
+if [ ! -f "$ROOT/package.nix" ]; then
+  echo "ERROR: cannot find package.nix in $ROOT"
+  exit 1
+fi
+
+if [ "$(basename "$ROOT")" != plexamp ]; then
+  echo "ERROR: folder not named plexamp"
+  exit 1
+fi
+
+TMPDIR="$(mktemp -d)"
+
+VERSION_FILE="$TMPDIR/version.yml"
+VERSION_URL="https://plexamp.plex.tv/plexamp.plex.tv/desktop/latest-linux.yml"
+curl "$VERSION_URL" -o "$VERSION_FILE"
+
+VERSION="$(yq -r .version "$VERSION_FILE")"
+SHA512="$(yq -r .sha512 "$VERSION_FILE")"
+
+DEFAULT_NIX="$ROOT/package.nix"
+WORKING_NIX="$TMPDIR/package.nix"
+cp "$DEFAULT_NIX" "$WORKING_NIX"
+
+sed -i "s@version = .*;@version = \"$VERSION\";@g" "$WORKING_NIX"
+
+if diff "$DEFAULT_NIX" "$WORKING_NIX"; then
+  echo "WARNING: no changes"
+  exit 0
+fi
+
+# update sha hash (convenietly provided)
+sed -i "s@hash.* = .*;@hash = \"sha512-$SHA512\";@g" "$WORKING_NIX"
+
+# update the changelog ("just" increment the number)
+# manually check that the changelog corresponds to our Plexamp version
+CHANGELOG_URL=$(rg --only-matching 'changelog = "(.+)";' --replace '$1' $WORKING_NIX)
+CHANGELOG_NUMBER=$(rg --only-matching '.*/([0-9]+)' --replace '$1' <<< $CHANGELOG_URL)
+NEXT_CHANGELOG=$(($CHANGELOG_NUMBER + 1))
+NEXT_URL=$(rg --only-matching '(.*)/[0-9]+' --replace "\$1/$NEXT_CHANGELOG" <<< $CHANGELOG_URL)
+sed -i "s@changelog = \".*\";@changelog = \"$NEXT_URL\";@" $WORKING_NIX
+
+mv $WORKING_NIX $DEFAULT_NIX
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9a1c7a5c4ce0..1d9606cd310c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12225,8 +12225,6 @@ with pkgs;
 
   pineapple-pictures = qt6Packages.callPackage ../applications/graphics/pineapple-pictures { };
 
-  plexamp = callPackage ../applications/audio/plexamp { };
-
   plex-mpv-shim = python3Packages.callPackage ../applications/video/plex-mpv-shim { };
 
   plover = recurseIntoAttrs (libsForQt5.callPackage ../applications/misc/plover { });
