From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] qpaeq: refactor and move to pkgs/by-name
Date: Wed, 18 Feb 2026 23:03:53 +0000
Message-ID: <491903.patch.406cfc925a19@nixpkgs.nixlore.dev>
In-Reply-To: <491903@nixpkgs.nixlore.dev>
References: <491903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491903/commits/406cfc925a19a1cdd775e3d76a951319b90922b4
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/qp/qpaeq/package.nix | 64 ++++++++++++++++++++++++++++++
 pkgs/servers/pulseaudio/qpaeq.nix | 66 -------------------------------
 pkgs/top-level/all-packages.nix   |  2 -
 3 files changed, 64 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/by-name/qp/qpaeq/package.nix
 delete mode 100644 pkgs/servers/pulseaudio/qpaeq.nix

diff --git a/pkgs/by-name/qp/qpaeq/package.nix b/pkgs/by-name/qp/qpaeq/package.nix
new file mode 100644
index 000000000000..1c382fc44a48
--- /dev/null
+++ b/pkgs/by-name/qp/qpaeq/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  pulseaudio,
+  makeDesktopItem,
+  qt5,
+  python3,
+}:
+
+let
+  desktopItem = makeDesktopItem {
+    name = "qpaeq";
+    exec = "@out@/bin/qpaeq";
+    icon = "audio-volume-high";
+    desktopName = "qpaeq";
+    genericName = "Audio equalizer";
+    categories = [
+      "AudioVideo"
+      "Audio"
+      "Mixer"
+    ];
+    startupNotify = false;
+  };
+in
+stdenv.mkDerivation {
+  pname = "qpaeq";
+  inherit (pulseaudio) version src;
+
+  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
+
+  buildInputs = [
+    (python3.withPackages (
+      ps: with ps; [
+        pyqt5
+        dbus-python
+      ]
+    ))
+  ];
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -D ./src/utils/qpaeq $out/bin/qpaeq
+    install -D ${desktopItem}/share/applications/qpaeq.desktop $out/share/applications/qpaeq.desktop
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    sed "s|,sip|,PyQt5.sip|g" -i $out/bin/qpaeq
+    wrapQtApp $out/bin/qpaeq
+    sed "s|@out@|$out|g" -i $out/share/applications/qpaeq.desktop
+  '';
+
+  meta = {
+    description = "Equalizer interface for pulseaudio's equalizer sinks";
+    mainProgram = "qpaeq";
+    homepage = "http://www.pulseaudio.org/";
+    license = lib.licenses.lgpl2Plus;
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/servers/pulseaudio/qpaeq.nix b/pkgs/servers/pulseaudio/qpaeq.nix
deleted file mode 100644
index 1b9b19f8c41f..000000000000
--- a/pkgs/servers/pulseaudio/qpaeq.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  stdenv,
-  wrapQtAppsHook,
-  makeDesktopItem,
-  python3,
-  lib,
-  pulseaudio,
-}:
-
-let
-  desktopItem = makeDesktopItem {
-    name = "qpaeq";
-    exec = "@out@/bin/qpaeq";
-    icon = "audio-volume-high";
-    desktopName = "qpaeq";
-    genericName = "Audio equalizer";
-    categories = [
-      "AudioVideo"
-      "Audio"
-      "Mixer"
-    ];
-    startupNotify = false;
-  };
-in
-stdenv.mkDerivation {
-  pname = "qpaeq";
-  inherit (pulseaudio) version src;
-
-  nativeBuildInputs = [ wrapQtAppsHook ];
-
-  buildInputs = [
-
-    (python3.withPackages (
-      ps: with ps; [
-        pyqt5
-        dbus-python
-      ]
-    ))
-
-  ];
-
-  dontBuild = true;
-  dontConfigure = true;
-
-  installPhase = ''
-    runHook preInstall
-    install -D ./src/utils/qpaeq $out/bin/qpaeq
-    install -D ${desktopItem}/share/applications/qpaeq.desktop $out/share/applications/qpaeq.desktop
-    runHook postInstall
-  '';
-
-  preFixup = ''
-    sed "s|,sip|,PyQt5.sip|g" -i $out/bin/qpaeq
-    wrapQtApp $out/bin/qpaeq
-    sed "s|@out@|$out|g" -i $out/share/applications/qpaeq.desktop
-  '';
-
-  meta = {
-    description = "Equalizer interface for pulseaudio's equalizer sinks";
-    mainProgram = "qpaeq";
-    homepage = "http://www.pulseaudio.org/";
-    license = lib.licenses.lgpl2Plus;
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb0179321a1c..b0f7e92ddfe0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8320,8 +8320,6 @@ with pkgs;
 
   # PulseAudio daemons
 
-  qpaeq = libsForQt5.callPackage ../servers/pulseaudio/qpaeq.nix { };
-
   pulseaudioFull = pulseaudio.override {
     x11Support = true;
     jackaudioSupport = true;
