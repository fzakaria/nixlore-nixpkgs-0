From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] flashprint: migrate to pkgs/by-name
Date: Wed, 29 Oct 2025 03:11:59 +0000
Message-ID: <456661.patch.abf75c9161fb@nixpkgs.nixlore.dev>
In-Reply-To: <456661@nixpkgs.nixlore.dev>
References: <456661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456661/commits/abf75c9161fb8c5d843423afd7c5b37e09bc5a76
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/flashprint/default.nix | 54 -------------------
 pkgs/by-name/fl/flashprint/package.nix        | 53 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 53 insertions(+), 56 deletions(-)
 delete mode 100644 pkgs/applications/misc/flashprint/default.nix
 create mode 100644 pkgs/by-name/fl/flashprint/package.nix

diff --git a/pkgs/applications/misc/flashprint/default.nix b/pkgs/applications/misc/flashprint/default.nix
deleted file mode 100644
index d5ff2caf27ef..000000000000
--- a/pkgs/applications/misc/flashprint/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  stdenv,
-  libGLU,
-  qtbase,
-  fetchurl,
-  dpkg,
-  autoPatchelfHook,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "flashprint";
-  version = "5.8.7";
-
-  src = fetchurl {
-    url = "http://www.ishare3d.com/3dapp/public/FlashPrint-5/FlashPrint/flashprint5_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-DVY5XxAz3HPAWMNaGauUop7OWHeFuuRHuVllyJvHqFk=";
-  };
-
-  nativeBuildInputs = [
-    dpkg
-    autoPatchelfHook
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    libGLU
-  ];
-
-  qtWrapperArgs = [ "--prefix QT_QPA_PLATFORM : xcb" ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    mv etc usr/* $out
-    ln -s $out/share/FlashPrint5/FlashPrint $out/bin/flashprint
-    sed -i "/^Exec=/ c Exec=$out/bin/flashprint" $out/share/applications/FlashPrint5.desktop
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Slicer for the FlashForge 3D printers";
-    homepage = "https://www.flashforge.com/";
-    license = licenses.unfree;
-    mainProgram = "flashprint";
-    maintainers = [ maintainers.ianliu ];
-    platforms = [ "x86_64-linux" ];
-    sourceProvenance = [ sourceTypes.binaryNativeCode ];
-  };
-})
diff --git a/pkgs/by-name/fl/flashprint/package.nix b/pkgs/by-name/fl/flashprint/package.nix
new file mode 100644
index 000000000000..36b52fc81653
--- /dev/null
+++ b/pkgs/by-name/fl/flashprint/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  libGLU,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "flashprint";
+  version = "5.8.7";
+
+  src = fetchurl {
+    url = "http://www.ishare3d.com/3dapp/public/FlashPrint-5/FlashPrint/flashprint5_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-DVY5XxAz3HPAWMNaGauUop7OWHeFuuRHuVllyJvHqFk=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libsForQt5.qtbase
+    libGLU
+  ];
+
+  qtWrapperArgs = [ "--prefix QT_QPA_PLATFORM : xcb" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    mv etc usr/* $out
+    ln -s $out/share/FlashPrint5/FlashPrint $out/bin/flashprint
+    sed -i "/^Exec=/ c Exec=$out/bin/flashprint" $out/share/applications/FlashPrint5.desktop
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Slicer for the FlashForge 3D printers";
+    homepage = "https://www.flashforge.com/";
+    license = licenses.unfree;
+    mainProgram = "flashprint";
+    maintainers = [ maintainers.ianliu ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ sourceTypes.binaryNativeCode ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e8213ae1a10f..5ff2d7f44708 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14091,8 +14091,6 @@ with pkgs;
 
   faust = faust2;
 
-  flashprint = libsForQt5.callPackage ../applications/misc/flashprint { };
-
   gajim = callPackage ../applications/networking/instant-messengers/gajim {
     inherit (gst_all_1) gstreamer gst-plugins-base gst-libav;
     gst-plugins-good = gst_all_1.gst-plugins-good.override { gtkSupport = true; };
