From: "silmaril" <github@silmaril.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] jalbum: init at 37.7
Date: Sat, 19 Jul 2025 18:15:55 +0000
Message-ID: <426724.patch.8078e4b9e81e@nixpkgs.nixlore.dev>
In-Reply-To: <426724@nixpkgs.nixlore.dev>
References: <426724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426724/commits/8078e4b9e81e86bbd39d0a01ce6b88b05521e798
X-GitHub-Login: silmaril42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jalbum/package.nix | 84 ++++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/ja/jalbum/package.nix

diff --git a/pkgs/by-name/ja/jalbum/package.nix b/pkgs/by-name/ja/jalbum/package.nix
new file mode 100644
index 000000000000..47bb77794a71
--- /dev/null
+++ b/pkgs/by-name/ja/jalbum/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  fetchzip,
+  makeWrapper,
+  openjdk23,
+  stdenv,
+  copyDesktopItems,
+  makeDesktopItem,
+  writeShellApplication,
+  common-updater-scripts,
+  curl,
+  gnused,
+}:
+let
+  openjdk = openjdk23.override { enableJavaFX = true; };
+in
+stdenv.mkDerivation rec {
+  pname = "jalbum";
+  version = "37.7";
+
+  src = fetchzip {
+    url = "https://download.jalbum.net/download/${version}/jAlbum.zip";
+    sha256 = "QGy8agZ88Q0npcodnP6S/BF4lQEGbUMlQa8v7T2kNWU=";
+  };
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    makeWrapper
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "jalbum";
+      exec = "jalbum";
+      icon = "jalbum";
+      comment = meta.description;
+      genericName = "jalbum";
+      desktopName = "JAlbum";
+      categories = [ "Graphics" ];
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/jalbum
+    cp -r ./* $out/share/jalbum
+
+    mkdir -p $out/share/icons/hicolor/48x48/apps
+    ln -s $out/share/jalbum/icons/JalbumApp48.png \
+      $out/share/icons/hicolor/48x48/apps/jalbum.png
+
+    makeWrapper ${openjdk}/bin/java $out/bin/jalbum \
+      --add-flags "-Xmx8000m \
+      --add-exports=java.desktop/sun.awt.shell=ALL-UNNAMED \
+      -XX:+UseParallelGC \
+      -DmaxSubsampling=2 \
+      -DuseDesktop=true \
+      -jar $out/share/jalbum/JAlbum.jar"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Free Photo Gallery Software for Any Website";
+    homepage = "https://jalbum.net";
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ silmaril ];
+  };
+
+  passthru.updateScript = lib.getExe (writeShellApplication {
+    name = "update-jalbum";
+    runtimeInputs = [
+      curl
+      common-updater-scripts
+      gnused
+    ];
+    text = ''
+      LATEST_VERSION=$(curl -Lsf https://jalbum.net/en/downloadmirror | sed -n 's!^.*<h1>Download jAlbum \(.*\)</h1>!\1!p')
+      update-source-version jalbum "$LATEST_VERSION"
+    '';
+  });
+}
