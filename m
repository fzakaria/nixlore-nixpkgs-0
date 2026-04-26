From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] p4v: migrate to by-name
Date: Sun, 26 Apr 2026 23:51:15 +0000
Message-ID: <513819.patch.633e4ffcbd0c@nixpkgs.nixlore.dev>
In-Reply-To: <513819@nixpkgs.nixlore.dev>
References: <513819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513819/commits/633e4ffcbd0cbda09ed9e903aa29a53390c90b80
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/p4v/darwin.nix         |  34 ------
 .../version-management/p4v/default.nix        |  49 --------
 .../version-management/p4v/linux.nix          | 112 ------------------
 pkgs/by-name/p4/p4v/darwin.nix                |  34 ++++++
 pkgs/by-name/p4/p4v/linux.nix                 | 112 ++++++++++++++++++
 pkgs/by-name/p4/p4v/package.nix               |  49 ++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 7 files changed, 195 insertions(+), 197 deletions(-)
 delete mode 100644 pkgs/applications/version-management/p4v/darwin.nix
 delete mode 100644 pkgs/applications/version-management/p4v/default.nix
 delete mode 100644 pkgs/applications/version-management/p4v/linux.nix
 create mode 100644 pkgs/by-name/p4/p4v/darwin.nix
 create mode 100644 pkgs/by-name/p4/p4v/linux.nix
 create mode 100644 pkgs/by-name/p4/p4v/package.nix

diff --git a/pkgs/applications/version-management/p4v/darwin.nix b/pkgs/applications/version-management/p4v/darwin.nix
deleted file mode 100644
index fed85c3bc319..000000000000
--- a/pkgs/applications/version-management/p4v/darwin.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ stdenv, undmg }:
-
-{
-  pname,
-  version,
-  src,
-  meta,
-}:
-stdenv.mkDerivation {
-  inherit
-    pname
-    version
-    src
-    meta
-    ;
-
-  nativeBuildInputs = [ undmg ];
-
-  sourceRoot = ".";
-
-  installPhase = ''
-    mkdir -p $out/Applications $out/bin
-
-    # Install Qt applications.
-    for f in p4admin.app p4merge.app p4v.app; do
-      mv $f $out/Applications
-    done
-
-    # Install p4vc separately (it's a tiny shell script).
-    mv p4vc $out/bin
-    substituteInPlace $out/bin/p4vc \
-      --replace /Applications $out/Applications
-  '';
-}
diff --git a/pkgs/applications/version-management/p4v/default.nix b/pkgs/applications/version-management/p4v/default.nix
deleted file mode 100644
index 5466a29ecb0a..000000000000
--- a/pkgs/applications/version-management/p4v/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  stdenv,
-  fetchurl,
-  lib,
-  callPackage,
-  qt6Packages,
-}:
-
-let
-  # Upstream replaces minor versions, so use archived URLs.
-  srcs = rec {
-    x86_64-linux = fetchurl {
-      url = "https://web.archive.org/web/20240612193642id_/https://ftp.perforce.com/perforce/r24.2/bin.linux26x86_64/p4v.tgz";
-      sha256 = "sha256-HA99fHcmgli/vVnr0M8ZJEsaZ2ZLzpG3M8S77oDYJyE=";
-    };
-    aarch64-darwin = fetchurl {
-      url = "https://web.archive.org/web/20240612194532id_/https://ftp.perforce.com/perforce/r24.2/bin.macosx12u/P4V.dmg";
-      sha256 = "sha256-PS7gfDdWspyL//YWLkrsGi5wh6SIeAry2yef1/V0d6o=";
-    };
-    # this is universal
-    x86_64-darwin = aarch64-darwin;
-  };
-
-  mkDerivation =
-    if stdenv.hostPlatform.isDarwin then
-      callPackage ./darwin.nix { }
-    else
-      qt6Packages.callPackage ./linux.nix { };
-in
-mkDerivation {
-  pname = "p4v";
-  version = "2024.2/2606884";
-
-  src =
-    srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-
-  meta = {
-    description = "Perforce Helix Visual Client";
-    homepage = "https://www.perforce.com";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfreeRedistributable;
-    platforms = builtins.attrNames srcs;
-    maintainers = with lib.maintainers; [
-      impl
-      nathyong
-      nioncode
-    ];
-  };
-}
diff --git a/pkgs/applications/version-management/p4v/linux.nix b/pkgs/applications/version-management/p4v/linux.nix
deleted file mode 100644
index df6d516e1cbe..000000000000
--- a/pkgs/applications/version-management/p4v/linux.nix
+++ /dev/null
@@ -1,112 +0,0 @@
-{
-  stdenv,
-  autoPatchelfHook,
-  cups,
-  dbus,
-  fontconfig,
-  gccForLibs,
-  libx11,
-  libxcomposite,
-  libxcursor,
-  libxdamage,
-  libxext,
-  libxi,
-  libxrandr,
-  libxrender,
-  libxtst,
-  libinput,
-  libxcb,
-  libxkbcommon,
-  nss,
-  qtbase,
-  qtmultimedia,
-  qtsvg,
-  qttools,
-  qtwebengine,
-  qtwebview,
-  libxcb-image,
-  libxcb-keysyms,
-  libxcb-render-util,
-  libxcb-wm,
-}:
-
-{
-  pname,
-  version,
-  src,
-  meta,
-}:
-let
-  unwrapped = stdenv.mkDerivation {
-    pname = "${pname}-unwrapped";
-    inherit version src meta;
-
-    nativeBuildInputs = [ autoPatchelfHook ];
-    buildInputs = [
-      cups
-      dbus
-      fontconfig
-      gccForLibs
-      libx11
-      libxcomposite
-      libxcursor
-      libxdamage
-      libxext
-      libxi
-      libxrandr
-      libxrender
-      libxtst
-      libinput
-      libxcb
-      libxkbcommon
-      nss
-      qtbase
-      qtmultimedia
-      qtsvg
-      qttools
-      qtwebengine
-      qtwebview
-      libxcb-image
-      libxcb-keysyms
-      libxcb-render-util
-      libxcb-wm
-    ];
-
-    dontBuild = true;
-
-    # Don't wrap the Qt apps; upstream has its own wrapper scripts.
-    dontWrapQtApps = true;
-
-    postPatch = ''
-      rm -r lib/plugins lib/libQt6* lib/libssl* lib/libicu* lib/libcrypto*
-    '';
-
-    installPhase = ''
-      mkdir -p $out
-      cp -r bin lib $out
-      addAutoPatchelfSearchPath $out/lib
-      ln -s "${qtbase}/${qtbase.qtPluginPrefix}" $out/lib/plugins
-    '';
-
-    preFixup = ''
-      patchelf --clear-symbol-version close $out/bin/p4{v,admin}.bin
-    '';
-  };
-in
-stdenv.mkDerivation {
-  inherit pname version;
-
-  # Build a "clean" version of the package so that we don't add extra ".bin" or
-  # configuration files to users' PATHs. We can't easily put the unwrapped
-  # package files in libexec (where they belong, probably) because the upstream
-  # wrapper scripts have the bin directory hardcoded.
-  buildCommand = ''
-    mkdir -p $out/bin
-    for f in p4admin p4merge p4v p4vc; do
-      ln -s ${unwrapped}/bin/$f $out/bin
-    done
-  '';
-  preferLocalBuild = true;
-
-  inherit (unwrapped) meta passthru;
-}
diff --git a/pkgs/by-name/p4/p4v/darwin.nix b/pkgs/by-name/p4/p4v/darwin.nix
new file mode 100644
index 000000000000..fed85c3bc319
--- /dev/null
+++ b/pkgs/by-name/p4/p4v/darwin.nix
@@ -0,0 +1,34 @@
+{ stdenv, undmg }:
+
+{
+  pname,
+  version,
+  src,
+  meta,
+}:
+stdenv.mkDerivation {
+  inherit
+    pname
+    version
+    src
+    meta
+    ;
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    mkdir -p $out/Applications $out/bin
+
+    # Install Qt applications.
+    for f in p4admin.app p4merge.app p4v.app; do
+      mv $f $out/Applications
+    done
+
+    # Install p4vc separately (it's a tiny shell script).
+    mv p4vc $out/bin
+    substituteInPlace $out/bin/p4vc \
+      --replace /Applications $out/Applications
+  '';
+}
diff --git a/pkgs/by-name/p4/p4v/linux.nix b/pkgs/by-name/p4/p4v/linux.nix
new file mode 100644
index 000000000000..df6d516e1cbe
--- /dev/null
+++ b/pkgs/by-name/p4/p4v/linux.nix
@@ -0,0 +1,112 @@
+{
+  stdenv,
+  autoPatchelfHook,
+  cups,
+  dbus,
+  fontconfig,
+  gccForLibs,
+  libx11,
+  libxcomposite,
+  libxcursor,
+  libxdamage,
+  libxext,
+  libxi,
+  libxrandr,
+  libxrender,
+  libxtst,
+  libinput,
+  libxcb,
+  libxkbcommon,
+  nss,
+  qtbase,
+  qtmultimedia,
+  qtsvg,
+  qttools,
+  qtwebengine,
+  qtwebview,
+  libxcb-image,
+  libxcb-keysyms,
+  libxcb-render-util,
+  libxcb-wm,
+}:
+
+{
+  pname,
+  version,
+  src,
+  meta,
+}:
+let
+  unwrapped = stdenv.mkDerivation {
+    pname = "${pname}-unwrapped";
+    inherit version src meta;
+
+    nativeBuildInputs = [ autoPatchelfHook ];
+    buildInputs = [
+      cups
+      dbus
+      fontconfig
+      gccForLibs
+      libx11
+      libxcomposite
+      libxcursor
+      libxdamage
+      libxext
+      libxi
+      libxrandr
+      libxrender
+      libxtst
+      libinput
+      libxcb
+      libxkbcommon
+      nss
+      qtbase
+      qtmultimedia
+      qtsvg
+      qttools
+      qtwebengine
+      qtwebview
+      libxcb-image
+      libxcb-keysyms
+      libxcb-render-util
+      libxcb-wm
+    ];
+
+    dontBuild = true;
+
+    # Don't wrap the Qt apps; upstream has its own wrapper scripts.
+    dontWrapQtApps = true;
+
+    postPatch = ''
+      rm -r lib/plugins lib/libQt6* lib/libssl* lib/libicu* lib/libcrypto*
+    '';
+
+    installPhase = ''
+      mkdir -p $out
+      cp -r bin lib $out
+      addAutoPatchelfSearchPath $out/lib
+      ln -s "${qtbase}/${qtbase.qtPluginPrefix}" $out/lib/plugins
+    '';
+
+    preFixup = ''
+      patchelf --clear-symbol-version close $out/bin/p4{v,admin}.bin
+    '';
+  };
+in
+stdenv.mkDerivation {
+  inherit pname version;
+
+  # Build a "clean" version of the package so that we don't add extra ".bin" or
+  # configuration files to users' PATHs. We can't easily put the unwrapped
+  # package files in libexec (where they belong, probably) because the upstream
+  # wrapper scripts have the bin directory hardcoded.
+  buildCommand = ''
+    mkdir -p $out/bin
+    for f in p4admin p4merge p4v p4vc; do
+      ln -s ${unwrapped}/bin/$f $out/bin
+    done
+  '';
+  preferLocalBuild = true;
+
+  inherit (unwrapped) meta passthru;
+}
diff --git a/pkgs/by-name/p4/p4v/package.nix b/pkgs/by-name/p4/p4v/package.nix
new file mode 100644
index 000000000000..5466a29ecb0a
--- /dev/null
+++ b/pkgs/by-name/p4/p4v/package.nix
@@ -0,0 +1,49 @@
+{
+  stdenv,
+  fetchurl,
+  lib,
+  callPackage,
+  qt6Packages,
+}:
+
+let
+  # Upstream replaces minor versions, so use archived URLs.
+  srcs = rec {
+    x86_64-linux = fetchurl {
+      url = "https://web.archive.org/web/20240612193642id_/https://ftp.perforce.com/perforce/r24.2/bin.linux26x86_64/p4v.tgz";
+      sha256 = "sha256-HA99fHcmgli/vVnr0M8ZJEsaZ2ZLzpG3M8S77oDYJyE=";
+    };
+    aarch64-darwin = fetchurl {
+      url = "https://web.archive.org/web/20240612194532id_/https://ftp.perforce.com/perforce/r24.2/bin.macosx12u/P4V.dmg";
+      sha256 = "sha256-PS7gfDdWspyL//YWLkrsGi5wh6SIeAry2yef1/V0d6o=";
+    };
+    # this is universal
+    x86_64-darwin = aarch64-darwin;
+  };
+
+  mkDerivation =
+    if stdenv.hostPlatform.isDarwin then
+      callPackage ./darwin.nix { }
+    else
+      qt6Packages.callPackage ./linux.nix { };
+in
+mkDerivation {
+  pname = "p4v";
+  version = "2024.2/2606884";
+
+  src =
+    srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  meta = {
+    description = "Perforce Helix Visual Client";
+    homepage = "https://www.perforce.com";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfreeRedistributable;
+    platforms = builtins.attrNames srcs;
+    maintainers = with lib.maintainers; [
+      impl
+      nathyong
+      nioncode
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2f9e52e654f5..a5858258426a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9708,8 +9708,6 @@ with pkgs;
     protobuf = protobuf_21;
   };
 
-  p4v = qt6Packages.callPackage ../applications/version-management/p4v { };
-
   pcmanfm-qt = lxqt.pcmanfm-qt;
 
   pijuice = with python3Packages; toPythonApplication pijuice;
