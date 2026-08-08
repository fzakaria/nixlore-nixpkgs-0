From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arena: drop
Date: Sat, 08 Aug 2026 18:16:08 +0000
Message-ID: <550546.patch.84a8896bed64@nixpkgs.nixlore.dev>
In-Reply-To: <550546@nixpkgs.nixlore.dev>
References: <550546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550546/commits/84a8896bed645910db2e04d3e8f273f99630b23d
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appears unmaintained upstream(last release in Jan 2020), and depends on
now-deprecated GTK2.

Part of https://github.com/NixOS/nixpkgs/issues/410814
---
 pkgs/by-name/ar/arena/package.nix | 98 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 98 deletions(-)
 delete mode 100644 pkgs/by-name/ar/arena/package.nix

diff --git a/pkgs/by-name/ar/arena/package.nix b/pkgs/by-name/ar/arena/package.nix
deleted file mode 100644
index 5c4cbac0783d..000000000000
--- a/pkgs/by-name/ar/arena/package.nix
+++ /dev/null
@@ -1,98 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gtk2-x11,
-  glib,
-  pango,
-  cairo,
-  atk,
-  gdk-pixbuf,
-  libx11,
-}:
-
-# Arena is free software in the sense of "free beer" but not as in "free
-# speech". We can install it as we please, but we cannot re-distribute it in
-# any way other than the original release tarball, so we cannot include its NAR
-# into the Nixpkgs channel.
-
-let
-
-  inherit (lib) makeLibraryPath;
-  libDir = "lib64";
-
-in
-stdenv.mkDerivation rec {
-  pname = "arena";
-  version = "3.10-beta";
-
-  src = fetchurl {
-    url = "http://www.playwitharena.de/downloads/arenalinux_64bit_${
-      lib.replaceStrings [ "-" ] [ "" ] version
-    }.tar.gz";
-    sha256 = "1pzb9sg4lzbbi4gbldvlb85p8xyl9xnplxwyb9pkk2mwzvvxkf0d";
-  };
-
-  # stdenv.cc.cc.lib is in that list to pick up libstdc++.so. Is there a better way?
-  buildInputs = [
-    gtk2-x11
-    glib
-    pango
-    cairo
-    atk
-    gdk-pixbuf
-    libx11
-    (lib.getLib stdenv.cc.cc)
-  ];
-
-  unpackPhase = ''
-    # This is is a tar bomb, i.e. it extract a dozen files and directories to
-    # the top-level, so we must create a sub-directory first.
-    mkdir -p $out/lib/${pname}-${version}
-    tar -C $out/lib/${pname}-${version} -xf ${src}
-
-    # Remove executable bits from data files. This matters for the find command
-    # we'll use below to find all bundled engines.
-    chmod -x $out/lib/${pname}-${version}/Engines/*/*.{txt,bin,bmp,zip}
-  '';
-
-  buildPhase = ''
-    # Arena has (at least) two executables plus a couple of bundled chess
-    # engines that we need to patch.
-    exes=( $(find $out -name '*x86_64_linux')
-           $(find $out/lib/${pname}-${version}/Engines -type f -perm /u+x)
-         )
-    for i in "''${exes[@]}"; do
-      # Arminius is statically linked.
-      if [[ $i =~ "Arminius_2017-01-01" ]]; then echo yo $i; continue; fi
-      echo Fixing interpreter and rpath paths in $i ...
-      patchelf                                                                                   \
-        --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)"                                \
-        --set-rpath ${makeLibraryPath buildInputs}:$(cat $NIX_CC/nix-support/orig-cc)/${libDir}  \
-        $i
-    done
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    ln -s $out/lib/${pname}-${version}/Arena_x86_64_linux $out/bin/arena
-  '';
-
-  dontStrip = true;
-
-  meta = {
-    description = "Chess GUI for analyzing with and playing against various engines";
-    longDescription = ''
-      A free Graphical User Interface (GUI) for chess. Arena assists you in
-      analyzing and playing games as well as in testing chess engines. It runs
-      on Linux or Windows. Arena is compatible to Winboard protocol I, II and
-      UCI protocol I, II. Furthermore, compatible to Chess960, DGT electronic
-      chess board & DGT clocks and much more.
-    '';
-    license = lib.licenses.unfree;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    homepage = "http://www.playwitharena.de";
-    platforms = [ "x86_64-linux" ];
-  };
-
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5c79c740216d..f40c5f25083c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -339,6 +339,7 @@ mapAliases {
   archiver = throw "archiver has been removed, as it has been unmaintained upstream since November 2024"; # Added 2026-01-15
   ardour_7 = throw "ardour_7 has been removed because it relies on gtk2, please use ardour instead."; # Added 2025-10-04
   arduinoOTA = warnAlias "'arduinoOTA' has been renamed to 'arduino-ota'" arduino-ota; # Added 2026-02-08
+  arena = throw "'arena' has been removed because it relies on gtk2 and appears unmaintained upstream."; # Added 2026-08-08
   argo = throw "'argo' has been renamed to/replaced by 'argo-workflows'"; # Converted to throw 2025-10-27
   aria = throw "'aria' has been renamed to/replaced by 'aria2'"; # Converted to throw 2025-10-27
   arrayfire = throw "arrayfire was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
