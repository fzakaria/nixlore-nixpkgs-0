From: "edfork1011" <kynixcn@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qupath: init at 0.7.0
Date: Sun, 11 Oct 2026 02:29:40 +0000
Message-ID: <572666.patch.cddafabf67df@nixpkgs.nixlore.dev>
In-Reply-To: <572666@nixpkgs.nixlore.dev>
References: <572666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572666/commits/cddafabf67df2f4e616b81fade2352f5538f3ce9
X-GitHub-Login: edfork1011
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the upstream Linux distribution and provide the runtime
libraries required by JavaFX, GTK and JavaCPP native components.

Tested application startup, project creation, OpenSlide, Bio-Formats
and Processing & classification extension loading.
---
 pkgs/by-name/qu/qupath/package.nix | 149 +++++++++++++++++++++++++++++
 1 file changed, 149 insertions(+)
 create mode 100644 pkgs/by-name/qu/qupath/package.nix

diff --git a/pkgs/by-name/qu/qupath/package.nix b/pkgs/by-name/qu/qupath/package.nix
new file mode 100644
index 000000000000..0c2163a61f33
--- /dev/null
+++ b/pkgs/by-name/qu/qupath/package.nix
@@ -0,0 +1,149 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  makeWrapper,
+  wrapGAppsHook3,
+  makeDesktopItem,
+  copyDesktopItems,
+  gfortran,
+
+  alsa-lib,
+  cairo,
+  fontconfig,
+  freetype,
+  glib,
+  gtk3,
+  libGL,
+  libx11,
+  libxcomposite,
+  libxcursor,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxi,
+  libxrandr,
+  libxrender,
+  libxtst,
+  libxxf86vm,
+  libxcb,
+  libxkbcommon,
+  pango,
+  wayland,
+  zlib,
+}:
+
+let
+  runtimeLibs = [
+    alsa-lib
+    cairo
+    fontconfig
+    freetype
+    glib
+    gtk3
+    libGL
+
+    libx11
+    libxcomposite
+    libxcursor
+    libxdamage
+    libxext
+    libxfixes
+    libxi
+    libxrandr
+    libxrender
+    libxtst
+    libxxf86vm
+
+    libxcb
+    libxkbcommon
+    pango
+    wayland
+    zlib
+
+    stdenv.cc.cc.lib
+    gfortran.cc.lib
+  ];
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qupath";
+  version = "0.7.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://github.com/qupath/qupath/releases/download/v${finalAttrs.version}/QuPath-v${finalAttrs.version}-Linux.tar.xz";
+    hash = "sha256-Fl4noHMdWLoDnp0NNKVKz4lruS6BkiNw3ylcuFQYzlM=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+    copyDesktopItems
+    wrapGAppsHook3
+  ];
+
+  buildInputs = runtimeLibs;
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "qupath";
+      desktopName = "QuPath";
+      genericName = "Digital Pathology Image Analysis";
+      comment = "Bioimage analysis and digital pathology";
+      exec = "qupath %F";
+      icon = "qupath";
+      terminal = false;
+      categories = [
+        "Graphics"
+        "Science"
+        "Education"
+      ];
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/qupath
+    cp -r ./* $out/lib/qupath/
+
+    mkdir -p $out/bin
+
+    makeWrapper \
+      $out/lib/qupath/bin/QuPath \
+      $out/bin/qupath \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}"
+
+    install -Dm644 \
+      $out/lib/qupath/lib/QuPath.png \
+      $out/share/icons/hicolor/128x128/apps/qupath.png
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Open source software for bioimage analysis and digital pathology";
+    homepage = "https://qupath.github.io/";
+    changelog = "https://github.com/qupath/qupath/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+
+    sourceProvenance = with lib.sourceTypes; [
+      binaryNativeCode
+      binaryBytecode
+    ];
+
+    maintainers = with lib.maintainers; [
+      edfork
+    ];
+
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "qupath";
+  };
+})
