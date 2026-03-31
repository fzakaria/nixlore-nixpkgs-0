From: "JacquesHumule" <github@jakumule.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwig-studio: move to pkgs/by-name
Date: Tue, 31 Mar 2026 14:09:54 +0000
Message-ID: <505361.patch.a47e894e0b3f@nixpkgs.nixlore.dev>
In-Reply-To: <505361@nixpkgs.nixlore.dev>
References: <505361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505361/commits/a47e894e0b3fb1796346002da7143cf999422884
X-GitHub-Login: jakumule
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/bitwig-studio/bitwig-studio4.nix    | 130 ----------------
 .../audio/bitwig-studio/bitwig-studio5.nix    | 146 ------------------
 .../audio/bitwig-studio/bitwig-wrapper.nix    |  49 ------
 pkgs/by-name/bi/bitwig-studio4/package.nix    | 130 ++++++++++++++++
 .../bitwig-studio5-unwrapped.nix              | 145 +++++++++++++++++
 pkgs/by-name/bi/bitwig-studio5/package.nix    |  52 +++++++
 pkgs/top-level/all-packages.nix               |  13 --
 7 files changed, 327 insertions(+), 338 deletions(-)
 delete mode 100644 pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
 delete mode 100644 pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
 delete mode 100644 pkgs/applications/audio/bitwig-studio/bitwig-wrapper.nix
 create mode 100644 pkgs/by-name/bi/bitwig-studio4/package.nix
 create mode 100644 pkgs/by-name/bi/bitwig-studio5/bitwig-studio5-unwrapped.nix
 create mode 100644 pkgs/by-name/bi/bitwig-studio5/package.nix

diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
deleted file mode 100644
index 5b70b7a10e89..000000000000
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
+++ /dev/null
@@ -1,130 +0,0 @@
-{
-  stdenv,
-  fetchurl,
-  alsa-lib,
-  cairo,
-  dpkg,
-  ffmpeg,
-  freetype,
-  gdk-pixbuf,
-  glib,
-  gtk3,
-  lib,
-  libglvnd,
-  libjack2,
-  libjpeg,
-  libxkbcommon,
-  makeWrapper,
-  pipewire,
-  pulseaudio,
-  wrapGAppsHook3,
-  xdg-utils,
-  libxcb-util,
-  libxcb-wm,
-  libxtst,
-  libxcursor,
-  libx11,
-  libxcb,
-  zlib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "bitwig-studio";
-  version = "4.4.10";
-
-  src = fetchurl {
-    url = "https://downloads.bitwig.com/stable/${version}/${pname}-${version}.deb";
-    sha256 = "sha256-gtQ1mhXk0AqGidZk5TCzSR58pD1JJoELMBmELtqyb4U=";
-  };
-
-  nativeBuildInputs = [
-    dpkg
-    makeWrapper
-    wrapGAppsHook3
-  ];
-
-  dontBuild = true;
-  dontWrapGApps = true; # we only want $gappsWrapperArgs here
-
-  buildInputs = [
-    alsa-lib
-    cairo
-    freetype
-    gdk-pixbuf
-    glib
-    gtk3
-    libglvnd
-    libjack2
-    # libjpeg8 is required for converting jpeg's to colour palettes
-    libjpeg
-    libxcb
-    libxcursor
-    libx11
-    libxtst
-    libxkbcommon
-    pipewire
-    pulseaudio
-    (lib.getLib stdenv.cc.cc)
-    libxcb-util
-    libxcb-wm
-    zlib
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    cp -r opt/bitwig-studio $out/libexec
-    ln -s $out/libexec/bitwig-studio $out/bin/bitwig-studio
-    cp -r usr/share $out/share
-    substitute usr/share/applications/com.bitwig.BitwigStudio.desktop \
-      $out/share/applications/com.bitwig.BitwigStudio.desktop \
-      --replace-fail "Exec=bitwig-studio" "Exec=$out/bin/bitwig-studio"
-
-      runHook postInstall
-  '';
-
-  postFixup = ''
-    # patchelf fails to set rpath on BitwigStudioEngine, so we use
-    # the LD_LIBRARY_PATH way
-
-    find $out -type f -executable \
-      -not -name '*.so.*' \
-      -not -name '*.so' \
-      -not -name '*.jar' \
-      -not -name 'jspawnhelper' \
-      -not -path '*/resources/*' | \
-    while IFS= read -r f ; do
-      patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $f
-      # make xdg-open overrideable at runtime
-      wrapProgram $f \
-        "''${gappsWrapperArgs[@]}" \
-        --prefix PATH : "${lib.makeBinPath [ ffmpeg ]}" \
-        --suffix PATH : "${lib.makeBinPath [ xdg-utils ]}" \
-        --suffix LD_LIBRARY_PATH : "${lib.strings.makeLibraryPath buildInputs}"
-    done
-
-    find $out -type f -executable -name 'jspawnhelper' | \
-    while IFS= read -r f ; do
-      patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $f
-    done
-  '';
-
-  meta = {
-    description = "Digital audio workstation";
-    longDescription = ''
-      Bitwig Studio is a multi-platform music-creation system for
-      production, performance and DJing, with a focus on flexible
-      editing tools and a super-fast workflow.
-    '';
-    homepage = "https://www.bitwig.com/";
-    license = lib.licenses.unfree;
-    platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [
-      bfortz
-      michalrus
-      mrVanDalo
-    ];
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-  };
-}
diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
deleted file mode 100644
index 44689e616fe0..000000000000
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
+++ /dev/null
@@ -1,146 +0,0 @@
-{
-  stdenv,
-  fetchurl,
-  alsa-lib,
-  atk,
-  cairo,
-  dpkg,
-  ffmpeg,
-  freetype,
-  gdk-pixbuf,
-  glib,
-  gtk3,
-  harfbuzz,
-  lcms,
-  lib,
-  libglvnd,
-  libjack2,
-  libjpeg,
-  libnghttp2,
-  libudev-zero,
-  libxkbcommon,
-  makeWrapper,
-  pango,
-  pipewire,
-  vulkan-loader,
-  wrapGAppsHook3,
-  xcb-imdkit,
-  xdg-utils,
-  libxcb-util,
-  libxcb-wm,
-  libxtst,
-  libxcursor,
-  libx11,
-  libxcb,
-  zlib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "bitwig-studio-unwrapped";
-  version = "5.3.13";
-
-  src = fetchurl {
-    name = "bitwig-studio-${version}.deb";
-    url = "https://www.bitwig.com/dl/Bitwig%20Studio/${version}/installer_linux/";
-    hash = "sha256-tx+Dz9fTm4DIobwLa055ZOCMG+tU7vQl11NFnEKMAno=";
-  };
-
-  nativeBuildInputs = [
-    dpkg
-    makeWrapper
-    wrapGAppsHook3
-  ];
-
-  dontBuild = true;
-  dontWrapGApps = true; # we only want $gappsWrapperArgs here
-
-  buildInputs = [
-    alsa-lib
-    atk
-    cairo
-    freetype
-    gdk-pixbuf
-    glib
-    gtk3
-    harfbuzz
-    lcms
-    libglvnd
-    libjack2
-    # libjpeg8 is required for converting jpeg's to colour palettes
-    libjpeg
-    libnghttp2
-    libxcb
-    libxcursor
-    libx11
-    libxtst
-    libxkbcommon
-    libudev-zero
-    pango
-    pipewire
-    (lib.getLib stdenv.cc.cc)
-    vulkan-loader
-    xcb-imdkit
-    libxcb-util
-    libxcb-wm
-    zlib
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    cp -r opt/bitwig-studio $out/libexec
-    ln -s $out/libexec/bitwig-studio $out/bin/bitwig-studio
-    cp -r usr/share $out/share
-
-    # Bitwig includes a copy of libxcb-imdkit.
-    # Removing it will force it to use our version.
-    rm $out/libexec/lib/bitwig-studio/libxcb-imdkit.so.1
-
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    # patchelf fails to set rpath on BitwigStudioEngine, so we use
-    # the LD_LIBRARY_PATH way
-
-    find $out -type f -executable \
-      -not -name '*.so.*' \
-      -not -name '*.so' \
-      -not -name '*.jar' \
-      -not -name 'jspawnhelper' \
-      -not -path '*/resources/*' | \
-    while IFS= read -r f ; do
-      patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $f
-      # make xdg-open overrideable at runtime
-      wrapProgram $f \
-        "''${gappsWrapperArgs[@]}" \
-        --prefix PATH : "${lib.makeBinPath [ ffmpeg ]}" \
-        --suffix PATH : "${lib.makeBinPath [ xdg-utils ]}" \
-        --suffix LD_LIBRARY_PATH : "${lib.strings.makeLibraryPath buildInputs}"
-    done
-
-    find $out -type f -executable -name 'jspawnhelper' | \
-    while IFS= read -r f ; do
-      patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $f
-    done
-  '';
-
-  meta = {
-    description = "Digital audio workstation";
-    longDescription = ''
-      Bitwig Studio is a multi-platform music-creation system for
-      production, performance and DJing, with a focus on flexible
-      editing tools and a super-fast workflow.
-    '';
-    homepage = "https://www.bitwig.com/";
-    license = lib.licenses.unfree;
-    platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [
-      bfortz
-      michalrus
-      mrVanDalo
-    ];
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-  };
-}
diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-wrapper.nix b/pkgs/applications/audio/bitwig-studio/bitwig-wrapper.nix
deleted file mode 100644
index 0bda040b093c..000000000000
--- a/pkgs/applications/audio/bitwig-studio/bitwig-wrapper.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  stdenv,
-  bubblewrap,
-  mktemp,
-  writeShellScript,
-  bitwig-studio-unwrapped,
-}:
-stdenv.mkDerivation {
-  inherit (bitwig-studio-unwrapped) version;
-
-  pname = "bitwig-studio";
-
-  dontUnpack = true;
-  dontConfigure = true;
-  dontBuild = true;
-  dontPatchELF = true;
-  dontStrip = true;
-
-  installPhase =
-    let
-      wrapper = writeShellScript "bitwig-studio" ''
-        set -e
-
-        echo "Creating temporary directory"
-        TMPDIR=$(${mktemp}/bin/mktemp --directory)
-        echo "Temporary directory: $TMPDIR"
-        echo "Copying default Vamp Plugin settings"
-        cp -r ${bitwig-studio-unwrapped}/libexec/resources/VampTransforms $TMPDIR
-        echo "Changing permissions to be writable"
-        chmod -R u+w $TMPDIR/VampTransforms
-
-        echo "Starting Bitwig Studio in Bubblewrap Environment"
-        ${bubblewrap}/bin/bwrap \
-          --bind / / \
-          --bind $TMPDIR/VampTransforms ${bitwig-studio-unwrapped}/libexec/resources/VampTransforms \
-          --dev-bind /dev /dev \
-          ${bitwig-studio-unwrapped}/bin/bitwig-studio \
-          || true
-
-        echo "Bitwig exited, removing temporary directory"
-        rm -rf $TMPDIR
-      '';
-    in
-    ''
-      mkdir -p $out/bin
-      cp ${wrapper} $out/bin/bitwig-studio
-      cp -r ${bitwig-studio-unwrapped}/share $out
-    '';
-}
diff --git a/pkgs/by-name/bi/bitwig-studio4/package.nix b/pkgs/by-name/bi/bitwig-studio4/package.nix
new file mode 100644
index 000000000000..5b70b7a10e89
--- /dev/null
+++ b/pkgs/by-name/bi/bitwig-studio4/package.nix
@@ -0,0 +1,130 @@
+{
+  stdenv,
+  fetchurl,
+  alsa-lib,
+  cairo,
+  dpkg,
+  ffmpeg,
+  freetype,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  lib,
+  libglvnd,
+  libjack2,
+  libjpeg,
+  libxkbcommon,
+  makeWrapper,
+  pipewire,
+  pulseaudio,
+  wrapGAppsHook3,
+  xdg-utils,
+  libxcb-util,
+  libxcb-wm,
+  libxtst,
+  libxcursor,
+  libx11,
+  libxcb,
+  zlib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "bitwig-studio";
+  version = "4.4.10";
+
+  src = fetchurl {
+    url = "https://downloads.bitwig.com/stable/${version}/${pname}-${version}.deb";
+    sha256 = "sha256-gtQ1mhXk0AqGidZk5TCzSR58pD1JJoELMBmELtqyb4U=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    makeWrapper
+    wrapGAppsHook3
+  ];
+
+  dontBuild = true;
+  dontWrapGApps = true; # we only want $gappsWrapperArgs here
+
+  buildInputs = [
+    alsa-lib
+    cairo
+    freetype
+    gdk-pixbuf
+    glib
+    gtk3
+    libglvnd
+    libjack2
+    # libjpeg8 is required for converting jpeg's to colour palettes
+    libjpeg
+    libxcb
+    libxcursor
+    libx11
+    libxtst
+    libxkbcommon
+    pipewire
+    pulseaudio
+    (lib.getLib stdenv.cc.cc)
+    libxcb-util
+    libxcb-wm
+    zlib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp -r opt/bitwig-studio $out/libexec
+    ln -s $out/libexec/bitwig-studio $out/bin/bitwig-studio
+    cp -r usr/share $out/share
+    substitute usr/share/applications/com.bitwig.BitwigStudio.desktop \
+      $out/share/applications/com.bitwig.BitwigStudio.desktop \
+      --replace-fail "Exec=bitwig-studio" "Exec=$out/bin/bitwig-studio"
+
+      runHook postInstall
+  '';
+
+  postFixup = ''
+    # patchelf fails to set rpath on BitwigStudioEngine, so we use
+    # the LD_LIBRARY_PATH way
+
+    find $out -type f -executable \
+      -not -name '*.so.*' \
+      -not -name '*.so' \
+      -not -name '*.jar' \
+      -not -name 'jspawnhelper' \
+      -not -path '*/resources/*' | \
+    while IFS= read -r f ; do
+      patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $f
+      # make xdg-open overrideable at runtime
+      wrapProgram $f \
+        "''${gappsWrapperArgs[@]}" \
+        --prefix PATH : "${lib.makeBinPath [ ffmpeg ]}" \
+        --suffix PATH : "${lib.makeBinPath [ xdg-utils ]}" \
+        --suffix LD_LIBRARY_PATH : "${lib.strings.makeLibraryPath buildInputs}"
+    done
+
+    find $out -type f -executable -name 'jspawnhelper' | \
+    while IFS= read -r f ; do
+      patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $f
+    done
+  '';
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
+      michalrus
+      mrVanDalo
+    ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+}
diff --git a/pkgs/by-name/bi/bitwig-studio5/bitwig-studio5-unwrapped.nix b/pkgs/by-name/bi/bitwig-studio5/bitwig-studio5-unwrapped.nix
new file mode 100644
index 000000000000..e3f1d8cb71e5
--- /dev/null
+++ b/pkgs/by-name/bi/bitwig-studio5/bitwig-studio5-unwrapped.nix
@@ -0,0 +1,145 @@
+{
+  stdenv,
+  fetchurl,
+  alsa-lib,
+  atk,
+  cairo,
+  dpkg,
+  ffmpeg,
+  freetype,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  harfbuzz,
+  lcms,
+  lib,
+  libglvnd,
+  libjack2,
+  libjpeg,
+  libnghttp2,
+  libudev-zero,
+  libxkbcommon,
+  makeWrapper,
+  pango,
+  pipewire,
+  vulkan-loader,
+  wrapGAppsHook3,
+  xcb-imdkit,
+  xdg-utils,
+  libxcb-util,
+  libxcb-wm,
+  libxtst,
+  libxcursor,
+  libx11,
+  libxcb,
+  zlib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "bitwig-studio-unwrapped";
+  version = "5.3.13";
+
+  src = fetchurl {
+    url = "https://www.bitwig.com/dl/Bitwig%20Studio/${version}/installer_linux/bitwig-studio-${version}.deb";
+    hash = "sha256-tx+Dz9fTm4DIobwLa055ZOCMG+tU7vQl11NFnEKMAno=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    makeWrapper
+    wrapGAppsHook3
+  ];
+
+  dontBuild = true;
+  dontWrapGApps = true; # we only want $gappsWrapperArgs here
+
+  buildInputs = [
+    alsa-lib
+    atk
+    cairo
+    freetype
+    gdk-pixbuf
+    glib
+    gtk3
+    harfbuzz
+    lcms
+    libglvnd
+    libjack2
+    # libjpeg8 is required for converting jpeg's to colour palettes
+    libjpeg
+    libnghttp2
+    libxcb
+    libxcursor
+    libx11
+    libxtst
+    libxkbcommon
+    libudev-zero
+    pango
+    pipewire
+    (lib.getLib stdenv.cc.cc)
+    vulkan-loader
+    xcb-imdkit
+    libxcb-util
+    libxcb-wm
+    zlib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp -r opt/bitwig-studio $out/libexec
+    ln -s $out/libexec/bitwig-studio $out/bin/bitwig-studio
+    cp -r usr/share $out/share
+
+    # Bitwig includes a copy of libxcb-imdkit.
+    # Removing it will force it to use our version.
+    rm $out/libexec/lib/bitwig-studio/libxcb-imdkit.so.1
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    # patchelf fails to set rpath on BitwigStudioEngine, so we use
+    # the LD_LIBRARY_PATH way
+
+    find $out -type f -executable \
+      -not -name '*.so.*' \
+      -not -name '*.so' \
+      -not -name '*.jar' \
+      -not -name 'jspawnhelper' \
+      -not -path '*/resources/*' | \
+    while IFS= read -r f ; do
+      patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $f
+      # make xdg-open overrideable at runtime
+      wrapProgram $f \
+        "''${gappsWrapperArgs[@]}" \
+        --prefix PATH : "${lib.makeBinPath [ ffmpeg ]}" \
+        --suffix PATH : "${lib.makeBinPath [ xdg-utils ]}" \
+        --suffix LD_LIBRARY_PATH : "${lib.strings.makeLibraryPath buildInputs}"
+    done
+
+    find $out -type f -executable -name 'jspawnhelper' | \
+    while IFS= read -r f ; do
+      patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $f
+    done
+  '';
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
+      michalrus
+      mrVanDalo
+    ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+}
diff --git a/pkgs/by-name/bi/bitwig-studio5/package.nix b/pkgs/by-name/bi/bitwig-studio5/package.nix
new file mode 100644
index 000000000000..5e6c516f819f
--- /dev/null
+++ b/pkgs/by-name/bi/bitwig-studio5/package.nix
@@ -0,0 +1,52 @@
+{
+  stdenv,
+  bubblewrap,
+  mktemp,
+  writeShellScript,
+  callPackage,
+}:
+let
+  bitwig-studio-unwrapped = callPackage ./bitwig-studio5-unwrapped.nix { };
+in
+stdenv.mkDerivation {
+  inherit (bitwig-studio-unwrapped) version;
+
+  pname = "bitwig-studio";
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontPatchELF = true;
+  dontStrip = true;
+
+  installPhase =
+    let
+      wrapper = writeShellScript "bitwig-studio" ''
+        set -e
+
+        echo "Creating temporary directory"
+        TMPDIR=$(${mktemp}/bin/mktemp --directory)
+        echo "Temporary directory: $TMPDIR"
+        echo "Copying default Vamp Plugin settings"
+        cp -r ${bitwig-studio-unwrapped}/libexec/resources/VampTransforms $TMPDIR
+        echo "Changing permissions to be writable"
+        chmod -R u+w $TMPDIR/VampTransforms
+
+        echo "Starting Bitwig Studio in Bubblewrap Environment"
+        ${bubblewrap}/bin/bwrap \
+          --bind / / \
+          --bind $TMPDIR/VampTransforms ${bitwig-studio-unwrapped}/libexec/resources/VampTransforms \
+          --dev-bind /dev /dev \
+          ${bitwig-studio-unwrapped}/bin/bitwig-studio \
+          || true
+
+        echo "Bitwig exited, removing temporary directory"
+        rm -rf $TMPDIR
+      '';
+    in
+    ''
+      mkdir -p $out/bin
+      cp ${wrapper} $out/bin/bitwig-studio
+      cp -r ${bitwig-studio-unwrapped}/share $out
+    '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ed292aa4350a..b9d9f88f44ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9515,19 +9515,6 @@ with pkgs;
     callPackage ../applications/science/electronics/bitscope/packages.nix { }
   );
 
-  bitwig-studio4 = callPackage ../applications/audio/bitwig-studio/bitwig-studio4.nix {
-    libjpeg = libjpeg8;
-  };
-  bitwig-studio5-unwrapped = callPackage ../applications/audio/bitwig-studio/bitwig-studio5.nix {
-    libjpeg = libjpeg8;
-  };
-
-  bitwig-studio5 = callPackage ../applications/audio/bitwig-studio/bitwig-wrapper.nix {
-    bitwig-studio-unwrapped = bitwig-studio5-unwrapped;
-  };
-
-  bitwig-studio = bitwig-studio5;
-
   blucontrol = callPackage ../applications/misc/blucontrol/wrapper.nix {
     inherit (haskellPackages) ghcWithPackages;
   };
