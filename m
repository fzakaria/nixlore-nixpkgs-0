From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/24] cplex: migrate to by-name
Date: Mon, 27 Apr 2026 13:46:10 +0000
Message-ID: <514031.patch.7d6386fbe94f@nixpkgs.nixlore.dev>
In-Reply-To: <514031@nixpkgs.nixlore.dev>
References: <514031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514031/commits/7d6386fbe94f125ebf91a863506b87095fb30a17
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/cplex/default.nix            | 183 -----------------
 pkgs/by-name/cp/cplex/package.nix             | 184 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 184 insertions(+), 185 deletions(-)
 delete mode 100644 pkgs/applications/science/math/cplex/default.nix
 create mode 100644 pkgs/by-name/cp/cplex/package.nix

diff --git a/pkgs/applications/science/math/cplex/default.nix b/pkgs/applications/science/math/cplex/default.nix
deleted file mode 100644
index ebb625b56c3e..000000000000
--- a/pkgs/applications/science/math/cplex/default.nix
+++ /dev/null
@@ -1,183 +0,0 @@
-{
-  lib,
-  stdenv,
-  autoPatchelfHook,
-  makeDesktopItem,
-  copyDesktopItems,
-  makeWrapper,
-  alsa-lib,
-  glib,
-  glib-networking,
-  gsettings-desktop-schemas,
-  gtk3,
-  libsecret,
-  openjdk,
-  sqlite,
-  unixodbc,
-  gtk2,
-  libxtst,
-  glibcLocales,
-  releasePath ? null,
-}:
-
-# To use this package, you need to download your own cplex installer from IBM
-# and override the releasePath attribute to point to the location of the file.
-#
-# Note: cplex creates an individual build for each license which screws
-# somewhat with the use of functions like requireFile as the hash will be
-# different for every user.
-
-stdenv.mkDerivation rec {
-  pname = "cplex";
-  version = "22.11";
-
-  src =
-    if releasePath == null then
-      throw ''
-        This nix expression requires that the cplex installer is already
-        downloaded to your machine. Get it from IBM:
-        https://www.ibm.com/support/pages/downloading-ibm-ilog-cplex-optimization-studio-2211
-
-        Set `cplex.releasePath = /path/to/download;` in your
-        ~/.config/nixpkgs/config.nix for `nix-*` commands, or
-        `config.cplex.releasePath = /path/to/download;` in your
-        `configuration.nix` for NixOS.
-      ''
-    else
-      releasePath;
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    copyDesktopItems
-    makeWrapper
-    openjdk
-  ];
-  buildInputs = [
-    alsa-lib
-    gsettings-desktop-schemas
-    gtk2
-    sqlite
-    unixodbc
-    libxtst
-    glibcLocales
-  ];
-
-  unpackPhase = "cp $src $name";
-
-  postPatch = ''
-    sed -i -e 's|/usr/bin/tr"|tr"         |' $name
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-     export JAVA_TOOL_OPTIONS=-Djdk.util.zip.disableZip64ExtraFieldValidation=true
-    sh $name LAX_VM "$(command -v java)" -i silent -DLICENSE_ACCEPTED=TRUE -DUSER_INSTALL_DIR=$out
-
-    runHook postBuild
-  '';
-
-  installPhase =
-    let
-      libraryPath = lib.makeLibraryPath [
-        stdenv.cc.cc
-        glib
-        gtk2
-        gtk3
-        libsecret
-        libxtst
-      ];
-    in
-    ''
-      runHook preInstall
-
-      mkdir -p $out/bin
-
-      for pgm in \
-        $out/opl/bin/x86-64_linux/oplrun \
-        $out/opl/bin/x86-64_linux/oplrunjava \
-        $out/opl/oplide/oplide \
-        $out/cplex/bin/x86-64_linux/cplex \
-        $out/cpoptimizer/bin/x86-64_linux/cpoptimizer
-      do
-        makeWrapperArgs=(
-          --set-default LOCALE_ARCHIVE ${glibcLocales}/lib/locale/locale-archive
-        )
-
-        if [[ "$pgm" = "$out/opl/oplide/oplide" ]]; then
-          makeWrapperArgs+=(
-            --prefix LD_LIBRARY_PATH : ${libraryPath}
-            --prefix GIO_EXTRA_MODULES : "${glib-networking}/lib/gio/modules"
-            --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH"
-          )
-        fi
-
-        makeWrapper "$pgm" "$out/bin/$(basename "$pgm")" "''${makeWrapperArgs[@]}"
-      done
-
-      mkdir -p $out/share/pixmaps
-      ln -s $out/opl/oplide/icon.xpm $out/share/pixmaps/oplide.xpm
-
-      mkdir -p $out/share/doc
-      mv $out/doc $out/share/doc/$name
-
-      mkdir -p $out/share/licenses
-      mv $out/license $out/share/licenses/$name
-
-      runHook postInstall
-    '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "oplide";
-      desktopName = "IBM ILOG CPLEX Optimization Studio";
-      genericName = "Optimization Software";
-      icon = "oplide";
-      exec = "oplide";
-      categories = [
-        "Development"
-        "IDE"
-        "Math"
-        "Science"
-      ];
-    })
-  ];
-
-  fixupPhase = ''
-    runHook preFixup
-
-    rm -r $out/Uninstall
-
-    bins=(
-      $out/bin/*
-      $out/cplex/bin/x86-64_linux/cplex
-      $out/cplex/bin/x86-64_linux/cplexamp
-      $out/cpoptimizer/bin/x86-64_linux/cpoptimizer
-      $out/opl/bin/x86-64_linux/oplrun
-      $out/opl/bin/x86-64_linux/oplrunjava
-      $out/opl/oplide/jre/bin/*
-      $out/opl/oplide/oplide
-    )
-
-    find $out -type d -exec chmod 755 {} \;
-    find $out -type f -exec chmod 644 {} \;
-    chmod +111 "''${bins[@]}"
-
-    runHook postFixup
-  '';
-
-  passthru = {
-    libArch = "x86-64_linux";
-    libSuffix = "${version}0";
-  };
-
-  meta = {
-    description = "Optimization solver for mathematical programming";
-    homepage = "https://www.ibm.com/be-en/marketplace/ibm-ilog-cplex";
-    mainProgram = "cplex";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [ bfortz ];
-  };
-}
diff --git a/pkgs/by-name/cp/cplex/package.nix b/pkgs/by-name/cp/cplex/package.nix
new file mode 100644
index 000000000000..ecc95f675c4b
--- /dev/null
+++ b/pkgs/by-name/cp/cplex/package.nix
@@ -0,0 +1,184 @@
+{
+  lib,
+  stdenv,
+  autoPatchelfHook,
+  makeDesktopItem,
+  copyDesktopItems,
+  makeWrapper,
+  alsa-lib,
+  glib,
+  glib-networking,
+  gsettings-desktop-schemas,
+  gtk3,
+  libsecret,
+  openjdk,
+  sqlite,
+  unixodbc,
+  gtk2,
+  libxtst,
+  glibcLocales,
+  config,
+  releasePath ? config.cplex.releasePath or null,
+}:
+
+# To use this package, you need to download your own cplex installer from IBM
+# and override the releasePath attribute to point to the location of the file.
+#
+# Note: cplex creates an individual build for each license which screws
+# somewhat with the use of functions like requireFile as the hash will be
+# different for every user.
+
+stdenv.mkDerivation rec {
+  pname = "cplex";
+  version = "22.11";
+
+  src =
+    if releasePath == null then
+      throw ''
+        This nix expression requires that the cplex installer is already
+        downloaded to your machine. Get it from IBM:
+        https://www.ibm.com/support/pages/downloading-ibm-ilog-cplex-optimization-studio-2211
+
+        Set `cplex.releasePath = /path/to/download;` in your
+        ~/.config/nixpkgs/config.nix for `nix-*` commands, or
+        `config.cplex.releasePath = /path/to/download;` in your
+        `configuration.nix` for NixOS.
+      ''
+    else
+      releasePath;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+    makeWrapper
+    openjdk
+  ];
+  buildInputs = [
+    alsa-lib
+    gsettings-desktop-schemas
+    gtk2
+    sqlite
+    unixodbc
+    libxtst
+    glibcLocales
+  ];
+
+  unpackPhase = "cp $src $name";
+
+  postPatch = ''
+    sed -i -e 's|/usr/bin/tr"|tr"         |' $name
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+     export JAVA_TOOL_OPTIONS=-Djdk.util.zip.disableZip64ExtraFieldValidation=true
+    sh $name LAX_VM "$(command -v java)" -i silent -DLICENSE_ACCEPTED=TRUE -DUSER_INSTALL_DIR=$out
+
+    runHook postBuild
+  '';
+
+  installPhase =
+    let
+      libraryPath = lib.makeLibraryPath [
+        stdenv.cc.cc
+        glib
+        gtk2
+        gtk3
+        libsecret
+        libxtst
+      ];
+    in
+    ''
+      runHook preInstall
+
+      mkdir -p $out/bin
+
+      for pgm in \
+        $out/opl/bin/x86-64_linux/oplrun \
+        $out/opl/bin/x86-64_linux/oplrunjava \
+        $out/opl/oplide/oplide \
+        $out/cplex/bin/x86-64_linux/cplex \
+        $out/cpoptimizer/bin/x86-64_linux/cpoptimizer
+      do
+        makeWrapperArgs=(
+          --set-default LOCALE_ARCHIVE ${glibcLocales}/lib/locale/locale-archive
+        )
+
+        if [[ "$pgm" = "$out/opl/oplide/oplide" ]]; then
+          makeWrapperArgs+=(
+            --prefix LD_LIBRARY_PATH : ${libraryPath}
+            --prefix GIO_EXTRA_MODULES : "${glib-networking}/lib/gio/modules"
+            --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH"
+          )
+        fi
+
+        makeWrapper "$pgm" "$out/bin/$(basename "$pgm")" "''${makeWrapperArgs[@]}"
+      done
+
+      mkdir -p $out/share/pixmaps
+      ln -s $out/opl/oplide/icon.xpm $out/share/pixmaps/oplide.xpm
+
+      mkdir -p $out/share/doc
+      mv $out/doc $out/share/doc/$name
+
+      mkdir -p $out/share/licenses
+      mv $out/license $out/share/licenses/$name
+
+      runHook postInstall
+    '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "oplide";
+      desktopName = "IBM ILOG CPLEX Optimization Studio";
+      genericName = "Optimization Software";
+      icon = "oplide";
+      exec = "oplide";
+      categories = [
+        "Development"
+        "IDE"
+        "Math"
+        "Science"
+      ];
+    })
+  ];
+
+  fixupPhase = ''
+    runHook preFixup
+
+    rm -r $out/Uninstall
+
+    bins=(
+      $out/bin/*
+      $out/cplex/bin/x86-64_linux/cplex
+      $out/cplex/bin/x86-64_linux/cplexamp
+      $out/cpoptimizer/bin/x86-64_linux/cpoptimizer
+      $out/opl/bin/x86-64_linux/oplrun
+      $out/opl/bin/x86-64_linux/oplrunjava
+      $out/opl/oplide/jre/bin/*
+      $out/opl/oplide/oplide
+    )
+
+    find $out -type d -exec chmod 755 {} \;
+    find $out -type f -exec chmod 644 {} \;
+    chmod +111 "''${bins[@]}"
+
+    runHook postFixup
+  '';
+
+  passthru = {
+    libArch = "x86-64_linux";
+    libSuffix = "${version}0";
+  };
+
+  meta = {
+    description = "Optimization solver for mathematical programming";
+    homepage = "https://www.ibm.com/be-en/marketplace/ibm-ilog-cplex";
+    mainProgram = "cplex";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ bfortz ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 91d602662d73..fa027bd4f1db 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1625,8 +1625,6 @@ with pkgs;
 
   intelLlvmStdenv = intel-llvm.stdenv;
 
-  cplex = callPackage ../applications/science/math/cplex (config.cplex or { });
-
   cot = with python3Packages; toPythonApplication cot;
 
   crossplane = with python3Packages; toPythonApplication crossplane;
