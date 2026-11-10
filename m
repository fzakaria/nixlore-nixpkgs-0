From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] sweethome3d: migrate to by-name
Date: Tue, 10 Nov 2026 21:26:48 +0000
Message-ID: <586416.patch.32b310db6db7@nixpkgs.nixlore.dev>
In-Reply-To: <586416@nixpkgs.nixlore.dev>
References: <586416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586416/commits/32b310db6db725da9add034cb80483a24aac5374
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/sweethome3d/build-xml.patch          |  15 --
 .../misc/sweethome3d/config.patch             |  13 --
 pkgs/applications/misc/sweethome3d/darwin.nix |  53 -------
 .../applications/misc/sweethome3d/default.nix |  62 --------
 .../applications/misc/sweethome3d/editors.nix | 134 ----------------
 pkgs/applications/misc/sweethome3d/linux.nix  | 144 -----------------
 .../sweethome3d-furniture-editor/package.nix  |  93 +++++++++++
 .../sweethome3d-textures-editor/package.nix   |  93 +++++++++++
 pkgs/by-name/sw/sweethome3d/build-xml.patch   |  15 ++
 pkgs/by-name/sw/sweethome3d/config.patch      |  13 ++
 pkgs/by-name/sw/sweethome3d/darwin.nix        |  55 +++++++
 pkgs/by-name/sw/sweethome3d/linux.nix         | 146 ++++++++++++++++++
 pkgs/by-name/sw/sweethome3d/package.nix       |  57 +++++++
 pkgs/top-level/all-packages.nix               |   7 -
 14 files changed, 472 insertions(+), 428 deletions(-)
 delete mode 100644 pkgs/applications/misc/sweethome3d/build-xml.patch
 delete mode 100644 pkgs/applications/misc/sweethome3d/config.patch
 delete mode 100644 pkgs/applications/misc/sweethome3d/darwin.nix
 delete mode 100644 pkgs/applications/misc/sweethome3d/default.nix
 delete mode 100644 pkgs/applications/misc/sweethome3d/editors.nix
 delete mode 100644 pkgs/applications/misc/sweethome3d/linux.nix
 create mode 100644 pkgs/by-name/sw/sweethome3d-furniture-editor/package.nix
 create mode 100644 pkgs/by-name/sw/sweethome3d-textures-editor/package.nix
 create mode 100644 pkgs/by-name/sw/sweethome3d/build-xml.patch
 create mode 100644 pkgs/by-name/sw/sweethome3d/config.patch
 create mode 100644 pkgs/by-name/sw/sweethome3d/darwin.nix
 create mode 100644 pkgs/by-name/sw/sweethome3d/linux.nix
 create mode 100644 pkgs/by-name/sw/sweethome3d/package.nix

diff --git a/pkgs/applications/misc/sweethome3d/build-xml.patch b/pkgs/applications/misc/sweethome3d/build-xml.patch
deleted file mode 100644
index 133fe07d49d9..000000000000
--- a/pkgs/applications/misc/sweethome3d/build-xml.patch
+++ /dev/null
@@ -1,15 +0,0 @@
---- /build.xml
-+++ /build.xml
-@@ -1134,6 +1134,12 @@
-       <arg value="${javaHome_macosx_arm64}/legal"/>
-       <arg value="install/macosx/SweetHome3D-${version}/Sweet Home 3D.app/Contents/runtime/Contents/Home"/>
-     </exec>
-+    <!-- Fix permissions -->
-+    <exec executable="chmod" failonerror="yes">
-+      <arg value="-R"/>
-+      <arg value="u+w"/>
-+      <arg value="install/macosx/SweetHome3D-${version}/Sweet Home 3D.app/Contents/runtime/Contents/Home/legal"/>
-+    </exec>
-     <!-- Remove legal files not exported by jpackage -->
-     <delete dir="install/macosx/SweetHome3D-${version}/Sweet Home 3D.app/Contents/runtime/Contents/Home/legal/jdk.jcmd"/>
-     <delete dir="install/macosx/SweetHome3D-${version}/Sweet Home 3D.app/Contents/runtime/Contents/Home/legal/jdk.internal.vm.compiler"/>
diff --git a/pkgs/applications/misc/sweethome3d/config.patch b/pkgs/applications/misc/sweethome3d/config.patch
deleted file mode 100644
index 3ecfe923414d..000000000000
--- a/pkgs/applications/misc/sweethome3d/config.patch
+++ /dev/null
@@ -1,13 +0,0 @@
---- "a/install/macosx/Sweet Home 3D/Contents/app/SweetHome3D.cfg"
-+++ "b/install/macosx/Sweet Home 3D/Contents/app/SweetHome3D.cfg"
-@@ -6,6 +6,10 @@
- 
- [JavaOptions]
- java-options=-Xmx2000m
-+java-options=--add-opens=java.desktop/java.awt=ALL-UNNAMED
-+java-options=--add-opens=java.desktop/sun.awt=ALL-UNNAMED
-+java-options=--add-opens=java.desktop/com.apple.eio=ALL-UNNAMED
-+java-options=--add-opens=java.desktop/com.apple.eawt=ALL-UNNAMED
- java-options=-Djava.library.path=$APPDIR
- java-options=-Djogamp.gluegen.UseTempJarCache=false
- java-options=-Djava.locale.providers=COMPAT,SPI
diff --git a/pkgs/applications/misc/sweethome3d/darwin.nix b/pkgs/applications/misc/sweethome3d/darwin.nix
deleted file mode 100644
index 0c5571895b69..000000000000
--- a/pkgs/applications/misc/sweethome3d/darwin.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  stdenv,
-  makeBinaryWrapper,
-  zulu,
-  ant,
-  darwin,
-
-  pname,
-  version,
-  src,
-  meta,
-  patches,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  inherit
-    pname
-    version
-    src
-    meta
-    patches
-    ;
-
-  nativeBuildInputs = [
-    darwin.autoSignDarwinBinariesHook
-    makeBinaryWrapper
-    ant
-  ];
-  buildInputs = [
-    zulu
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    ant macosxBundle -DjavaHome_macosx_arm64=${zulu.home}/zulu-${lib.versions.major zulu.version}.jdk/Contents/Home
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/Applications
-    mv "install/macosx/SweetHome3D-${finalAttrs.version}/Sweet Home 3D.app" $out/Applications
-    makeWrapper "$out/Applications/Sweet Home 3D.app/Contents/MacOS/SweetHome3D" $out/bin/sweethome3d
-
-    runHook postInstall
-  '';
-
-  dontStrip = true;
-})
diff --git a/pkgs/applications/misc/sweethome3d/default.nix b/pkgs/applications/misc/sweethome3d/default.nix
deleted file mode 100644
index 0da213e0e62d..000000000000
--- a/pkgs/applications/misc/sweethome3d/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  fetchzip,
-  stdenv,
-  callPackage,
-}:
-
-let
-  pname = "sweethome3d";
-  version = "7.6.1";
-
-  src = fetchzip {
-    url = "mirror://sourceforge/sweethome3d/SweetHome3D-${version}-src.zip";
-    hash = "sha256-6ZPQo9ZFiUMeQKagxs2rtyi8r99Wtimt/1tqn60GwPc=";
-  };
-
-  patches = [
-    ./build-xml.patch
-    ./config.patch
-  ];
-
-  meta = {
-    homepage = "https://www.sweethome3d.com/index.jsp";
-    description = "Design and visualize your future home";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      edwtjo
-      DimitarNestorov
-    ];
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-      "aarch64-darwin"
-    ];
-    mainProgram = "sweethome3d";
-    # last successful hydra build on darwin was in 2025
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-in
-{
-  application =
-    if stdenv.hostPlatform.isDarwin then
-      callPackage ./darwin.nix {
-        inherit
-          pname
-          version
-          src
-          meta
-          patches
-          ;
-      }
-    else
-      callPackage ./linux.nix {
-        inherit
-          pname
-          version
-          src
-          meta
-          patches
-          ;
-      };
-}
diff --git a/pkgs/applications/misc/sweethome3d/editors.nix b/pkgs/applications/misc/sweethome3d/editors.nix
deleted file mode 100644
index 8a9959832da7..000000000000
--- a/pkgs/applications/misc/sweethome3d/editors.nix
+++ /dev/null
@@ -1,134 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  makeWrapper,
-  makeDesktopItem,
-  jdk,
-  ant,
-  stripJavaArchivesHook,
-  gtk3,
-  gsettings-desktop-schemas,
-  sweethome3dApp,
-  unzip,
-}:
-
-let
-
-  sweetExec = m: "sweethome3d-" + lib.removeSuffix "libraryeditor" (lib.toLower m) + "-editor";
-
-  mkEditorProject =
-    {
-      pname,
-      module,
-      version,
-      src,
-      license,
-      description,
-      desktopName,
-    }:
-
-    stdenv.mkDerivation rec {
-      application = sweethome3dApp;
-      inherit
-        pname
-        module
-        version
-        src
-        description
-        ;
-      exec = sweetExec module;
-      editorItem = makeDesktopItem {
-        inherit exec desktopName;
-        name = pname;
-        comment = description;
-        genericName = "Computer Aided (Interior) Design";
-        categories = [
-          "Graphics"
-          "2DGraphics"
-          "3DGraphics"
-        ];
-      };
-
-      nativeBuildInputs = [
-        makeWrapper
-        stripJavaArchivesHook
-      ];
-      buildInputs = [
-        ant
-        jdk
-        gtk3
-        gsettings-desktop-schemas
-      ];
-
-      # upstream targets Java 7 by default
-      env.ANT_ARGS = "-DappletClassSource=8 -DappletClassTarget=8 -DclassSource=8 -DclassTarget=8";
-
-      postPatch = ''
-        sed -i -e 's,../SweetHome3D,${sweethome3dApp.src},g' build.xml
-        sed -i -e 's,lib/macosx/java3d-1.6/jogl-all.jar,lib/java3d-1.6/jogl-all.jar,g' build.xml
-      '';
-
-      buildPhase = ''
-        runHook preBuild
-
-        ant -lib ${sweethome3dApp.src}/libtest -lib ${sweethome3dApp.src}/lib -lib ${jdk}/lib
-
-        runHook postBuild
-      '';
-
-      installPhase = ''
-        mkdir -p $out/bin
-        mkdir -p $out/share/{java,applications}
-        cp ${module}-${version}.jar $out/share/java/.
-        cp "${editorItem}/share/applications/"* $out/share/applications
-        makeWrapper ${jdk}/bin/java $out/bin/$exec \
-          --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS:${gtk3.out}/share:${gsettings-desktop-schemas}/share:$out/share:$GSETTINGS_SCHEMAS_PATH" \
-          --add-flags "-jar $out/share/java/${module}-${version}.jar -d${toString stdenv.hostPlatform.parsed.cpu.bits}"
-      '';
-
-      dontStrip = true;
-
-      meta = {
-        homepage = "http://www.sweethome3d.com/index.jsp";
-        inherit description;
-        inherit license;
-        maintainers = [ lib.maintainers.edwtjo ];
-        platforms = lib.platforms.linux;
-        mainProgram = exec;
-      };
-
-    };
-
-  d2u = lib.replaceStrings [ "." ] [ "_" ];
-
-in
-{
-
-  textures-editor = mkEditorProject rec {
-    version = "1.7";
-    module = "TexturesLibraryEditor";
-    pname = module;
-    description = "Easily create SH3T files and edit the properties of the texture images it contain";
-    license = lib.licenses.gpl2Plus;
-    src = fetchzip {
-      url = "mirror://sourceforge/sweethome3d/${module}-${version}-src.zip";
-      hash = "sha256-v8hMEUujTgWvFnBTF8Dnd1iWgoIXBzGMUxBgmjdxx+g=";
-    };
-    desktopName = "Sweet Home 3D - Textures Library Editor";
-  };
-
-  furniture-editor = mkEditorProject rec {
-    version = "1.28";
-    module = "FurnitureLibraryEditor";
-    pname = module;
-    description = "Quickly create SH3F files and edit the properties of the 3D models it contain";
-    license = lib.licenses.gpl2Plus;
-    src = fetchzip {
-      url = "mirror://sourceforge/sweethome3d/${module}-${version}-src.zip";
-      hash = "sha256-pqsSxQPzsyx4PS98fgU6UFhPWhpQoepGm0uJtkvV46c=";
-    };
-    desktopName = "Sweet Home 3D - Furniture Library Editor";
-  };
-
-}
diff --git a/pkgs/applications/misc/sweethome3d/linux.nix b/pkgs/applications/misc/sweethome3d/linux.nix
deleted file mode 100644
index 36e91da51fdb..000000000000
--- a/pkgs/applications/misc/sweethome3d/linux.nix
+++ /dev/null
@@ -1,144 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  makeWrapper,
-  makeDesktopItem,
-  jdk,
-  ant,
-  stripJavaArchivesHook,
-  gtk3,
-  gsettings-desktop-schemas,
-  p7zip,
-  autoPatchelfHook,
-  libxxf86vm,
-  libGL,
-  copyDesktopItems,
-
-  pname,
-  version,
-  src,
-  meta,
-  patches,
-}:
-
-let
-
-  # TODO: Should we move this to `lib`? Seems like its would be useful in many cases.
-  extensionOf =
-    filePath: lib.concatStringsSep "." (lib.tail (lib.splitString "." (baseNameOf filePath)));
-
-  installIcons =
-    iconName: icons:
-    lib.concatStringsSep "\n" (
-      lib.mapAttrsToList (size: iconFile: ''
-        mkdir -p "$out/share/icons/hicolor/${size}/apps"
-        ln -s -T "${iconFile}" "$out/share/icons/hicolor/${size}/apps/${iconName}.${extensionOf iconFile}"
-      '') icons
-    );
-
-  icons = {
-    "32x32" = fetchurl {
-      url = "http://sweethome3d.cvs.sourceforge.net/viewvc/sweethome3d/SweetHome3D/deploy/SweetHome3DIcon32x32.png";
-      sha256 = "1r2fhfg27mx00nfv0qj66rhf719s2g1vhdis7bdc9mqk9x0mb0ir";
-    };
-    "48x48" = fetchurl {
-      url = "http://sweethome3d.cvs.sourceforge.net/viewvc/sweethome3d/SweetHome3D/deploy/SweetHome3DIcon48x48.png";
-      sha256 = "1ap6d75dyqqvx21wddvn8vw2apq3v803vmbxdriwd0dw9rq3zn4g";
-    };
-  };
-
-in
-stdenv.mkDerivation {
-  inherit
-    pname
-    version
-    src
-    meta
-    patches
-    ;
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "sweethome3d";
-      desktopName = "Sweet Home 3D";
-      icon = "sweethome3d";
-      comment = meta.description;
-      exec = meta.mainProgram;
-      genericName = "Computer Aided (Interior) Design";
-      categories = [
-        "Graphics"
-        "2DGraphics"
-        "3DGraphics"
-      ];
-    })
-  ];
-
-  postPatch = ''
-    substituteInPlace src/com/eteks/sweethome3d/SweetHome3DBootstrap.java \
-      --replace-fail '"com.eteks.sweethome3d",' \
-        '"com.eteks.sweethome3d", "com.sm.sweethome3d",'
-
-    addAutoPatchelfSearchPath ${jdk}/lib/openjdk/lib/
-    autoPatchelf lib
-
-    # Nix cannot see the runtime references to the paths we just patched in
-    # once they've been compressed into the .jar. Scan for and remember them
-    # as plain text so they don't get overlooked.
-    find . -name '*.so' | xargs strings | { grep '/nix/store' || :; } >> ./.jar-paths
-  '';
-
-  nativeBuildInputs = [
-    makeWrapper
-    autoPatchelfHook
-    stripJavaArchivesHook
-    copyDesktopItems
-  ];
-  buildInputs = [
-    ant
-    jdk
-    p7zip
-    gtk3
-    gsettings-desktop-schemas
-    libxxf86vm
-  ];
-
-  # upstream targets Java 7 by default
-  env.ANT_ARGS = "-DappletClassSource=8 -DappletClassTarget=8 -DclassSource=8 -DclassTarget=8";
-
-  buildPhase = ''
-    runHook preBuild
-
-    ant furniture textures help
-    mkdir -p $out/share/{java,applications}
-    mv "build/"*.jar $out/share/java/.
-    ant
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    cp install/SweetHome3D-${version}.jar $out/share/java/.
-
-    ${installIcons "sweethome3d" icons}
-
-    makeWrapper ${jdk}/bin/java $out/bin/${meta.mainProgram} \
-      --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS:${gtk3.out}/share:${gsettings-desktop-schemas}/share:$out/share:$GSETTINGS_SCHEMAS_PATH" \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL ]}" \
-      --add-flags "-Dsun.java2d.opengl=true -Dcom.eteks.sweethome3d.j3d.useOffScreen3DView=true -jar $out/share/java/SweetHome3D-${version}.jar -cp $out/share/java/Furniture.jar:$out/share/java/Textures.jar:$out/share/java/Help.jar -d${toString stdenv.hostPlatform.parsed.cpu.bits}"
-
-
-    # remember the store paths found inside the .jar libraries. note that
-    # which file they are in does not matter in particular, just that some
-    # file somewhere lists them in plain-text
-    mkdir -p $out/nix-support
-    cp .jar-paths $out/nix-support/depends
-
-    runHook postInstall
-  '';
-
-  dontStrip = true;
-}
diff --git a/pkgs/by-name/sw/sweethome3d-furniture-editor/package.nix b/pkgs/by-name/sw/sweethome3d-furniture-editor/package.nix
new file mode 100644
index 000000000000..a4a9ac58b773
--- /dev/null
+++ b/pkgs/by-name/sw/sweethome3d-furniture-editor/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  makeWrapper,
+  makeDesktopItem,
+  jdk,
+  ant,
+  stripJavaArchivesHook,
+  glib,
+  gtk3,
+  gsettings-desktop-schemas,
+  sweethome3d,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "FurnitureLibraryEditor";
+  version = "1.28";
+
+  src = fetchzip {
+    url = "mirror://sourceforge/sweethome3d/FurnitureLibraryEditor-${finalAttrs.version}-src.zip";
+    hash = "sha256-pqsSxQPzsyx4PS98fgU6UFhPWhpQoepGm0uJtkvV46c=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    ant
+    glib
+    jdk
+    makeWrapper
+    stripJavaArchivesHook
+  ];
+  buildInputs = [
+    gtk3
+    gsettings-desktop-schemas
+  ];
+
+  # upstream targets Java 7 by default
+  env.ANT_ARGS = "-DappletClassSource=8 -DappletClassTarget=8 -DclassSource=8 -DclassTarget=8";
+
+  postPatch = ''
+    sed -i -e 's,../SweetHome3D,${sweethome3d.src},g' build.xml
+    sed -i -e 's,lib/macosx/java3d-1.6/jogl-all.jar,lib/java3d-1.6/jogl-all.jar,g' build.xml
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    ant -lib ${sweethome3d.src}/libtest -lib ${sweethome3d.src}/lib -lib ${jdk}/lib
+
+    runHook postBuild
+  '';
+
+  desktopItem = makeDesktopItem {
+    name = finalAttrs.pname;
+    exec = finalAttrs.meta.mainProgram;
+    desktopName = "Sweet Home 3D - Furniture Library Editor";
+    comment = finalAttrs.meta.description;
+    genericName = "Computer Aided (Interior) Design";
+    categories = [
+      "Graphics"
+      "2DGraphics"
+      "3DGraphics"
+    ];
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    mkdir -p $out/share/{java,applications}
+    cp FurnitureLibraryEditor-${finalAttrs.version}.jar $out/share/java/.
+    cp "${finalAttrs.desktopItem}/share/applications/"* $out/share/applications
+    makeWrapper ${jdk}/bin/java $out/bin/${finalAttrs.meta.mainProgram} \
+      --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS:${gtk3.out}/share:${gsettings-desktop-schemas}/share:$out/share:$GSETTINGS_SCHEMAS_PATH" \
+      --add-flags "-jar $out/share/java/FurnitureLibraryEditor-${finalAttrs.version}.jar -d${toString stdenv.hostPlatform.parsed.cpu.bits}"
+
+    runHook postInstall
+  '';
+
+  dontStrip = true;
+
+  meta = {
+    homepage = "https://www.sweethome3d.com/index.jsp";
+    description = "Quickly create SH3F files and edit the properties of the 3D models it contain";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.edwtjo ];
+    platforms = lib.platforms.linux;
+    mainProgram = "sweethome3d-furniture-editor";
+  };
+})
diff --git a/pkgs/by-name/sw/sweethome3d-textures-editor/package.nix b/pkgs/by-name/sw/sweethome3d-textures-editor/package.nix
new file mode 100644
index 000000000000..a2b56af379fd
--- /dev/null
+++ b/pkgs/by-name/sw/sweethome3d-textures-editor/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  makeWrapper,
+  makeDesktopItem,
+  jdk,
+  ant,
+  stripJavaArchivesHook,
+  glib,
+  gtk3,
+  gsettings-desktop-schemas,
+  sweethome3d,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "TexturesLibraryEditor";
+  version = "1.7";
+
+  src = fetchzip {
+    url = "mirror://sourceforge/sweethome3d/TexturesLibraryEditor-${finalAttrs.version}-src.zip";
+    hash = "sha256-v8hMEUujTgWvFnBTF8Dnd1iWgoIXBzGMUxBgmjdxx+g=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    ant
+    glib
+    jdk
+    makeWrapper
+    stripJavaArchivesHook
+  ];
+  buildInputs = [
+    gtk3
+    gsettings-desktop-schemas
+  ];
+
+  # upstream targets Java 7 by default
+  env.ANT_ARGS = "-DappletClassSource=8 -DappletClassTarget=8 -DclassSource=8 -DclassTarget=8";
+
+  postPatch = ''
+    sed -i -e 's,../SweetHome3D,${sweethome3d.src},g' build.xml
+    sed -i -e 's,lib/macosx/java3d-1.6/jogl-all.jar,lib/java3d-1.6/jogl-all.jar,g' build.xml
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    ant -lib ${sweethome3d.src}/libtest -lib ${sweethome3d.src}/lib -lib ${jdk}/lib
+
+    runHook postBuild
+  '';
+
+  desktopItem = makeDesktopItem {
+    name = finalAttrs.pname;
+    exec = finalAttrs.meta.mainProgram;
+    desktopName = "Sweet Home 3D - Textures Library Editor";
+    comment = finalAttrs.meta.description;
+    genericName = "Computer Aided (Interior) Design";
+    categories = [
+      "Graphics"
+      "2DGraphics"
+      "3DGraphics"
+    ];
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    mkdir -p $out/share/{java,applications}
+    cp TexturesLibraryEditor-${finalAttrs.version}.jar $out/share/java/.
+    cp "${finalAttrs.desktopItem}/share/applications/"* $out/share/applications
+    makeWrapper ${jdk}/bin/java $out/bin/${finalAttrs.meta.mainProgram} \
+      --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS:${gtk3.out}/share:${gsettings-desktop-schemas}/share:$out/share:$GSETTINGS_SCHEMAS_PATH" \
+      --add-flags "-jar $out/share/java/TexturesLibraryEditor-${finalAttrs.version}.jar -d${toString stdenv.hostPlatform.parsed.cpu.bits}"
+
+    runHook postInstall
+  '';
+
+  dontStrip = true;
+
+  meta = {
+    homepage = "https://www.sweethome3d.com/index.jsp";
+    description = "Easily create SH3T files and edit the properties of the texture images it contain";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.edwtjo ];
+    platforms = lib.platforms.linux;
+    mainProgram = "sweethome3d-textures-editor";
+  };
+})
diff --git a/pkgs/by-name/sw/sweethome3d/build-xml.patch b/pkgs/by-name/sw/sweethome3d/build-xml.patch
new file mode 100644
index 000000000000..133fe07d49d9
--- /dev/null
+++ b/pkgs/by-name/sw/sweethome3d/build-xml.patch
@@ -0,0 +1,15 @@
+--- /build.xml
++++ /build.xml
+@@ -1134,6 +1134,12 @@
+       <arg value="${javaHome_macosx_arm64}/legal"/>
+       <arg value="install/macosx/SweetHome3D-${version}/Sweet Home 3D.app/Contents/runtime/Contents/Home"/>
+     </exec>
++    <!-- Fix permissions -->
++    <exec executable="chmod" failonerror="yes">
++      <arg value="-R"/>
++      <arg value="u+w"/>
++      <arg value="install/macosx/SweetHome3D-${version}/Sweet Home 3D.app/Contents/runtime/Contents/Home/legal"/>
++    </exec>
+     <!-- Remove legal files not exported by jpackage -->
+     <delete dir="install/macosx/SweetHome3D-${version}/Sweet Home 3D.app/Contents/runtime/Contents/Home/legal/jdk.jcmd"/>
+     <delete dir="install/macosx/SweetHome3D-${version}/Sweet Home 3D.app/Contents/runtime/Contents/Home/legal/jdk.internal.vm.compiler"/>
diff --git a/pkgs/by-name/sw/sweethome3d/config.patch b/pkgs/by-name/sw/sweethome3d/config.patch
new file mode 100644
index 000000000000..3ecfe923414d
--- /dev/null
+++ b/pkgs/by-name/sw/sweethome3d/config.patch
@@ -0,0 +1,13 @@
+--- "a/install/macosx/Sweet Home 3D/Contents/app/SweetHome3D.cfg"
++++ "b/install/macosx/Sweet Home 3D/Contents/app/SweetHome3D.cfg"
+@@ -6,6 +6,10 @@
+ 
+ [JavaOptions]
+ java-options=-Xmx2000m
++java-options=--add-opens=java.desktop/java.awt=ALL-UNNAMED
++java-options=--add-opens=java.desktop/sun.awt=ALL-UNNAMED
++java-options=--add-opens=java.desktop/com.apple.eio=ALL-UNNAMED
++java-options=--add-opens=java.desktop/com.apple.eawt=ALL-UNNAMED
+ java-options=-Djava.library.path=$APPDIR
+ java-options=-Djogamp.gluegen.UseTempJarCache=false
+ java-options=-Djava.locale.providers=COMPAT,SPI
diff --git a/pkgs/by-name/sw/sweethome3d/darwin.nix b/pkgs/by-name/sw/sweethome3d/darwin.nix
new file mode 100644
index 000000000000..dc6d5deb1d12
--- /dev/null
+++ b/pkgs/by-name/sw/sweethome3d/darwin.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  makeBinaryWrapper,
+  zulu,
+  ant,
+  darwin,
+
+  pname,
+  version,
+  src,
+  meta,
+  patches,
+  passthru,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  inherit
+    pname
+    version
+    src
+    meta
+    patches
+    passthru
+    ;
+
+  nativeBuildInputs = [
+    darwin.autoSignDarwinBinariesHook
+    makeBinaryWrapper
+    ant
+  ];
+  buildInputs = [
+    zulu
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    ant macosxBundle -DjavaHome_macosx_arm64=${zulu.home}/zulu-${lib.versions.major zulu.version}.jdk/Contents/Home
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    mv "install/macosx/SweetHome3D-${finalAttrs.version}/Sweet Home 3D.app" $out/Applications
+    makeWrapper "$out/Applications/Sweet Home 3D.app/Contents/MacOS/SweetHome3D" $out/bin/sweethome3d
+
+    runHook postInstall
+  '';
+
+  dontStrip = true;
+})
diff --git a/pkgs/by-name/sw/sweethome3d/linux.nix b/pkgs/by-name/sw/sweethome3d/linux.nix
new file mode 100644
index 000000000000..4417b1cbb67e
--- /dev/null
+++ b/pkgs/by-name/sw/sweethome3d/linux.nix
@@ -0,0 +1,146 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  makeDesktopItem,
+  jdk,
+  ant,
+  stripJavaArchivesHook,
+  gtk3,
+  gsettings-desktop-schemas,
+  p7zip,
+  autoPatchelfHook,
+  libxxf86vm,
+  libGL,
+  copyDesktopItems,
+
+  pname,
+  version,
+  src,
+  meta,
+  patches,
+  passthru,
+}:
+
+let
+
+  # TODO: Should we move this to `lib`? Seems like its would be useful in many cases.
+  extensionOf =
+    filePath: lib.concatStringsSep "." (lib.tail (lib.splitString "." (baseNameOf filePath)));
+
+  installIcons =
+    iconName: icons:
+    lib.concatStringsSep "\n" (
+      lib.mapAttrsToList (size: iconFile: ''
+        mkdir -p "$out/share/icons/hicolor/${size}/apps"
+        ln -s -T "${iconFile}" "$out/share/icons/hicolor/${size}/apps/${iconName}.${extensionOf iconFile}"
+      '') icons
+    );
+
+  icons = {
+    "32x32" = fetchurl {
+      url = "http://sweethome3d.cvs.sourceforge.net/viewvc/sweethome3d/SweetHome3D/deploy/SweetHome3DIcon32x32.png";
+      sha256 = "1r2fhfg27mx00nfv0qj66rhf719s2g1vhdis7bdc9mqk9x0mb0ir";
+    };
+    "48x48" = fetchurl {
+      url = "http://sweethome3d.cvs.sourceforge.net/viewvc/sweethome3d/SweetHome3D/deploy/SweetHome3DIcon48x48.png";
+      sha256 = "1ap6d75dyqqvx21wddvn8vw2apq3v803vmbxdriwd0dw9rq3zn4g";
+    };
+  };
+
+in
+stdenv.mkDerivation {
+  inherit
+    pname
+    version
+    src
+    meta
+    patches
+    passthru
+    ;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "sweethome3d";
+      desktopName = "Sweet Home 3D";
+      icon = "sweethome3d";
+      comment = meta.description;
+      exec = meta.mainProgram;
+      genericName = "Computer Aided (Interior) Design";
+      categories = [
+        "Graphics"
+        "2DGraphics"
+        "3DGraphics"
+      ];
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace src/com/eteks/sweethome3d/SweetHome3DBootstrap.java \
+      --replace-fail '"com.eteks.sweethome3d",' \
+        '"com.eteks.sweethome3d", "com.sm.sweethome3d",'
+
+    addAutoPatchelfSearchPath ${jdk}/lib/openjdk/lib/
+    autoPatchelf lib
+
+    # Nix cannot see the runtime references to the paths we just patched in
+    # once they've been compressed into the .jar. Scan for and remember them
+    # as plain text so they don't get overlooked.
+    find . -name '*.so' | xargs strings | { grep '/nix/store' || :; } >> ./.jar-paths
+  '';
+
+  nativeBuildInputs = [
+    makeWrapper
+    autoPatchelfHook
+    stripJavaArchivesHook
+    copyDesktopItems
+  ];
+  buildInputs = [
+    ant
+    jdk
+    p7zip
+    gtk3
+    gsettings-desktop-schemas
+    libxxf86vm
+  ];
+
+  # upstream targets Java 7 by default
+  env.ANT_ARGS = "-DappletClassSource=8 -DappletClassTarget=8 -DclassSource=8 -DclassTarget=8";
+
+  buildPhase = ''
+    runHook preBuild
+
+    ant furniture textures help
+    mkdir -p $out/share/{java,applications}
+    mv "build/"*.jar $out/share/java/.
+    ant
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp install/SweetHome3D-${version}.jar $out/share/java/.
+
+    ${installIcons "sweethome3d" icons}
+
+    makeWrapper ${jdk}/bin/java $out/bin/${meta.mainProgram} \
+      --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS:${gtk3.out}/share:${gsettings-desktop-schemas}/share:$out/share:$GSETTINGS_SCHEMAS_PATH" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL ]}" \
+      --add-flags "-Dsun.java2d.opengl=true -Dcom.eteks.sweethome3d.j3d.useOffScreen3DView=true -jar $out/share/java/SweetHome3D-${version}.jar -cp $out/share/java/Furniture.jar:$out/share/java/Textures.jar:$out/share/java/Help.jar -d${toString stdenv.hostPlatform.parsed.cpu.bits}"
+
+
+    # remember the store paths found inside the .jar libraries. note that
+    # which file they are in does not matter in particular, just that some
+    # file somewhere lists them in plain-text
+    mkdir -p $out/nix-support
+    cp .jar-paths $out/nix-support/depends
+
+    runHook postInstall
+  '';
+
+  dontStrip = true;
+}
diff --git a/pkgs/by-name/sw/sweethome3d/package.nix b/pkgs/by-name/sw/sweethome3d/package.nix
new file mode 100644
index 000000000000..a11500546daa
--- /dev/null
+++ b/pkgs/by-name/sw/sweethome3d/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  config,
+  fetchzip,
+  stdenv,
+  callPackage,
+}:
+
+let
+  pname = "sweethome3d";
+  version = "7.6.1";
+
+  src = fetchzip {
+    url = "mirror://sourceforge/sweethome3d/SweetHome3D-${version}-src.zip";
+    hash = "sha256-6ZPQo9ZFiUMeQKagxs2rtyi8r99Wtimt/1tqn60GwPc=";
+  };
+
+  patches = [
+    ./build-xml.patch
+    ./config.patch
+  ];
+
+  meta = {
+    homepage = "https://www.sweethome3d.com/index.jsp";
+    description = "Design and visualize your future home";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      edwtjo
+      DimitarNestorov
+    ];
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+      "aarch64-darwin"
+    ];
+    mainProgram = "sweethome3d";
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+
+  passthru = lib.optionalAttrs config.allowAliases {
+    # Added 2026-11-10
+    application = throw "'sweethome3d.application' has been renamed to 'sweethome3d'";
+    furniture-editor = throw "'sweethome3d.furniture-editor' has been renamed to 'sweethome3d-furniture-editor'";
+    textures-editor = throw "'sweethome3d.textures-editor' has been renamed to 'sweethome3d-textures-editor'";
+  };
+in
+callPackage (if stdenv.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix) {
+  inherit
+    pname
+    version
+    src
+    meta
+    patches
+    passthru
+    ;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16f763fffbec..e08ce5ce0e1d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8671,13 +8671,6 @@ with pkgs;
     cinny-unwrapped = sable-unwrapped;
   };
 
-  sweethome3d = recurseIntoAttrs (
-    (callPackage ../applications/misc/sweethome3d { })
-    // (callPackage ../applications/misc/sweethome3d/editors.nix {
-      sweethome3dApp = sweethome3d.application;
-    })
-  );
-
   maestral = with python3Packages; toPythonApplication maestral;
 
   myfitnesspal = with python3Packages; toPythonApplication myfitnesspal;
