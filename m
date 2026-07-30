From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snapdragon-profiler: drop
Date: Thu, 30 Jul 2026 01:33:30 +0000
Message-ID: <547272.patch.6f613de5b6ba@nixpkgs.nixlore.dev>
In-Reply-To: <547272@nixpkgs.nixlore.dev>
References: <547272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547272/commits/6f613de5b6ba9085868518652eaaa5d3f1b45d9b
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

snapdragon-profiler has seen no activity in Nixpkgs since its init in
May 2021, other than treewides. it also depends on the deprecated GTK2
engine, which is being removed from Nixpkgs. while it is possible that
newer versions do not have this requirement, it does not seem important
to keep around a piece of unfree software that requires a login to even
download that does not have a maintainer or anyone trying to keep it
alive.
---
 .../sn/snapdragon-profiler/package.nix        | 101 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 2 files changed, 1 insertion(+), 101 deletions(-)
 delete mode 100644 pkgs/by-name/sn/snapdragon-profiler/package.nix

diff --git a/pkgs/by-name/sn/snapdragon-profiler/package.nix b/pkgs/by-name/sn/snapdragon-profiler/package.nix
deleted file mode 100644
index bbb2e57c4ba8..000000000000
--- a/pkgs/by-name/sn/snapdragon-profiler/package.nix
+++ /dev/null
@@ -1,101 +0,0 @@
-{
-  lib,
-  stdenv,
-  makeWrapper,
-  makeDesktopItem,
-  copyDesktopItems,
-  icoutils,
-  mono,
-  jre,
-  androidenv,
-  gtk-sharp-2_0,
-  gtk2,
-  libcxx,
-  coreutils,
-  requireFile,
-  archive ? requireFile {
-    name = "snapdragonprofiler_external_linux.tar.gz";
-    message = ''
-      This nix expression requires that "snapdragonprofiler_external_linux.tar.gz" is
-      already part of the store. To get this archive, you need to download it from:
-        https://developer.qualcomm.com/software/snapdragon-profiler
-      and add it to the nix store with nix-store --add-fixed sha256 <FILE>.
-    '';
-    sha256 = "c6731c417ca39fa9b0f190bd80c99b1603cf97d23becab9e47db6beafd6206b7";
-  },
-}:
-
-stdenv.mkDerivation rec {
-  pname = "snapdragon-profiler";
-  version = "2021.2";
-
-  src = archive;
-
-  nativeBuildInputs = [
-    makeWrapper
-    icoutils
-    copyDesktopItems
-  ];
-
-  buildInputs = [
-    mono
-    gtk-sharp-2_0
-    gtk2
-    libcxx
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/{bin,lib/snapdragon-profiler}
-    mkdir -p $out/share/icons/hicolor/{16x16,32x32,48x48}/apps
-
-    mv *.so $out/lib
-    cp -r * $out/lib/snapdragon-profiler
-    makeWrapper "${mono}/bin/mono" $out/bin/snapdragon-profiler \
-      --add-flags "$out/lib/snapdragon-profiler/SnapdragonProfiler.exe" \
-      --suffix PATH : ${
-        lib.makeBinPath [
-          jre
-          androidenv.androidPkgs.platform-tools
-          coreutils
-        ]
-      } \
-      --prefix MONO_GAC_PREFIX : ${gtk-sharp-2_0} \
-      --suffix LD_LIBRARY_PATH : $(echo $NIX_LDFLAGS | sed 's/ -L/:/g;s/ -rpath /:/g;s/-rpath //') \
-      --chdir "$out/lib/snapdragon-profiler" # Fixes themes not loading correctly
-
-    wrestool -x -t 14 SnapdragonProfiler.exe > snapdragon-profiler.ico
-    icotool -x -i 1 -o $out/share/icons/hicolor/16x16/apps/snapdragon-profiler.png snapdragon-profiler.ico
-    icotool -x -i 2 -o $out/share/icons/hicolor/32x32/apps/snapdragon-profiler.png snapdragon-profiler.ico
-    icotool -x -i 3 -o $out/share/icons/hicolor/48x48/apps/snapdragon-profiler.png snapdragon-profiler.ico
-
-    runHook postInstall
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = pname;
-      desktopName = "Snapdragon Profiler";
-      exec = "snapdragon-profiler";
-      icon = "snapdragon-profiler";
-      comment = meta.description;
-      categories = [
-        "Development"
-        "Debugger"
-        "Graphics"
-        "3DGraphics"
-      ];
-    })
-  ];
-
-  dontStrip = true; # Always needed on Mono
-  dontPatchELF = true; # Certain libraries are to be deployed to the remote device, they should not be patched
-
-  meta = {
-    homepage = "https://developer.qualcomm.com/software/snapdragon-profiler";
-    description = "Profiler for Android devices running Snapdragon chips";
-    license = lib.licenses.unfree;
-    maintainers = [ ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fdf28bca49b5..03b6ad175102 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2183,6 +2183,7 @@ mapAliases {
   smbnetfs = throw "'smbnetfs' has been removed as it was unmaintained. Consider migrating to gvfs"; # Added 2026-07-20
   smtube = throw "'smtube' has been removed as it depends on insecure&unmaintained qtwebkit"; # Added 2026-04-26
   snapcraft = throw "snapcraft was removed in Sep 25 following removal of LXD from nixpkgs"; # Added 2025-09-18
+  snapdragon-profiler = throw "'snapdragon-profiler' was removed as it was unmaintained in Nixpkgs and depended on the deprecated GTK2 engine."; # Added 2026-07-30
   snort2 = throw "snort2 has been removed as it is deprecated and unmaintained by upstream. Consider using snort (snort3) package instead."; # 2025-05-21
   snowblind = throw "'snowblind' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   snowman = throw "snowman has been removed as it is unmaintained by upstream"; # 2025-10-12
