From: =?utf-8?b?zrt4Lng=?= <44802527+corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ut2004: init at OldUnreal patch 3374-preview-23
Date: Mon, 11 May 2026 17:09:52 +0000
Message-ID: <519077.patch.e746bfdc57ff@nixpkgs.nixlore.dev>
In-Reply-To: <519077@nixpkgs.nixlore.dev>
References: <519077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519077/commits/e746bfdc57ff384edb99555296373157f6474f86
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ut/ut2004/data.nix     |  50 ++++++++
 pkgs/by-name/ut/ut2004/game.nix     | 173 ++++++++++++++++++++++++++++
 pkgs/by-name/ut/ut2004/image.nix    |  40 +++++++
 pkgs/by-name/ut/ut2004/package.nix  |   3 +
 pkgs/by-name/ut/ut2004/packages.nix |  10 ++
 pkgs/top-level/all-packages.nix     |   2 +
 6 files changed, 278 insertions(+)
 create mode 100644 pkgs/by-name/ut/ut2004/data.nix
 create mode 100644 pkgs/by-name/ut/ut2004/game.nix
 create mode 100644 pkgs/by-name/ut/ut2004/image.nix
 create mode 100644 pkgs/by-name/ut/ut2004/package.nix
 create mode 100644 pkgs/by-name/ut/ut2004/packages.nix

diff --git a/pkgs/by-name/ut/ut2004/data.nix b/pkgs/by-name/ut/ut2004/data.nix
new file mode 100644
index 000000000000..05117acd2b9a
--- /dev/null
+++ b/pkgs/by-name/ut/ut2004/data.nix
@@ -0,0 +1,50 @@
+{
+  fetchurl,
+  lib,
+  libarchive,
+  stdenv,
+  unshield,
+  ut2004Packages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  name = "ut2004-data";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    libarchive
+    unshield
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    mkdir cabs
+    bsdtar -xvf "${ut2004Packages.image}/ut2004.iso" -C cabs --strip-components 1 'Disk?/*.cab' 'Disk?/*.hdr'
+    unshield -d data x cabs/data1.cab
+
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mv data $out
+
+    runHook preInstall
+  '';
+
+  meta = {
+    description = "Unreal Tournament 2004 CD content provided by OldUnreal";
+    homepage = "https://oldunreal.com/downloads/ut2004/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ corps-fini ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/ut/ut2004/game.nix b/pkgs/by-name/ut/ut2004/game.nix
new file mode 100644
index 000000000000..5592495bc96d
--- /dev/null
+++ b/pkgs/by-name/ut/ut2004/game.nix
@@ -0,0 +1,173 @@
+{
+  autoPatchelfHook,
+  copyDesktopItems,
+  fetchurl,
+  imagemagick,
+  lib,
+  libGL,
+  libarchive,
+  makeDesktopItem,
+  openal,
+  sdl3,
+  stdenv,
+  ut2004Packages,
+}:
+
+let
+  gameData = ut2004Packages.data;
+  patch-version = "3374-preview-23";
+  systemDir =
+    {
+      aarch64-linux = "SystemARM64";
+      x86_64-linux = "System";
+    }
+    .${stdenv.hostPlatform.system} or (throw "Unsupported platform: ${stdenv.hostPlatform.system}");
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ut2004";
+  version = patch-version;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://github.com/OldUnreal/UT2004Patches/releases/download/${patch-version}/OldUnreal-UT2004Patch3374-Linux-094b94dc.tar.bz2";
+    hash = "sha256-F56kPIgxv/FHAFhQzTc8DsK3Dc9vhBwhCcFSXvEa1NM=";
+  };
+
+  buildInputs = [
+    gameData
+    libGL
+    openal
+    sdl3
+  ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+    imagemagick
+    libarchive
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    # Install files to their (relative) final location.
+    # https://github.com/OldUnreal/FullGameInstallers/blob/748525188b80f47138f19af6c8c6899230cb214e/Linux/install-ut2004.sh#L2087-L2155.
+    mkdir -p ut2004/System
+
+    for folder in Animations Benchmark ForceFeedback Help KarmaData Maps Music StaticMeshes Textures Web; do
+      cp --no-preserve=mode -vrs ${gameData}/"All_$folder" ut2004/"$folder"
+    done
+
+    cp --no-preserve=mode -vrs ${gameData}/English_Manual ut2004/Manual
+    cp --no-preserve=mode -vrs ${gameData}/English_Sounds_Speech_System_Help/Sounds ut2004
+    cp --no-preserve=mode -vrs ${gameData}/English_Sounds_Speech_System_Help/Speech ut2004
+
+    cp --no-preserve=mode -vrs ${gameData}/All_UT2004.EXE/* ut2004/System
+    cp --no-preserve=mode -vrs ${gameData}/English_Sounds_Speech_System_Help/Help/* ut2004/Help
+    cp --no-preserve=mode -vrs ${gameData}/English_Sounds_Speech_System_Help/System/* ut2004/System
+    cp --no-preserve=mode -vrs ${gameData}/US_License.int ut2004/System
+
+    # Patch.
+    bsdtar --unlink-first -xf "$src" -C ut2004
+
+    # Remove files superseded by the patch.
+    # https://github.com/OldUnreal/FullGameInstallers/blob/748525188b80f47138f19af6c8c6899230cb214e/Linux/install-ut2004.sh#L2169-L2194
+    rm -v -- ut2004/System/{StreamLineFX,XVoting}.u
+
+    # Remove windows files.
+    # https://github.com/OldUnreal/FullGameInstallers/blob/748525188b80f47138f19af6c8c6899230cb214e/Linux/install-ut2004.sh#L2087-L2155.
+    rm -v -- ut2004/System/*.bat
+    rm -v -- ut2004/System/*.dll
+    rm -v -- ut2004/System/*.exe
+
+    # Remove unused architectures.
+    if [ "${systemDir}" != System ]; then
+        rm -v -- ut2004/System/*.so
+        rm -v -- ut2004/System/{UT2004,ut2004-bin,ut2004-bin-amd64}
+        rm -v -- ut2004/System/{UCC,ucc-bin,ucc-bin-amd64}
+    fi
+    for dir in SystemARM64 SystemPPC64LE; do
+      if [ "${systemDir}" != "$dir" ]; then
+        rm -rfv -- ut2004/"$dir"
+      fi
+    done
+
+    # Use system dependencies.
+    rm -v -- ut2004/${systemDir}/libopenal.so.1
+    rm -v -- ut2004/${systemDir}/libopenal.so.1.*
+    rm -v -- ut2004/${systemDir}/libSDL3.so.0
+    rm -v -- ut2004/${systemDir}/libSDL3.so.0.*
+
+    # Make icons.
+    # identify Unreal.ico
+    # Unreal.ico[0] ICO 48x48 48x48+0+0 4-bit sRGB 0.000u 0:00.000
+    # Unreal.ico[1] ICO 32x32 32x32+0+0 4-bit sRGB 0.000u 0:00.000
+    # Unreal.ico[2] ICO 16x16 16x16+0+0 4-bit sRGB 0.000u 0:00.000
+    # Unreal.ico[3] ICO 48x48 48x48+0+0 8-bit sRGB 0.000u 0:00.000
+    # Unreal.ico[4] ICO 32x32 32x32+0+0 8-bit sRGB 0.000u 0:00.000
+    # Unreal.ico[5] ICO 16x16 16x16+0+0 8-bit sRGB 0.000u 0:00.000
+    # Unreal.ico[6] ICO 48x48 48x48+0+0 8-bit sRGB 0.000u 0:00.000
+    # Unreal.ico[7] ICO 32x32 32x32+0+0 8-bit sRGB 24070B 0.000u 0:00.000
+    icon_src=ut2004/Help/Unreal.ico
+    mkdir -p icons/hicolor/{16x16,32x32,48x48}
+    magick -background none "$icon_src[5]" icons/hicolor/16x16/ut2004.png
+    magick -background none "$icon_src[7]" icons/hicolor/32x32/ut2004.png
+    magick -background none "$icon_src[6]" icons/hicolor/48x48/ut2004.png
+
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    # Install game data.
+    mkdir -p "$out"/opt
+    mv ut2004 "$out"/opt
+
+    # Install icons.
+    mkdir -p "$out"/share
+    mv icons "$out"/share
+
+    # Install binaries.
+    mkdir -p "$out"/bin
+    ln -s "$out"/opt/ut2004/${systemDir}/ut2004-bin "$out"/bin/ut2004
+    ln -s "$out"/opt/ut2004/${systemDir}/ucc-bin "$out"/bin/ut2004-ucc
+
+    runHook postInstall
+  '';
+
+  appendRunpaths = [
+    "${placeholder "out"}/opt/ut2004/System"
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "ut2004";
+      desktopName = "Unreal Tournament 2004";
+      comment = "Unreal Tournament 2004 with OldUnreal patch ${patch-version}";
+      exec = "ut2004";
+      icon = "ut2004";
+      categories = [ "Game" ];
+    })
+  ];
+
+  meta = {
+    description = "First-person arena shooter";
+    longDescription = ''
+      Unreal Tournament 2004 with OldUnreal patch ${patch-version}.
+      Pin ut2004Packages.image to avoid downloading the disc image when build tools are updated (for example libarchive) at the cost of extra disk space.
+      To save disk space, pin ut2004Packages.data instead of ut2004Packages.image to avoid downloading the disc image when the patch is updated.
+    '';
+    homepage = "https://oldunreal.com/downloads/ut2004/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ corps-fini ];
+    mainProgram = "ut2004";
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/ut/ut2004/image.nix b/pkgs/by-name/ut/ut2004/image.nix
new file mode 100644
index 000000000000..ed82a8326f49
--- /dev/null
+++ b/pkgs/by-name/ut/ut2004/image.nix
@@ -0,0 +1,40 @@
+{
+  fetchurl,
+  lib,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  name = "ut2004-image";
+
+  src = fetchurl {
+    urls = [
+      "https://files.oldunreal.net/UT2004.ISO"
+      "https://files2.oldunreal.net/UT2004.ISO"
+      "https://files3.oldunreal.net/UT2004.ISO"
+    ];
+    hash = "sha256-Q+kYKuILy8D29FiP7mwbM2wmHxRlQDEYoZc7CbGiJUE=";
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D $src $out/ut2004.iso
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Unreal Tournament 2004 CD image provided by OldUnreal";
+    homepage = "https://oldunreal.com/downloads/ut2004/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ corps-fini ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/ut/ut2004/package.nix b/pkgs/by-name/ut/ut2004/package.nix
new file mode 100644
index 000000000000..c8ef28de5614
--- /dev/null
+++ b/pkgs/by-name/ut/ut2004/package.nix
@@ -0,0 +1,3 @@
+{ ut2004Packages }:
+
+ut2004Packages.game
diff --git a/pkgs/by-name/ut/ut2004/packages.nix b/pkgs/by-name/ut/ut2004/packages.nix
new file mode 100644
index 000000000000..4a57e1792a11
--- /dev/null
+++ b/pkgs/by-name/ut/ut2004/packages.nix
@@ -0,0 +1,10 @@
+{
+  lib,
+  newScope,
+}:
+
+lib.makeScope newScope (self: {
+  image = self.callPackage ./image.nix { };
+  data = self.callPackage ./data.nix { };
+  game = self.callPackage ./game.nix { };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a441717c2538..417e0c6d5479 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9826,6 +9826,8 @@ with pkgs;
 
   ultrastar-manager = callPackage ../tools/misc/ultrastar-manager { };
 
+  ut2004Packages = recurseIntoAttrs (callPackage ../by-name/ut/ut2004/packages.nix { });
+
   # To ensure vdrift's code is built on hydra
   vdrift-bin = vdrift.bin;
 
