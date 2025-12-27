From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] playonlinux: migrate to by-name
Date: Sat, 27 Dec 2025 04:26:01 +0000
Message-ID: <474497.patch.3d853e545aa5@nixpkgs.nixlore.dev>
In-Reply-To: <474497@nixpkgs.nixlore.dev>
References: <474497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474497/commits/3d853e545aa5e551da6ef7d5a8ec89c734f6c7f7
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Aliaksandr <grubian2@gmail.com>
---
 .../misc/playonlinux/0001-fix-locale.patch    |  17 --
 .../applications/misc/playonlinux/default.nix | 176 -----------------
 .../pl/playonlinux/0001-fix-locale.patch      |  17 ++
 pkgs/by-name/pl/playonlinux/package.nix       | 177 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 194 insertions(+), 195 deletions(-)
 delete mode 100644 pkgs/applications/misc/playonlinux/0001-fix-locale.patch
 delete mode 100644 pkgs/applications/misc/playonlinux/default.nix
 create mode 100644 pkgs/by-name/pl/playonlinux/0001-fix-locale.patch
 create mode 100644 pkgs/by-name/pl/playonlinux/package.nix

diff --git a/pkgs/applications/misc/playonlinux/0001-fix-locale.patch b/pkgs/applications/misc/playonlinux/0001-fix-locale.patch
deleted file mode 100644
index 2ae1a17ca8b9..000000000000
--- a/pkgs/applications/misc/playonlinux/0001-fix-locale.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/python/lib/lng.py b/python/lib/lng.py
-index a390d920..00c3527e 100755
---- a/python/lib/lng.py
-+++ b/python/lib/lng.py
-@@ -12,11 +12,7 @@ class Lang(object):
- 
- class iLang(object):
-     def __init__(self):
--        if(os.environ["DEBIAN_PACKAGE"] == "TRUE"):
--            languages = os.listdir('/usr/share/locale')
--        else:
--            languages = os.listdir(Variables.playonlinux_env+'/lang/locale')
--
-+        languages = os.listdir('@out@/share/playonlinux/lang/locale')
-         if(os.environ["POL_OS"] == "Mac"):
-             wxLocale = wx.Locale().FindLanguageInfo(os.environ["RLANG"])
- 
diff --git a/pkgs/applications/misc/playonlinux/default.nix b/pkgs/applications/misc/playonlinux/default.nix
deleted file mode 100644
index 725474759d98..000000000000
--- a/pkgs/applications/misc/playonlinux/default.nix
+++ /dev/null
@@ -1,176 +0,0 @@
-{
-  lib,
-  stdenv,
-  makeWrapper,
-  fetchurl,
-  cabextract,
-  gettext,
-  gnupg,
-  icoutils,
-  imagemagick,
-  mesa-demos,
-  netcat-gnu,
-  p7zip,
-  python3,
-  unzip,
-  wget,
-  wine,
-  xdg-user-dirs,
-  xterm,
-  pkgs,
-  pkgsi686Linux,
-  which,
-  curl,
-  jq,
-  xorg,
-  libGL,
-  steam-run,
-  # needed for avoiding crash on file selector
-  gsettings-desktop-schemas,
-  glib,
-  wrapGAppsHook3,
-  hicolor-icon-theme,
-}:
-
-let
-  version = "4.4";
-
-  binpath = lib.makeBinPath [
-    cabextract
-    python
-    gettext
-    gnupg
-    icoutils
-    imagemagick
-    mesa-demos
-    netcat-gnu
-    p7zip
-    unzip
-    wget
-    wine
-    xdg-user-dirs
-    xterm
-    which
-    curl
-    jq
-  ];
-
-  ld32 =
-    if stdenv.hostPlatform.system == "x86_64-linux" then
-      "${stdenv.cc}/nix-support/dynamic-linker-m32"
-    else if stdenv.hostPlatform.system == "i686-linux" then
-      "${stdenv.cc}/nix-support/dynamic-linker"
-    else
-      throw "Unsupported platform for PlayOnLinux: ${stdenv.hostPlatform.system}";
-  ld64 = "${stdenv.cc}/nix-support/dynamic-linker";
-  libs =
-    pkgs:
-    lib.makeLibraryPath [
-      xorg.libX11
-      libGL
-    ];
-
-  python = python3.withPackages (
-    ps: with ps; [
-      wxpython
-      setuptools
-      natsort
-      pyasyncore
-    ]
-  );
-
-in
-stdenv.mkDerivation {
-  pname = "playonlinux";
-  inherit version;
-
-  src = fetchurl {
-    url = "https://www.playonlinux.com/script_files/PlayOnLinux/${version}/PlayOnLinux_${version}.tar.gz";
-    sha256 = "0n40927c8cnjackfns68zwl7h4d7dvhf7cyqdkazzwwx4k2xxvma";
-  };
-
-  patches = [
-    ./0001-fix-locale.patch
-  ];
-
-  nativeBuildInputs = [
-    makeWrapper
-    wrapGAppsHook3
-  ];
-
-  preBuild = ''
-    makeFlagsArray+=(PYTHON="python -m py_compile")
-  '';
-
-  buildInputs = [
-    glib
-    xorg.libX11
-    libGL
-    python
-    gsettings-desktop-schemas
-    hicolor-icon-theme
-  ];
-
-  postPatch = ''
-    substituteAllInPlace python/lib/lng.py
-    patchShebangs python tests/python
-    sed -i "s/ %F//g" etc/PlayOnLinux.desktop
-  '';
-
-  installPhase = ''
-    install -d $out/share/playonlinux
-    cp -r . $out/share/playonlinux/
-
-    install -D -m644 etc/PlayOnLinux.desktop $out/share/applications/playonlinux.desktop
-
-    makeWrapper $out/share/playonlinux/playonlinux{,-wrapper} \
-      --prefix PATH : ${binpath} \
-      --prefix XDG_DATA_DIRS : ${gsettings-desktop-schemas}/share/GConf
-    # steam-run is needed to run the downloaded wine executables
-    mkdir -p $out/bin
-    cat > $out/bin/playonlinux <<EOF
-    #!${stdenv.shell} -e
-    exec ${steam-run}/bin/steam-run $out/share/playonlinux/playonlinux-wrapper "\$@"
-    EOF
-    chmod a+x $out/bin/playonlinux
-
-    bunzip2 $out/share/playonlinux/bin/check_dd_x86.bz2
-    patchelf --set-interpreter $(cat ${ld32}) --set-rpath ${libs pkgsi686Linux} $out/share/playonlinux/bin/check_dd_x86
-    ${
-      if stdenv.hostPlatform.system == "x86_64-linux" then
-        ''
-          bunzip2 $out/share/playonlinux/bin/check_dd_amd64.bz2
-          patchelf --set-interpreter $(cat ${ld64}) --set-rpath ${libs pkgs} $out/share/playonlinux/bin/check_dd_amd64
-        ''
-      else
-        ''
-          rm $out/share/playonlinux/bin/check_dd_amd64.bz2
-        ''
-    }
-    for f in $out/share/playonlinux/bin/*; do
-      bzip2 $f
-    done
-  '';
-
-  dontWrapGApps = true;
-  postFixup = ''
-    makeWrapper $out/share/playonlinux/playonlinux{,-wrapped} \
-      --prefix PATH : ${binpath} \
-      ''${gappsWrapperArgs[@]}
-    makeWrapper ${steam-run}/bin/steam-run $out/bin/playonlinux \
-      --add-flags $out/share/playonlinux/playonlinux-wrapped
-  '';
-
-  meta = {
-    description = "GUI for managing Windows programs under linux";
-    homepage = "https://www.playonlinux.com/";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.pasqui23 ];
-    platforms = [
-      "x86_64-linux"
-      "i686-linux"
-    ];
-    mainProgram = "playonlinux";
-  };
-}
diff --git a/pkgs/by-name/pl/playonlinux/0001-fix-locale.patch b/pkgs/by-name/pl/playonlinux/0001-fix-locale.patch
new file mode 100644
index 000000000000..2ae1a17ca8b9
--- /dev/null
+++ b/pkgs/by-name/pl/playonlinux/0001-fix-locale.patch
@@ -0,0 +1,17 @@
+diff --git a/python/lib/lng.py b/python/lib/lng.py
+index a390d920..00c3527e 100755
+--- a/python/lib/lng.py
++++ b/python/lib/lng.py
+@@ -12,11 +12,7 @@ class Lang(object):
+ 
+ class iLang(object):
+     def __init__(self):
+-        if(os.environ["DEBIAN_PACKAGE"] == "TRUE"):
+-            languages = os.listdir('/usr/share/locale')
+-        else:
+-            languages = os.listdir(Variables.playonlinux_env+'/lang/locale')
+-
++        languages = os.listdir('@out@/share/playonlinux/lang/locale')
+         if(os.environ["POL_OS"] == "Mac"):
+             wxLocale = wx.Locale().FindLanguageInfo(os.environ["RLANG"])
+ 
diff --git a/pkgs/by-name/pl/playonlinux/package.nix b/pkgs/by-name/pl/playonlinux/package.nix
new file mode 100644
index 000000000000..034bae3febd4
--- /dev/null
+++ b/pkgs/by-name/pl/playonlinux/package.nix
@@ -0,0 +1,177 @@
+{
+  lib,
+  stdenv_32bit,
+  makeWrapper,
+  fetchurl,
+  cabextract,
+  gettext,
+  gnupg,
+  icoutils,
+  imagemagick,
+  mesa-demos,
+  netcat-gnu,
+  p7zip,
+  python3,
+  unzip,
+  wget,
+  wine,
+  xdg-user-dirs,
+  xterm,
+  pkgs,
+  pkgsi686Linux,
+  which,
+  curl,
+  jq,
+  xorg,
+  libGL,
+  steam-run,
+  # needed for avoiding crash on file selector
+  gsettings-desktop-schemas,
+  glib,
+  wrapGAppsHook3,
+  hicolor-icon-theme,
+}:
+
+let
+  version = "4.4";
+  stdenv = stdenv_32bit;
+
+  binpath = lib.makeBinPath [
+    cabextract
+    python
+    gettext
+    gnupg
+    icoutils
+    imagemagick
+    mesa-demos
+    netcat-gnu
+    p7zip
+    unzip
+    wget
+    wine
+    xdg-user-dirs
+    xterm
+    which
+    curl
+    jq
+  ];
+
+  ld32 =
+    if stdenv.hostPlatform.system == "x86_64-linux" then
+      "${stdenv.cc}/nix-support/dynamic-linker-m32"
+    else if stdenv.hostPlatform.system == "i686-linux" then
+      "${stdenv.cc}/nix-support/dynamic-linker"
+    else
+      throw "Unsupported platform for PlayOnLinux: ${stdenv.hostPlatform.system}";
+  ld64 = "${stdenv.cc}/nix-support/dynamic-linker";
+  libs =
+    pkgs:
+    lib.makeLibraryPath [
+      xorg.libX11
+      libGL
+    ];
+
+  python = python3.withPackages (
+    ps: with ps; [
+      wxpython
+      setuptools
+      natsort
+      pyasyncore
+    ]
+  );
+
+in
+stdenv.mkDerivation {
+  pname = "playonlinux";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://www.playonlinux.com/script_files/PlayOnLinux/${version}/PlayOnLinux_${version}.tar.gz";
+    sha256 = "0n40927c8cnjackfns68zwl7h4d7dvhf7cyqdkazzwwx4k2xxvma";
+  };
+
+  patches = [
+    ./0001-fix-locale.patch
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    wrapGAppsHook3
+  ];
+
+  preBuild = ''
+    makeFlagsArray+=(PYTHON="python -m py_compile")
+  '';
+
+  buildInputs = [
+    glib
+    xorg.libX11
+    libGL
+    python
+    gsettings-desktop-schemas
+    hicolor-icon-theme
+  ];
+
+  postPatch = ''
+    substituteAllInPlace python/lib/lng.py
+    patchShebangs python tests/python
+    sed -i "s/ %F//g" etc/PlayOnLinux.desktop
+  '';
+
+  installPhase = ''
+    install -d $out/share/playonlinux
+    cp -r . $out/share/playonlinux/
+
+    install -D -m644 etc/PlayOnLinux.desktop $out/share/applications/playonlinux.desktop
+
+    makeWrapper $out/share/playonlinux/playonlinux{,-wrapper} \
+      --prefix PATH : ${binpath} \
+      --prefix XDG_DATA_DIRS : ${gsettings-desktop-schemas}/share/GConf
+    # steam-run is needed to run the downloaded wine executables
+    mkdir -p $out/bin
+    cat > $out/bin/playonlinux <<EOF
+    #!${stdenv.shell} -e
+    exec ${steam-run}/bin/steam-run $out/share/playonlinux/playonlinux-wrapper "\$@"
+    EOF
+    chmod a+x $out/bin/playonlinux
+
+    bunzip2 $out/share/playonlinux/bin/check_dd_x86.bz2
+    patchelf --set-interpreter $(cat ${ld32}) --set-rpath ${libs pkgsi686Linux} $out/share/playonlinux/bin/check_dd_x86
+    ${
+      if stdenv.hostPlatform.system == "x86_64-linux" then
+        ''
+          bunzip2 $out/share/playonlinux/bin/check_dd_amd64.bz2
+          patchelf --set-interpreter $(cat ${ld64}) --set-rpath ${libs pkgs} $out/share/playonlinux/bin/check_dd_amd64
+        ''
+      else
+        ''
+          rm $out/share/playonlinux/bin/check_dd_amd64.bz2
+        ''
+    }
+    for f in $out/share/playonlinux/bin/*; do
+      bzip2 $f
+    done
+  '';
+
+  dontWrapGApps = true;
+  postFixup = ''
+    makeWrapper $out/share/playonlinux/playonlinux{,-wrapped} \
+      --prefix PATH : ${binpath} \
+      ''${gappsWrapperArgs[@]}
+    makeWrapper ${steam-run}/bin/steam-run $out/bin/playonlinux \
+      --add-flags $out/share/playonlinux/playonlinux-wrapped
+  '';
+
+  meta = {
+    description = "GUI for managing Windows programs under linux";
+    homepage = "https://www.playonlinux.com/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.gpl3;
+    maintainers = [ lib.maintainers.pasqui23 ];
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+    ];
+    mainProgram = "playonlinux";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f4a0071e59ee..3931978125e1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11482,8 +11482,6 @@ with pkgs;
 
   pipe-viewer = perlPackages.callPackage ../applications/video/pipe-viewer { };
 
-  playonlinux = callPackage ../applications/misc/playonlinux { stdenv = stdenv_32bit; };
-
   pleroma-bot = python3Packages.callPackage ../development/python-modules/pleroma-bot { };
 
   pnglatex = with python3Packages; toPythonApplication pnglatex;
