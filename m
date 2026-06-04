From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arena: refactor
Date: Thu, 04 Jun 2026 20:54:40 +0000
Message-ID: <528129.patch.5c32d0a6b36a@nixpkgs.nixlore.dev>
In-Reply-To: <528129@nixpkgs.nixlore.dev>
References: <528129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528129/commits/5c32d0a6b36a39e1e705de4e97b4fcdb549e5eb8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to finalAttrs, SRI hash, and literal arena paths.

Assisted-by: Cursor Composer 2.5
---
 pkgs/by-name/ar/arena/package.nix | 144 +++++++++++++++---------------
 1 file changed, 72 insertions(+), 72 deletions(-)

diff --git a/pkgs/by-name/ar/arena/package.nix b/pkgs/by-name/ar/arena/package.nix
index 5c4cbac0783d..44a2b5304e70 100644
--- a/pkgs/by-name/ar/arena/package.nix
+++ b/pkgs/by-name/ar/arena/package.nix
@@ -16,83 +16,83 @@
 # any way other than the original release tarball, so we cannot include its NAR
 # into the Nixpkgs channel.
 
-let
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    inherit (lib) makeLibraryPath;
+    libDir = "lib64";
+  in
+  {
+    pname = "arena";
+    version = "3.10-beta";
 
-  inherit (lib) makeLibraryPath;
-  libDir = "lib64";
+    src = fetchurl {
+      url = "http://www.playwitharena.de/downloads/arenalinux_64bit_${
+        lib.replaceStrings [ "-" ] [ "" ] finalAttrs.version
+      }.tar.gz";
+      hash = "sha256-DbjZ9/68ijlvWp53em1P1Hd0C1p0N7oeiWt9Sp5O698=";
+    };
 
-in
-stdenv.mkDerivation rec {
-  pname = "arena";
-  version = "3.10-beta";
+    # stdenv.cc.cc.lib is in that list to pick up libstdc++.so. Is there a better way?
+    buildInputs = [
+      gtk2-x11
+      glib
+      pango
+      cairo
+      atk
+      gdk-pixbuf
+      libx11
+      (lib.getLib stdenv.cc.cc)
+    ];
 
-  src = fetchurl {
-    url = "http://www.playwitharena.de/downloads/arenalinux_64bit_${
-      lib.replaceStrings [ "-" ] [ "" ] version
-    }.tar.gz";
-    sha256 = "1pzb9sg4lzbbi4gbldvlb85p8xyl9xnplxwyb9pkk2mwzvvxkf0d";
-  };
+    unpackPhase = ''
+      # This is is a tar bomb, i.e. it extract a dozen files and directories to
+      # the top-level, so we must create a sub-directory first.
+      mkdir -p $out/lib/arena-${finalAttrs.version}
+      tar -C $out/lib/arena-${finalAttrs.version} -xf ${finalAttrs.src}
 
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
+      # Remove executable bits from data files. This matters for the find command
+      # we'll use below to find all bundled engines.
+      chmod -x $out/lib/arena-${finalAttrs.version}/Engines/*/*.{txt,bin,bmp,zip}
+    '';
 
-  dontStrip = true;
+    buildPhase = ''
+      # Arena has (at least) two executables plus a couple of bundled chess
+      # engines that we need to patch.
+      exes=( $(find $out -name '*x86_64_linux')
+             $(find $out/lib/arena-${finalAttrs.version}/Engines -type f -perm /u+x)
+           )
+      for i in "''${exes[@]}"; do
+        # Arminius is statically linked.
+        if [[ $i =~ "Arminius_2017-01-01" ]]; then echo yo $i; continue; fi
+        echo Fixing interpreter and rpath paths in $i ...
+        patchelf                                                                                   \
+          --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)"                                \
+          --set-rpath ${makeLibraryPath finalAttrs.buildInputs}:$(cat $NIX_CC/nix-support/orig-cc)/${libDir}  \
+          $i
+      done
+    '';
 
-  meta = {
-    description = "Chess GUI for analyzing with and playing against various engines";
-    longDescription = ''
-      A free Graphical User Interface (GUI) for chess. Arena assists you in
-      analyzing and playing games as well as in testing chess engines. It runs
-      on Linux or Windows. Arena is compatible to Winboard protocol I, II and
-      UCI protocol I, II. Furthermore, compatible to Chess960, DGT electronic
-      chess board & DGT clocks and much more.
+    installPhase = ''
+      mkdir -p $out/bin
+      ln -s $out/lib/arena-${finalAttrs.version}/Arena_x86_64_linux $out/bin/arena
     '';
-    license = lib.licenses.unfree;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    homepage = "http://www.playwitharena.de";
-    platforms = [ "x86_64-linux" ];
-  };
 
-}
+    dontStrip = true;
+
+    meta = {
+      description = "Chess GUI for analyzing with and playing against various engines";
+      longDescription = ''
+        A free Graphical User Interface (GUI) for chess. Arena assists you in
+        analyzing and playing games as well as in testing chess engines. It runs
+        on Linux or Windows. Arena is compatible to Winboard protocol I, II and
+        UCI protocol I, II. Furthermore, compatible to Chess960, DGT electronic
+        chess board & DGT clocks and much more.
+      '';
+      license = lib.licenses.unfree;
+      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+      homepage = "http://www.playwitharena.de";
+      platforms = [ "x86_64-linux" ];
+    };
+  }
+)
