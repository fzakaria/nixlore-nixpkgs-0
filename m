From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flirc: migrate to by-name
Date: Sat, 04 Apr 2026 13:36:11 +0000
Message-ID: <506624.patch.46d1b75608a3@nixpkgs.nixlore.dev>
In-Reply-To: <506624@nixpkgs.nixlore.dev>
References: <506624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506624/commits/46d1b75608a3ebafdeb2fcc9b5195a2bba962bce
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/flirc/99-flirc.rules | 11 ----
 pkgs/applications/video/flirc/default.nix    | 53 --------------------
 pkgs/by-name/fl/flirc/99-flirc.rules         | 11 ++++
 pkgs/by-name/fl/flirc/package.nix            | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  4 --
 5 files changed, 62 insertions(+), 68 deletions(-)
 delete mode 100644 pkgs/applications/video/flirc/99-flirc.rules
 delete mode 100644 pkgs/applications/video/flirc/default.nix
 create mode 100644 pkgs/by-name/fl/flirc/99-flirc.rules
 create mode 100644 pkgs/by-name/fl/flirc/package.nix

diff --git a/pkgs/applications/video/flirc/99-flirc.rules b/pkgs/applications/video/flirc/99-flirc.rules
deleted file mode 100644
index eb02f8a91136..000000000000
--- a/pkgs/applications/video/flirc/99-flirc.rules
+++ /dev/null
@@ -1,11 +0,0 @@
-# Flirc Devices
-
-# Bootloader
-SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTR{idVendor}=="20a0", ATTR{idProduct}=="0000", MODE="0666"
-SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTR{idVendor}=="20a0", ATTR{idProduct}=="0002", MODE="0666"
-SUBSYSTEM=="hidraw", ATTRS{idVendor}=="20a0", ATTRS{idProduct}=="0005", MODE="0666"
-
-# Flirc Application
-SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTR{idVendor}=="20a0", ATTR{idProduct}=="0001", MODE="0666"
-SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTR{idVendor}=="20a0", ATTR{idProduct}=="0004", MODE="0666"
-SUBSYSTEM=="hidraw", ATTRS{idVendor}=="20a0", ATTRS{idProduct}=="0006", MODE="0666"
diff --git a/pkgs/applications/video/flirc/default.nix b/pkgs/applications/video/flirc/default.nix
deleted file mode 100644
index 5de7e4e46830..000000000000
--- a/pkgs/applications/video/flirc/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoPatchelfHook,
-  wrapQtAppsHook,
-  hidapi,
-  readline,
-  qtsvg,
-  qtxmlpatterns,
-}:
-
-stdenv.mkDerivation {
-  pname = "flirc";
-  version = "3.27.15";
-
-  src = fetchurl {
-    url = "https://web.archive.org/web/20240626115121/http://apt.flirc.tv/arch/x86_64/flirc.latest.x86_64.tar.gz";
-    hash = "sha256-8bUsOsp5obJJdZU9QHfJnZKNAXJwi0nrHkSeDTE1Xa4=";
-  };
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    hidapi
-    readline
-    qtsvg
-    qtxmlpatterns
-  ];
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  # udev rules don't appear in the official package
-  # https://flirc.gitbooks.io/flirc-instructions/content/linux.html
-  installPhase = ''
-    install -D -t $out/bin/ Flirc flirc_util
-    install -D ${./99-flirc.rules} $out/lib/udev/rules.d/99-flirc.rules
-  '';
-
-  meta = {
-    homepage = "https://flirc.tv/more/flirc-usb";
-    description = "Use any Remote with your Media Center";
-    maintainers = with lib.maintainers; [ aanderse ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    mainProgram = "Flirc";
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/by-name/fl/flirc/99-flirc.rules b/pkgs/by-name/fl/flirc/99-flirc.rules
new file mode 100644
index 000000000000..eb02f8a91136
--- /dev/null
+++ b/pkgs/by-name/fl/flirc/99-flirc.rules
@@ -0,0 +1,11 @@
+# Flirc Devices
+
+# Bootloader
+SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTR{idVendor}=="20a0", ATTR{idProduct}=="0000", MODE="0666"
+SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTR{idVendor}=="20a0", ATTR{idProduct}=="0002", MODE="0666"
+SUBSYSTEM=="hidraw", ATTRS{idVendor}=="20a0", ATTRS{idProduct}=="0005", MODE="0666"
+
+# Flirc Application
+SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTR{idVendor}=="20a0", ATTR{idProduct}=="0001", MODE="0666"
+SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTR{idVendor}=="20a0", ATTR{idProduct}=="0004", MODE="0666"
+SUBSYSTEM=="hidraw", ATTRS{idVendor}=="20a0", ATTRS{idProduct}=="0006", MODE="0666"
diff --git a/pkgs/by-name/fl/flirc/package.nix b/pkgs/by-name/fl/flirc/package.nix
new file mode 100644
index 000000000000..8cdba0579874
--- /dev/null
+++ b/pkgs/by-name/fl/flirc/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  hidapi,
+  readline,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation {
+  pname = "flirc";
+  version = "3.27.15";
+
+  src = fetchurl {
+    url = "https://web.archive.org/web/20240626115121/http://apt.flirc.tv/arch/x86_64/flirc.latest.x86_64.tar.gz";
+    hash = "sha256-8bUsOsp5obJJdZU9QHfJnZKNAXJwi0nrHkSeDTE1Xa4=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    hidapi
+    readline
+    libsForQt5.qtsvg
+    libsForQt5.qtxmlpatterns
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  # udev rules don't appear in the official package
+  # https://flirc.gitbooks.io/flirc-instructions/content/linux.html
+  installPhase = ''
+    install -D -t $out/bin/ Flirc flirc_util
+    install -D ${./99-flirc.rules} $out/lib/udev/rules.d/99-flirc.rules
+  '';
+
+  meta = {
+    homepage = "https://flirc.tv/more/flirc-usb";
+    description = "Use any Remote with your Media Center";
+    maintainers = with lib.maintainers; [ aanderse ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    mainProgram = "Flirc";
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 10e58b8c0268..c3aab3ce5a6d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1517,10 +1517,6 @@ with pkgs;
 
   libfx2 = with python3Packages; toPythonApplication fx2;
 
-  flirc = libsForQt5.callPackage ../applications/video/flirc {
-    readline = readline70;
-  };
-
   foxdot = with python3Packages; toPythonApplication foxdot;
 
   fluffychat-web = fluffychat.override { targetFlutterPlatform = "web"; };
