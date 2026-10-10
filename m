From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scilab-bin: 6.1.1 -> 2027.0.0
Date: Sat, 10 Oct 2026 17:55:06 +0000
Message-ID: <572560.patch.ff3aa87b2956@nixpkgs.nixlore.dev>
In-Reply-To: <572560@nixpkgs.nixlore.dev>
References: <572560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572560/commits/ff3aa87b2956ad9e1ab7da354e1335f324566a7d
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added and removed build inputs based on
```
nix shell nixpkgs#patchelf -c patchelf --print-needed result/lib/thirdparty/jcef/libcef.so
nix shell nixpkgs#patchelf -c patchelf --print-needed result/thirdparty/java/bin/java
```

libGL, gtk3 and gdk-pixbuf are needed by the bundled JavaFX/JCEF
libraries, so they are in buildInputs for autoPatchelfHook.
They are also kept in the RUNPATH (appendRunpaths) together with fontconfig and
freetype, because they are loaded at runtime.
Without fontconfig and freetype scilab crashes at startup,
and without libGL graphs do not display.
This was tested with `plot(1:10)`.

gtk3 also removes this error at startup:
```
Cannot find this look and feel:
[GTK look and feel - com.sun.java.swing.plaf.gtk.GTKLookAndFeel] not supported on this platform
```

To open files I added wrapGAppsHook3.
It was tested by launching the file picker.

Both xcos and scinotes is also tested to be able to launch from scilab.

The launcher scripts call coreutils, grep and sed.
Strip the hardcoded /bin/ prefix from their command substitutions
and add the deps to the wrapper's PATH.
This is also required for versionCheckHook in the build sandbox.

Assisted by Claude Sonnet 5.5
---
 pkgs/by-name/sc/scilab-bin/package.nix | 145 +++++++++++++++++++------
 1 file changed, 114 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/sc/scilab-bin/package.nix b/pkgs/by-name/sc/scilab-bin/package.nix
index f8372ca0abbb..1dd71cc5678b 100644
--- a/pkgs/by-name/sc/scilab-bin/package.nix
+++ b/pkgs/by-name/sc/scilab-bin/package.nix
@@ -5,31 +5,58 @@
   makeWrapper,
   undmg,
   autoPatchelfHook,
+  wrapGAppsHook3,
+  versionCheckHook,
   alsa-lib,
-  ncurses5,
-  libxxf86vm,
-  libxtst,
+  libgbm,
+  zlib,
+  glib,
+  nss,
+  nspr,
+  dbus,
+  at-spi2-core,
+  cups,
+  expat,
+  pango,
+  cairo,
+  udev,
+  gdk-pixbuf,
+  fontconfig,
+  freetype,
+  libGL,
+  gtk3,
+
+  libxkbcommon,
+  libxfixes,
+  libxcb,
+  libx11,
+  libxext,
+  libxi,
   libxrender,
+  libxtst,
+  libxxf86vm,
   libxrandr,
-  libxi,
-  libxft,
-  libxext,
   libxcursor,
-  libx11,
+  libxcomposite,
+  libxdamage,
+
+  coreutils,
+  gnugrep,
+  gnused,
 }:
 
 let
   pname = "scilab-bin";
-  version = "6.1.1";
+  version = "2027.0.0";
 
   srcs = {
     aarch64-darwin = fetchurl {
-      url = "https://www.utc.fr/~mottelet/scilab/download/${version}/scilab-${version}-accelerate-arm64.dmg";
-      sha256 = "sha256-L4dxD8R8bY5nd+4oDs5Yk0LlNsFykLnAM+oN/O87SRI=";
+      url = "https://www.scilab.org/download/${version}/scilab-${version}-arm64.dmg";
+      hash = "sha256-82+5EBZEl5rUI+VpSPdd2T4hWiydENJgh/G6Mi4t05E=";
     };
     x86_64-linux = fetchurl {
-      url = "https://www.scilab.org/download/${version}/scilab-${version}.bin.linux-x86_64.tar.gz";
-      sha256 = "sha256-PuGnz2YdAhriavwnuf5Qyy0cnCeRHlWC6dQzfr7bLHk=";
+      url = "https://www.scilab.org/download/${version}/scilab-${version}.bin.x86_64-linux-gnu.tar.xz";
+      hash = "sha256-AP3DBo/r7p//419UYLSWFd1RH8epANOrfmWr+AIn1YY=";
     };
   };
   src =
@@ -45,9 +72,10 @@ let
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.gpl2Only;
     mainProgram = "scilab";
+    changelog = "https://help.scilab.org/docs/${version}/en_US/CHANGES.html";
   };
 
-  darwin = stdenv.mkDerivation {
+  darwin = stdenv.mkDerivation (finalAttrs: {
     inherit
       pname
       version
@@ -55,6 +83,9 @@ let
       meta
       ;
 
+    __structuredAttrs = true;
+    strictDeps = true;
+
     nativeBuildInputs = [
       makeWrapper
       undmg
@@ -71,11 +102,9 @@ let
 
       runHook postInstall
     '';
+  });
 
-    dontCheckForBrokenSymlinks = true;
-  };
-
-  linux = stdenv.mkDerivation {
+  linux = stdenv.mkDerivation (finalAttrs: {
     inherit
       pname
       version
@@ -83,23 +112,60 @@ let
       meta
       ;
 
+    __structuredAttrs = true;
+    strictDeps = true;
+    # bin/ also contains the real ELF binaries (scilab-bin, scilab-cli-bin, ...),
+    # so only the launcher scripts are wrapped, manually in postFixup
+    dontWrapGApps = true;
+
     nativeBuildInputs = [
       autoPatchelfHook
+      makeWrapper
+      wrapGAppsHook3
     ];
 
     buildInputs = [
       alsa-lib
-      ncurses5
       stdenv.cc.cc
+      libgbm
+      zlib
+      glib
+      nss
+      nspr
+      dbus
+      at-spi2-core
+      cups
+      expat
+      pango
+      cairo
+      udev
+      gtk3
+      gdk-pixbuf
+      libGL
+      fontconfig
+      freetype
+
+      libxkbcommon
+      libxfixes
+      libxcb
       libx11
-      libxcursor
       libxext
-      libxft
       libxi
-      libxrandr
       libxrender
       libxtst
       libxxf86vm
+      libxrandr
+      libxcursor
+      libxcomposite
+      libxdamage
+    ];
+
+    # Tools the launcher scripts call; needed on PATH at runtime and by
+    # versionCheckHook, which runs the script in the build sandbox
+    runtimeDeps = [
+      coreutils
+      gnugrep
+      gnused
     ];
 
     installPhase = ''
@@ -107,19 +173,36 @@ let
 
       mkdir -p $out
       mv -t $out bin include lib share thirdparty
-      sed -i \
-        -e 's|\$(/bin/|$(|g' \
-        -e 's|/usr/bin/||g' \
-        $out/bin/{scilab,xcos}
-      sed -i \
-        -e "s|Exec=|Exec=$out/bin/|g" \
-        -e "s|Terminal=.*$|Terminal=true|g" \
-        $out/share/applications/*.desktop
+
+      # The launcher scripts hardcode /bin/ in their command substitutions
+      substituteInPlace \
+        $out/bin/{scilab,scilab-cli,scilab-adv-cli,scinotes,xcos} \
+        --replace-fail '$(/bin/' '$('
+
+      substituteInPlace $out/share/applications/*.desktop \
+        --replace-fail 'Exec=' "Exec=$out/bin/"
 
       runHook postInstall
     '';
 
-    dontCheckForBrokenSymlinks = true;
-  };
+    # libGL, fontconfig, freetype and gtk3 are loaded at runtime by the bundled
+    # JVM/JCEF, so they must be in RUNPATH even though autoPatchelfHook is
+    # already satisfied
+    appendRunpaths = [
+      (lib.makeLibraryPath finalAttrs.buildInputs)
+    ];
+
+    postFixup = ''
+      for f in scilab scilab-cli scilab-adv-cli scinotes xcos; do
+        wrapProgram $out/bin/$f \
+          "''${gappsWrapperArgs[@]}" \
+          --suffix PATH : ${lib.makeBinPath finalAttrs.runtimeDeps}
+      done
+    '';
+
+    nativeInstallCheckInputs = [ versionCheckHook ];
+    versionCheckProgramArg = "-version";
+    doInstallCheck = true;
+  });
 in
 if stdenv.hostPlatform.isDarwin then darwin else linux
