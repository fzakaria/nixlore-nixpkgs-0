From: "Bernard Fortz" <bernard.fortz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bitwig-studio-beta: init at 6.2 Beta 1
Date: Thu, 10 Dec 2026 17:36:00 +0000
Message-ID: <600436.patch.8a6aa8537b12@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/8a6aa8537b12ae79a3dba61dd3c4aac556858ccf
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210173600.a4ISwuRELEkmZcoVmnLZR00DQlrvjYA1T9KQ_0R-MYw@z>

Based on bitwig-studio6, with the following changes:

- The GTK helpers (file dialog, splash screen) now link against gtk4:
  use wrapGAppsHook4 and provide adwaita/hicolor icon themes, which
  GTK4 no longer ships as fallback.
- Set LC_NUMERIC=C: the new SVG renderer parses numbers according to
  the locale, so with a comma decimal separator (fr_BE, de_DE, ...)
  most UI icons are not drawn.

Co-authored-by: Eleina Mironia <ellie@eleina.dev>
---
 .../by-name/bi/bitwig-studio-beta/package.nix | 206 ++++++++++++++++++
 1 file changed, 206 insertions(+)
 create mode 100644 pkgs/by-name/bi/bitwig-studio-beta/package.nix

diff --git a/pkgs/by-name/bi/bitwig-studio-beta/package.nix b/pkgs/by-name/bi/bitwig-studio-beta/package.nix
new file mode 100644
index 000000000000..e6d534d4d4e9
--- /dev/null
+++ b/pkgs/by-name/bi/bitwig-studio-beta/package.nix
@@ -0,0 +1,206 @@
+{
+  adwaita-icon-theme,
+  alsa-lib,
+  atk,
+  autoPatchelfHook,
+  bubblewrap,
+  cairo,
+  dpkg,
+  fetchurl,
+  fontconfig,
+  freetype,
+  gdk-pixbuf,
+  glib,
+  gtk4,
+  harfbuzz,
+  hicolor-icon-theme,
+  lcms,
+  lib,
+  libglvnd,
+  libjack2,
+  libjpeg8,
+  libnghttp2,
+  libudev-zero,
+  libx11,
+  libxcb,
+  libxcb-util,
+  libxcb-wm,
+  libxcursor,
+  libxkbcommon,
+  libxtst,
+  makeBinaryWrapper,
+  pango,
+  pipewire,
+  stdenv,
+  vulkan-loader,
+  wrapGAppsHook4,
+  writeScript,
+  writeShellScript,
+  xcb-imdkit,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "bitwig-studio-beta";
+  version = "6.2-beta1";
+
+  src = fetchurl {
+    name = "bitwig-studio-${finalAttrs.version}.deb";
+    url = "https://www.bitwig.com/dl/Bitwig%20Studio/${builtins.replaceStrings [ "-beta" ] [ "%20Beta%20" ] finalAttrs.version}/installer_linux";
+    hash = "sha256-vwbQDVgh5+Lge2um2iLgli3CUok8sRA9ofmpeHkPl2E=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+    makeBinaryWrapper
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    alsa-lib
+    atk
+    cairo
+    freetype
+    gdk-pixbuf
+    glib
+    gtk4
+    harfbuzz
+    lcms
+    libglvnd
+    (lib.getLib stdenv.cc.cc)
+    libjack2
+    libjpeg8
+    libnghttp2
+    libudev-zero
+    libx11
+    libxcb
+    libxcb-util
+    libxcb-wm
+    libxcursor
+    libxkbcommon
+    libxtst
+    pango
+    pipewire
+    vulkan-loader
+    xcb-imdkit
+    zlib
+  ];
+
+  dontWrapGApps = true; # we only want $gappsWrapperArgs here
+
+  # GTK4 no longer ships fallback icons: provide an icon theme
+  # so that the file chooser and other dialogs render their icons.
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${adwaita-icon-theme}/share:${hicolor-icon-theme}/share"
+    )
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir "$out"
+    cp -r usr/share "$out"
+    cp -r opt/bitwig-studio "$out"/libexec
+
+    # Bitwig includes a copy of libxcb-imdkit.
+    # Removing it will force it to use our version.
+    rm "$out"/libexec/lib/bitwig-studio/libxcb-imdkit.so.1
+
+    runHook postInstall
+  '';
+
+  postFixup =
+    let
+      wrapper = writeShellScript "bitwig-studio" ''
+        set -e
+
+        currentDir="$(cd "$(dirname "$0")" && pwd)"
+        outDir="$(cd "$currentDir/.." && pwd)"
+
+        TMPDIR="$(mktemp --directory)"
+        cp -r "$outDir"/libexec/resources/VampTransforms "$TMPDIR"
+        chmod -R u+w "$TMPDIR/VampTransforms"
+
+        bwrap \
+          --bind / / \
+          --bind "$TMPDIR"/VampTransforms "$outDir"/libexec/resources/VampTransforms \
+          --dev-bind /dev /dev \
+          "$outDir"/libexec/bitwig-studio \
+          || true
+
+        rm -rf "$TMPDIR"
+      '';
+    in
+    ''
+      for e in "$out"/libexec/bin/*gtk*; do
+        if [ -f "$e" ] && [ -x "$e" ]; then
+          wrapProgram "$e" "''${gappsWrapperArgs[@]}"
+        fi
+      done
+
+      install -D ${wrapper} "$out"/bin/bitwig-studio
+      # Bitwig 6.2's SVG renderer parses numbers using the current locale:
+      # with a comma decimal separator (e.g. fr_BE, de_DE), coordinates such
+      # as "9.5" are misread and most UI icons (play, record, ...) are not drawn.
+      # Force a C numeric locale; the UI language is not affected.
+      wrapProgram "$out"/bin/bitwig-studio \
+        --prefix PATH : ${lib.makeBinPath [ bubblewrap ]} \
+        --set LC_NUMERIC C \
+        --prefix LD_LIBRARY_PATH : "${
+          lib.makeLibraryPath [
+            alsa-lib
+            fontconfig
+            freetype
+          ]
+        }"
+    '';
+
+  passthru.updateScript =
+    let
+      currentMajorVersion = lib.versions.major finalAttrs.version;
+      nextMajorVersion = toString (lib.toInt currentMajorVersion + 1);
+    in
+    writeScript "update-bitwig-studio" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p curl common-updater-scripts
+
+      set -euo pipefail
+
+      bitwig_studio_version=$(curl -Ls https://bitwig.com/download | grep -oE '/[^/a-zA-Z][0-9.]+/' | head -n1 | tr -d '/')
+
+      if [[ ''${bitwig_studio_version/.*/} -gt ${currentMajorVersion} ]]; then
+        echo "Bitwig Studio ${currentMajorVersion} has stopped receiving updates due to ${nextMajorVersion} being out." >&2
+        echo "The latest version is: $bitwig_studio_version" >&2
+        exit 1
+      fi
+
+      pkg_hash=$(nix-prefetch-url https://bitwig.com/dl/Bitwig%20Studio/"$bitwig_studio_version"/installer_linux)
+      pkg_hash=$(nix --extra-experimental-features nix-command hash convert "sha256:$pkg_hash")
+      update-source-version bitwig-studio6 "$bitwig_studio_version" "$pkg_hash" --system=x86_64-linux --ignore-same-version
+    '';
+
+  meta = {
+    description = "Digital audio workstation";
+    longDescription = ''
+      Bitwig Studio is a multi-platform music-creation system for
+      production, performance and DJing, with a focus on flexible
+      editing tools and a super-fast workflow.
+    '';
+    homepage = "https://www.bitwig.com/";
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [
+      bfortz
+      eleina
+      michalrus
+      mrVanDalo
+    ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    mainProgram = "bitwig-studio";
+  };
+})
