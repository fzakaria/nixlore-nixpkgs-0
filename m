From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/29] goattracker: move to by-name/
Date: Sat, 18 Oct 2025 15:24:35 +0000
Message-ID: <453254.patch.6a2510770b87@nixpkgs.nixlore.dev>
In-Reply-To: <453254@nixpkgs.nixlore.dev>
References: <453254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453254/commits/6a2510770b87f585589b48df4a5ccbb364d7b78c
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/goattracker/default.nix             | 96 -------------------
 pkgs/by-name/go/goattracker/package.nix       | 96 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 97 insertions(+), 99 deletions(-)
 delete mode 100644 pkgs/applications/audio/goattracker/default.nix
 create mode 100644 pkgs/by-name/go/goattracker/package.nix

diff --git a/pkgs/applications/audio/goattracker/default.nix b/pkgs/applications/audio/goattracker/default.nix
deleted file mode 100644
index 492f1e8fafd5..000000000000
--- a/pkgs/applications/audio/goattracker/default.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  unzip,
-  copyDesktopItems,
-  makeDesktopItem,
-  imagemagick,
-  SDL,
-  isStereo ? false,
-}:
-
-let
-  pname = "goattracker" + lib.optionalString isStereo "-stereo";
-  desktopItem = makeDesktopItem {
-    name = pname;
-    desktopName = "GoatTracker 2" + lib.optionalString isStereo " Stereo";
-    genericName = "Music Tracker";
-    exec = if isStereo then "gt2stereo" else "goattrk2";
-    icon = "goattracker";
-    categories = [
-      "AudioVideo"
-      "AudioVideoEditing"
-    ];
-    keywords = [
-      "tracker"
-      "music"
-    ];
-  };
-
-in
-stdenv.mkDerivation (finalAttrs: {
-  inherit pname;
-  version =
-    if isStereo then
-      "2.77" # stereo
-    else
-      "2.77"; # normal
-
-  src = fetchurl {
-    url = "mirror://sourceforge/goattracker2/GoatTracker_${finalAttrs.version}${lib.optionalString isStereo "_Stereo"}.zip";
-    sha256 =
-      if isStereo then
-        "1hiig2d152sv9kazwz33i56x1c54h5sh21ipkqnp6qlnwj8x1ksy" # stereo
-      else
-        "sha256-lsK9amqzrKL1uxixx2SsbqaawkXK4UACpyzYfFVFYe8="; # normal
-  };
-  sourceRoot = "src";
-
-  nativeBuildInputs = [
-    copyDesktopItems
-    unzip
-    imagemagick
-  ];
-  buildInputs = [ SDL ];
-
-  # PREFIX gets treated as BINDIR.
-  makeFlags = [ "PREFIX=$(out)/bin/" ];
-
-  # The zip contains some build artifacts.
-  prePatch = ''
-    make clean
-  '';
-
-  # The destination does not get created automatically.
-  preBuild = ''
-    mkdir -p $out/bin
-  '';
-
-  # Other files get installed during the build phase.
-  installPhase = ''
-    runHook preInstall
-
-    convert goattrk2.bmp goattracker.png
-    install -Dm644 goattracker.png $out/share/icons/hicolor/32x32/apps/goattracker.png
-    ${lib.optionalString (
-      !isStereo
-    ) "install -Dm644 ../linux/goattracker.1 $out/share/man/man1/goattracker.1"}
-
-    runHook postInstall
-  '';
-
-  desktopItems = [ desktopItem ];
-
-  meta = {
-    description =
-      "Crossplatform music editor for creating Commodore 64 music. Uses reSID library by Dag Lem and supports alternatively HardSID & CatWeasel devices"
-      + lib.optionalString isStereo " - Stereo version";
-    homepage = "https://cadaver.github.io/tools.html";
-    downloadPage = "https://sourceforge.net/projects/goattracker2/";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = if isStereo then "gt2stereo" else "goattrk2";
-    maintainers = with lib.maintainers; [ fgaz ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/by-name/go/goattracker/package.nix b/pkgs/by-name/go/goattracker/package.nix
new file mode 100644
index 000000000000..492f1e8fafd5
--- /dev/null
+++ b/pkgs/by-name/go/goattracker/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  unzip,
+  copyDesktopItems,
+  makeDesktopItem,
+  imagemagick,
+  SDL,
+  isStereo ? false,
+}:
+
+let
+  pname = "goattracker" + lib.optionalString isStereo "-stereo";
+  desktopItem = makeDesktopItem {
+    name = pname;
+    desktopName = "GoatTracker 2" + lib.optionalString isStereo " Stereo";
+    genericName = "Music Tracker";
+    exec = if isStereo then "gt2stereo" else "goattrk2";
+    icon = "goattracker";
+    categories = [
+      "AudioVideo"
+      "AudioVideoEditing"
+    ];
+    keywords = [
+      "tracker"
+      "music"
+    ];
+  };
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname;
+  version =
+    if isStereo then
+      "2.77" # stereo
+    else
+      "2.77"; # normal
+
+  src = fetchurl {
+    url = "mirror://sourceforge/goattracker2/GoatTracker_${finalAttrs.version}${lib.optionalString isStereo "_Stereo"}.zip";
+    sha256 =
+      if isStereo then
+        "1hiig2d152sv9kazwz33i56x1c54h5sh21ipkqnp6qlnwj8x1ksy" # stereo
+      else
+        "sha256-lsK9amqzrKL1uxixx2SsbqaawkXK4UACpyzYfFVFYe8="; # normal
+  };
+  sourceRoot = "src";
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    unzip
+    imagemagick
+  ];
+  buildInputs = [ SDL ];
+
+  # PREFIX gets treated as BINDIR.
+  makeFlags = [ "PREFIX=$(out)/bin/" ];
+
+  # The zip contains some build artifacts.
+  prePatch = ''
+    make clean
+  '';
+
+  # The destination does not get created automatically.
+  preBuild = ''
+    mkdir -p $out/bin
+  '';
+
+  # Other files get installed during the build phase.
+  installPhase = ''
+    runHook preInstall
+
+    convert goattrk2.bmp goattracker.png
+    install -Dm644 goattracker.png $out/share/icons/hicolor/32x32/apps/goattracker.png
+    ${lib.optionalString (
+      !isStereo
+    ) "install -Dm644 ../linux/goattracker.1 $out/share/man/man1/goattracker.1"}
+
+    runHook postInstall
+  '';
+
+  desktopItems = [ desktopItem ];
+
+  meta = {
+    description =
+      "Crossplatform music editor for creating Commodore 64 music. Uses reSID library by Dag Lem and supports alternatively HardSID & CatWeasel devices"
+      + lib.optionalString isStereo " - Stereo version";
+    homepage = "https://cadaver.github.io/tools.html";
+    downloadPage = "https://sourceforge.net/projects/goattracker2/";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = if isStereo then "gt2stereo" else "goattrk2";
+    maintainers = with lib.maintainers; [ fgaz ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aeee7b5efd37..e6a480fe9479 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2927,9 +2927,7 @@ with pkgs;
     godot-export-templates-bin
     ;
 
-  goattracker = callPackage ../applications/audio/goattracker { };
-
-  goattracker-stereo = callPackage ../applications/audio/goattracker {
+  goattracker-stereo = callPackage ../by-name/go/goattracker/package.nix {
     isStereo = true;
   };
 
