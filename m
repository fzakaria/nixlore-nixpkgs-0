From: "sophronesis" <oleksandr.buzynnyi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aimp: init at 6.00.3051
Date: Fri, 20 Mar 2026 23:27:07 +0000
Message-ID: <501789.patch.fafb220d341f@nixpkgs.nixlore.dev>
In-Reply-To: <501789@nixpkgs.nixlore.dev>
References: <501789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501789/commits/fafb220d341fd6298dc71e019deba7644a98cff5
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AIMP is a powerful free audio player, converter and tag editor with
native Linux support. Features include local file playback, NAS, cloud
storage, podcasts, audio conversion, and tag editing.

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 maintainers/maintainer-list.nix  |   6 ++
 pkgs/by-name/ai/aimp/package.nix | 134 +++++++++++++++++++++++++++++++
 2 files changed, 140 insertions(+)
 create mode 100644 pkgs/by-name/ai/aimp/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3c60e66f9aa1..9d58f348c4d8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24948,6 +24948,12 @@
     githubId = 13762043;
     matrix = "@sophie:nue.soopy.moe";
   };
+  sophronesis = {
+    email = "oleksandr.buzynnyi@gmail.com";
+    github = "sophronesis";
+    githubId = 13190573;
+    name = "Oleksandr Buzynnyi";
+  };
   sophrosyne = {
     email = "joshuaortiz@tutanota.com";
     github = "sophrosyne97";
diff --git a/pkgs/by-name/ai/aimp/package.nix b/pkgs/by-name/ai/aimp/package.nix
new file mode 100644
index 000000000000..76e9b35f3809
--- /dev/null
+++ b/pkgs/by-name/ai/aimp/package.nix
@@ -0,0 +1,134 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  dpkg,
+  makeWrapper,
+  wrapGAppsHook3,
+  gtk3,
+  glib,
+  cairo,
+  pango,
+  gdk-pixbuf,
+  atk,
+  harfbuzz,
+  zlib,
+  fontconfig,
+  freetype,
+  sqlite,
+  libx11,
+  libogg,
+  # Runtime-only dependencies (dlopen'd by AIMP from its install directory)
+  alsa-lib,
+  libpulseaudio,
+  curl,
+  libvorbis,
+  soxr,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "aimp";
+  version = "6.00.3051";
+
+  src = fetchurl {
+    url = "https://aimp.ru/files/desktop/builds/aimp_6.00-3051b_amd64.deb";
+    hash = "sha256-vqI/0oDS+Qk3ep01bXbAq+/DD65INzK7xQA8nYWOZ7Y=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+    makeWrapper
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    glib
+    cairo
+    pango
+    gdk-pixbuf
+    atk
+    harfbuzz
+    zlib
+    fontconfig
+    freetype
+    sqlite
+    libx11
+    libogg
+  ];
+
+  # Prevent wrapGAppsHook from wrapping automatically; we do it manually
+  dontWrapGApps = true;
+
+  unpackPhase = ''
+    runHook preUnpack
+    dpkg -x $src .
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,opt/aimp,share}
+
+    # Install main application files
+    cp -r opt/aimp/* $out/opt/aimp/
+
+    # Install bundled shared libraries alongside the binary
+    # (AIMP searches for dlopen'd libraries relative to its executable)
+    cp usr/lib/x86_64-linux-gnu/* $out/opt/aimp/
+
+    # Symlink runtime-only dependencies into the AIMP directory
+    ln -s ${curl.out}/lib/libcurl.so.4 $out/opt/aimp/
+    ln -s ${alsa-lib}/lib/libasound.so.2 $out/opt/aimp/libasound.so
+    ln -s ${libogg}/lib/libogg.so.0 $out/opt/aimp/libogg.so
+    ln -s ${libvorbis}/lib/libvorbis.so.0 $out/opt/aimp/libvorbis.so
+    ln -s ${libvorbis}/lib/libvorbisenc.so.2 $out/opt/aimp/libvorbisenc.so
+    ln -s ${soxr}/lib/libsoxr.so.0 $out/opt/aimp/libsoxr.so
+
+    # Install icons, desktop files, and appdata
+    cp -r usr/share/icons $out/share/
+    cp -r usr/share/applications $out/share/
+    cp -r usr/share/metainfo $out/share/
+
+    # Fix desktop file paths
+    substituteInPlace $out/share/applications/aimp.desktop \
+      --replace-fail "Exec=aimp" "Exec=$out/bin/aimp" \
+      --replace-fail "Exec=/opt/aimp/AIMPac" "Exec=$out/bin/aimpac" \
+      --replace-fail "Exec=/opt/aimp/AIMPate" "Exec=$out/bin/aimpate"
+
+    substituteInPlace $out/share/applications/aimp.utils.converter.desktop \
+      --replace-fail "Exec=/opt/aimp/AIMPac" "Exec=$out/bin/aimpac"
+
+    substituteInPlace $out/share/applications/aimp.utils.tageditor.desktop \
+      --replace-fail "Exec=/opt/aimp/AIMPate" "Exec=$out/bin/aimpate"
+
+    # Remove debug symbol files
+    find $out -name "*.dbgsym" -delete
+
+    # Create wrappers with GTK environment
+    for bin in AIMP AIMPac AIMPate; do
+      lower=$(echo "$bin" | tr '[:upper:]' '[:lower:]')
+      makeWrapper $out/opt/aimp/$bin $out/bin/$lower \
+        "''${gappsWrapperArgs[@]}" \
+        --prefix LD_LIBRARY_PATH : "$out/opt/aimp" \
+        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [
+          libpulseaudio
+        ]}"
+    done
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Powerful free audio player, converter and tag editor";
+    homepage = "https://www.aimp.ru";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ sophronesis ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "aimp";
+  };
+})
