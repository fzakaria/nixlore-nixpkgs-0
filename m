From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixiv-multiplatform-bin: init at 1.8.4
Date: Sat, 07 Mar 2026 23:28:30 +0000
Message-ID: <497729.patch.bfceeeb3c1c8@nixpkgs.nixlore.dev>
In-Reply-To: <497729@nixpkgs.nixlore.dev>
References: <497729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497729/commits/bfceeeb3c1c82b39ed97c6a105b22e2d1465bf94
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pi/pixiv-multiplatform-bin/package.nix    | 93 +++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/pi/pixiv-multiplatform-bin/package.nix

diff --git a/pkgs/by-name/pi/pixiv-multiplatform-bin/package.nix b/pkgs/by-name/pi/pixiv-multiplatform-bin/package.nix
new file mode 100644
index 000000000000..31ca166bf89c
--- /dev/null
+++ b/pkgs/by-name/pi/pixiv-multiplatform-bin/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  makeDesktopItem,
+  copyDesktopItems,
+  autoPatchelfHook,
+  makeWrapper,
+  libGL,
+  libx11,
+  libxext,
+  libxrender,
+  libxtst,
+  libxi,
+  fontconfig,
+  alsa-lib,
+  webkitgtk_4_1,
+  gtk3,
+  libsoup_3,
+  sqlite,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pixiv-multiplatform";
+  version = "1.8.4";
+
+  src = fetchzip {
+    url = "https://github.com/magic-cucumber/Pixiv-MultiPlatform/releases/download/v${finalAttrs.version}/linux.tar.gz";
+    hash = "sha256-HrshexFChp5ZurSNXq4qFT3GdLuMz64nIrzPMKSbobU=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+    makeWrapper
+  ];
+
+  buildInputs = [
+    libGL
+    libx11
+    libxext
+    libxrender
+    libxtst
+    libxi
+    fontconfig
+    alsa-lib
+    stdenv.cc.cc
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{opt,share/icons/hicolor/256x256/apps}
+    cp -r . $out/opt/Pixiv-MultiPlatform
+    ln -s $out/opt/Pixiv-MultiPlatform/lib/Pixiv-MultiPlatform.png $out/share/icons/hicolor/256x256/apps/pixiv-multiplatform.png
+    makeWrapper $out/opt/Pixiv-MultiPlatform/bin/Pixiv-MultiPlatform $out/bin/Pixiv-MultiPlatform \
+      --suffix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          webkitgtk_4_1
+          gtk3
+          libsoup_3
+          sqlite
+        ]
+      }
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      comment = finalAttrs.meta.description;
+      name = "pixiv-multiplatform";
+      desktopName = "Pixiv-MultiPlatform";
+      exec = "Pixiv-MultiPlatform %U";
+      icon = "pixiv-multiplatform";
+      categories = [ "Network" ];
+    })
+  ];
+
+  meta = {
+    description = "Cross-platform third-party Pixiv client based on Kotlin technology stack";
+    homepage = "https://pmf.kagg886.top";
+    changelog = "https://github.com/magic-cucumber/Pixiv-MultiPlatform/releases";
+    downloadPage = "https://github.com/magic-cucumber/Pixiv-MultiPlatform/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    sourceProvenance = with lib.sourceTypes; [
+      binaryNativeCode
+      binaryBytecode
+    ];
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    mainProgram = "Pixiv-MultiPlatform";
+  };
+})
