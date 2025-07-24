From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maptool: remove dependency pins and move to by-name
Date: Thu, 24 Jul 2025 05:17:40 +0000
Message-ID: <427966.patch.83932848d563@nixpkgs.nixlore.dev>
In-Reply-To: <427966@nixpkgs.nixlore.dev>
References: <427966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427966/commits/83932848d563582dd51b1594935ebcd48feb4dbf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maptool/package.nix | 139 ++++++++++++++++++++++++++++
 pkgs/games/maptool/default.nix      | 139 ----------------------------
 pkgs/top-level/all-packages.nix     |   8 --
 3 files changed, 139 insertions(+), 147 deletions(-)
 create mode 100644 pkgs/by-name/ma/maptool/package.nix
 delete mode 100644 pkgs/games/maptool/default.nix

diff --git a/pkgs/by-name/ma/maptool/package.nix b/pkgs/by-name/ma/maptool/package.nix
new file mode 100644
index 000000000000..e1f71c3abf51
--- /dev/null
+++ b/pkgs/by-name/ma/maptool/package.nix
@@ -0,0 +1,139 @@
+{
+  lib,
+  copyDesktopItems,
+  fetchurl,
+  ffmpeg,
+  gitUpdater,
+  jre,
+  libarchive,
+  makeDesktopItem,
+  openjfx,
+  stdenvNoCC,
+  wrapGAppsHook3,
+}:
+let
+  pname = "maptool";
+  version = "1.18.5";
+  repoBase = "https://github.com/RPTools/maptool";
+  src = fetchurl {
+    url = "${repoBase}/releases/download/${version}/maptool-${version}-x86_64.pkg.tar.zst";
+    hash = "sha256-67szWKgx3B5HacpzYThxGDHKHK5qz2GQ15+ZEuEGlAU=";
+  };
+
+  meta = with lib; {
+    description = "Virtual Tabletop for playing roleplaying games with remote players or face to face";
+    mainProgram = "maptool";
+    homepage = "https://www.rptools.net/toolbox/maptool/";
+    sourceProvenance = with sourceTypes; [
+      binaryBytecode
+      binaryNativeCode
+    ];
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [ rhendric ];
+    platforms = [ "x86_64-linux" ];
+  };
+
+  javafxModules = [
+    "base"
+    "controls"
+    "media"
+    "swing"
+    "web"
+    "fxml"
+    "graphics"
+  ];
+
+  appClasspath = "share/${pname}";
+
+  classpath =
+    lib.concatMap (mod: [
+      "${openjfx}/modules_src/javafx.${mod}/module-info.java"
+      "${openjfx}/modules/javafx.${mod}"
+      "${openjfx}/modules_libs/javafx.${mod}"
+    ]) javafxModules
+    ++ [ "$out/${appClasspath}/*" ];
+
+  jvmArgs = [
+    "-cp"
+    (lib.concatStringsSep ":" classpath)
+    "-Xss8M"
+    "-Dsun.java2d.d3d=false"
+    "-Dfile.encoding=UTF-8"
+    "-Dpolyglot.engine.WarnInterpreterOnly=false"
+    "-XX:+ShowCodeDetailsInExceptionMessages"
+    "--add-opens=java.desktop/java.awt=ALL-UNNAMED"
+    "--add-opens=java.desktop/java.awt.geom=ALL-UNNAMED"
+    "--add-opens=java.desktop/sun.awt.geom=ALL-UNNAMED"
+    "--add-opens=java.base/java.util=ALL-UNNAMED"
+    "--add-opens=javafx.web/javafx.scene.web=ALL-UNNAMED"
+    "--add-opens=javafx.web/com.sun.webkit=ALL-UNNAMED"
+    "--add-opens=javafx.web/com.sun.webkit.dom=ALL-UNNAMED"
+    "--add-opens=java.desktop/javax.swing=ALL-UNNAMED"
+    "--add-opens=java.desktop/sun.awt.shell=ALL-UNNAMED"
+    "--add-opens=java.desktop/com.sun.java.swing.plaf.windows=ALL-UNNAMED"
+
+    # disable telemetry (the empty DSN disables the Sentry library, setting the
+    # environment to Development disables some logic inside MapTool)
+    "-Dsentry.dsn"
+    "-Dsentry.environment=Development"
+  ];
+
+  binName = pname;
+  rdnsName = "net.rptools.maptool";
+in
+stdenvNoCC.mkDerivation {
+  inherit
+    pname
+    version
+    src
+    meta
+    ;
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontWrapGApps = true;
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    libarchive
+    wrapGAppsHook3
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = rdnsName;
+      desktopName = "MapTool";
+      icon = rdnsName;
+      exec = binName;
+      comment = meta.description;
+      categories = [ "Game" ];
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    dest=$out/${appClasspath}
+    install -dm755 "$dest"
+    bsdtar -xf "$src" -C "$dest" --strip-components 4 opt/maptool/lib/app/{'*.jar',readme}
+
+    dest=$out/share/icons/hicolor/256x256/apps
+    install -dm755 "$dest"
+    bsdtar -xOf "$src" opt/maptool/lib/MapTool.png > "$dest"/${rdnsName}.png
+
+    dest=$out/bin
+    install -dm755 "$dest"
+    makeWrapper ${lib.getExe jre} "$dest"/${binName} \
+      "''${gappsWrapperArgs[@]}" \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ ffmpeg ]} \
+      --add-flags "${lib.concatStringsSep " " jvmArgs} net.rptools.maptool.client.LaunchInstructions"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = gitUpdater {
+    url = "${repoBase}.git";
+    ignoredVersions = "-";
+  };
+}
diff --git a/pkgs/games/maptool/default.nix b/pkgs/games/maptool/default.nix
deleted file mode 100644
index 92e8b07012e4..000000000000
--- a/pkgs/games/maptool/default.nix
+++ /dev/null
@@ -1,139 +0,0 @@
-{
-  lib,
-  copyDesktopItems,
-  fetchurl,
-  ffmpeg,
-  gitUpdater,
-  jre,
-  libarchive,
-  makeDesktopItem,
-  openjfx,
-  stdenvNoCC,
-  wrapGAppsHook3,
-}:
-let
-  pname = "maptool";
-  version = "1.18.5";
-  repoBase = "https://github.com/RPTools/maptool";
-  src = fetchurl {
-    url = "${repoBase}/releases/download/${version}/maptool-${version}-x86_64.pkg.tar.zst";
-    hash = "sha256-67szWKgx3B5HacpzYThxGDHKHK5qz2GQ15+ZEuEGlAU=";
-  };
-
-  meta = with lib; {
-    description = "Virtual Tabletop for playing roleplaying games with remote players or face to face";
-    mainProgram = "maptool";
-    homepage = "https://www.rptools.net/toolbox/maptool/";
-    sourceProvenance = with sourceTypes; [
-      binaryBytecode
-      binaryNativeCode
-    ];
-    license = licenses.agpl3Plus;
-    maintainers = with maintainers; [ rhendric ];
-    platforms = [ "x86_64-linux" ];
-  };
-
-  javafxModules = [
-    "base"
-    "controls"
-    "media"
-    "swing"
-    "web"
-    "fxml"
-    "graphics"
-  ];
-
-  appClasspath = "share/${pname}";
-
-  classpath =
-    lib.concatMap (mod: [
-      "${openjfx}/modules_src/javafx.${mod}/module-info.java"
-      "${openjfx}/modules/javafx.${mod}"
-      "${openjfx}/modules_libs/javafx.${mod}"
-    ]) javafxModules
-    ++ [ "$out/${appClasspath}/*" ];
-
-  jvmArgs = [
-    "-cp"
-    (lib.concatStringsSep ":" classpath)
-    "-Xss8M"
-    "-Dsun.java2d.d3d=false"
-    "-Dfile.encoding=UTF-8"
-    "-Dpolyglot.engine.WarnInterpreterOnly=false"
-    "-XX:+ShowCodeDetailsInExceptionMessages"
-    "--add-opens=java.desktop/java.awt=ALL-UNNAMED"
-    "--add-opens=java.desktop/java.awt.geom=ALL-UNNAMED"
-    "--add-opens=java.desktop/sun.awt.geom=ALL-UNNAMED"
-    "--add-opens=java.base/java.util=ALL-UNNAMED"
-    "--add-opens=javafx.web/javafx.scene.web=ALL-UNNAMED"
-    "--add-opens=javafx.web/com.sun.webkit=ALL-UNNAMED"
-    "--add-opens=javafx.web/com.sun.webkit.dom=ALL-UNNAMED"
-    "--add-opens=java.desktop/javax.swing=ALL-UNNAMED"
-    "--add-opens=java.desktop/sun.awt.shell=ALL-UNNAMED"
-    "--add-opens=java.desktop/com.sun.java.swing.plaf.windows=ALL-UNNAMED"
-
-    # disable telemetry (the empty DSN disables the Sentry library, setting the
-    # environment to Development disables some logic inside MapTool)
-    "-Dsentry.dsn"
-    "-Dsentry.environment=Development"
-  ];
-
-  binName = pname;
-  rdnsName = "net.rptools.maptool";
-in
-stdenvNoCC.mkDerivation {
-  inherit
-    pname
-    version
-    src
-    meta
-    ;
-
-  dontUnpack = true;
-  dontConfigure = true;
-  dontBuild = true;
-  dontWrapGApps = true;
-
-  nativeBuildInputs = [
-    copyDesktopItems
-    libarchive
-    wrapGAppsHook3
-  ];
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = rdnsName;
-      desktopName = "MapTool";
-      icon = rdnsName;
-      exec = binName;
-      comment = meta.description;
-      categories = [ "Game" ];
-    })
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    dest=$out/${appClasspath}
-    install -dm755 "$dest"
-    bsdtar -xf "$src" -C "$dest" --strip-components 4 opt/maptool/lib/app/{'*.jar',readme}
-
-    dest=$out/share/icons/hicolor/256x256/apps
-    install -dm755 "$dest"
-    bsdtar -xOf "$src" opt/maptool/lib/MapTool.png > "$dest"/${rdnsName}.png
-
-    dest=$out/bin
-    install -dm755 "$dest"
-    makeWrapper ${jre}/bin/java "$dest"/${binName} \
-      "''${gappsWrapperArgs[@]}" \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ ffmpeg ]} \
-      --add-flags "${lib.concatStringsSep " " jvmArgs} net.rptools.maptool.client.LaunchInstructions"
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = gitUpdater {
-    url = "${repoBase}.git";
-    ignoredVersions = "-";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bd669e9b308c..2ea39e86b9ee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13862,14 +13862,6 @@ with pkgs;
 
   liquidwar5 = callPackage ../games/liquidwar/5.nix { };
 
-  maptool = callPackage ../games/maptool {
-    # MapTool is fussy about which JRE it uses; OpenJDK will leave it hanging
-    # at launch in a class initialization deadlock. MapTool ships Temurin with
-    # their pre-built releases so we might as well use it too.
-    jre = temurin-bin-21;
-    openjfx = openjfx21;
-  };
-
   mindustry-wayland = callPackage ../by-name/mi/mindustry/package.nix {
     enableWayland = true;
   };
