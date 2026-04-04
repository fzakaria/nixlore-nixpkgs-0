From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tensor: migrate to by-name
Date: Sat, 04 Apr 2026 13:45:25 +0000
Message-ID: <506627.patch.53ab00d36632@nixpkgs.nixlore.dev>
In-Reply-To: <506627@nixpkgs.nixlore.dev>
References: <506627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506627/commits/53ab00d3663293bb9e3f3d333fc31f162a42c5dd
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/tensor/default.nix     | 85 -------------------
 pkgs/by-name/te/tensor/package.nix            | 82 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 82 insertions(+), 87 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/tensor/default.nix
 create mode 100644 pkgs/by-name/te/tensor/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/tensor/default.nix b/pkgs/applications/networking/instant-messengers/tensor/default.nix
deleted file mode 100644
index a9588a52b0b7..000000000000
--- a/pkgs/applications/networking/instant-messengers/tensor/default.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  qmake,
-  wrapQtAppsHook,
-  qtbase,
-  qtquickcontrols,
-  makeDesktopItem,
-}:
-
-# we now have libqmatrixclient so a future version of tensor that supports it
-# should use that
-
-stdenv.mkDerivation rec {
-  pname = "tensor";
-  version = "unstable-2017-02-21";
-
-  src = fetchFromGitHub {
-    owner = "davidar";
-    repo = "tensor";
-    rev = "f3f3056d770d7fb4a21c610cee7936ee900569f5";
-    hash = "sha256-aR6TsfUxsxoSDaIWYgRCwd7BCgekSEqY6LpDoQ5DNqY=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    qmake
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    qtquickcontrols
-  ];
-
-  desktopItem = makeDesktopItem {
-    name = "tensor";
-    exec = "@bin@";
-    icon = "tensor.png";
-    comment = meta.description;
-    desktopName = "Tensor Matrix Client";
-    genericName = meta.description;
-    categories = [
-      "Chat"
-      "Utility"
-    ];
-    mimeTypes = [ "application/x-chat" ];
-  };
-
-  installPhase =
-    if stdenv.hostPlatform.isDarwin then
-      ''
-        runHook preInstall
-
-        mkdir -p $out/Applications
-        cp -r tensor.app $out/Applications/tensor.app
-
-        runHook postInstall
-      ''
-    else
-      ''
-        runHook preInstall
-
-        install -Dm755 tensor $out/bin/tensor
-        install -Dm644 client/logo.png \
-                       $out/share/icons/hicolor/512x512/apps/tensor.png
-        install -Dm644 ${desktopItem}/share/applications/tensor.desktop \
-                       $out/share/applications/tensor.desktop
-
-        substituteInPlace $out/share/applications/tensor.desktop \
-          --subst-var-by bin $out/bin/tensor
-
-        runHook postInstall
-      '';
-
-  meta = {
-    homepage = "https://github.com/davidar/tensor";
-    description = "Cross-platform Qt5/QML-based Matrix client";
-    mainProgram = "tensor";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ peterhoeg ];
-    inherit (qtbase.meta) platforms;
-  };
-}
diff --git a/pkgs/by-name/te/tensor/package.nix b/pkgs/by-name/te/tensor/package.nix
new file mode 100644
index 000000000000..4d5fbaead3b9
--- /dev/null
+++ b/pkgs/by-name/te/tensor/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libsForQt5,
+  makeDesktopItem,
+}:
+
+# we now have libqmatrixclient so a future version of tensor that supports it
+# should use that
+
+stdenv.mkDerivation rec {
+  pname = "tensor";
+  version = "unstable-2017-02-21";
+
+  src = fetchFromGitHub {
+    owner = "davidar";
+    repo = "tensor";
+    rev = "f3f3056d770d7fb4a21c610cee7936ee900569f5";
+    hash = "sha256-aR6TsfUxsxoSDaIWYgRCwd7BCgekSEqY6LpDoQ5DNqY=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    libsForQt5.qmake
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qtquickcontrols
+  ];
+
+  desktopItem = makeDesktopItem {
+    name = "tensor";
+    exec = "@bin@";
+    icon = "tensor.png";
+    comment = meta.description;
+    desktopName = "Tensor Matrix Client";
+    genericName = meta.description;
+    categories = [
+      "Chat"
+      "Utility"
+    ];
+    mimeTypes = [ "application/x-chat" ];
+  };
+
+  installPhase =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        runHook preInstall
+
+        mkdir -p $out/Applications
+        cp -r tensor.app $out/Applications/tensor.app
+
+        runHook postInstall
+      ''
+    else
+      ''
+        runHook preInstall
+
+        install -Dm755 tensor $out/bin/tensor
+        install -Dm644 client/logo.png \
+                       $out/share/icons/hicolor/512x512/apps/tensor.png
+        install -Dm644 ${desktopItem}/share/applications/tensor.desktop \
+                       $out/share/applications/tensor.desktop
+
+        substituteInPlace $out/share/applications/tensor.desktop \
+          --subst-var-by bin $out/bin/tensor
+
+        runHook postInstall
+      '';
+
+  meta = {
+    homepage = "https://github.com/davidar/tensor";
+    description = "Cross-platform Qt5/QML-based Matrix client";
+    mainProgram = "tensor";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ peterhoeg ];
+    platforms = libsForQt5.qtbase.meta.platforms;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 10e58b8c0268..790bb45e1ea8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1621,8 +1621,6 @@ with pkgs;
     charles5
     ;
 
-  tensor = libsForQt5.callPackage ../applications/networking/instant-messengers/tensor { };
-
   libtensorflow = python3.pkgs.tensorflow-build.libtensorflow;
 
   libtorch-bin = callPackage ../development/libraries/science/math/libtorch/bin.nix { };
