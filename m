From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] klog: migrate to by-name
Date: Thu, 16 Apr 2026 14:05:13 +0000
Message-ID: <510598.patch.25279a16c673@nixpkgs.nixlore.dev>
In-Reply-To: <510598@nixpkgs.nixlore.dev>
References: <510598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510598/commits/25279a16c6738e3a51253fdc604ea536fea3c302
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/klog/default.nix | 51 ------------------------
 pkgs/by-name/kl/klog/package.nix         | 46 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 -
 3 files changed, 46 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/applications/radio/klog/default.nix
 create mode 100644 pkgs/by-name/kl/klog/package.nix

diff --git a/pkgs/applications/radio/klog/default.nix b/pkgs/applications/radio/klog/default.nix
deleted file mode 100644
index 48e70b24d7b5..000000000000
--- a/pkgs/applications/radio/klog/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  hamlib,
-  pkg-config,
-  qtbase,
-  qttools,
-  qtserialport,
-  qtcharts,
-  qmake,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "klog";
-  version = "1.3.2";
-
-  src = fetchurl {
-    url = "mirror://savannah/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "1d5x7rq0mgfrqws3q1y4z8wh2qa3gvsmd0ssf2yqgkyq3fhdrb5c";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    wrapQtAppsHook
-    qmake
-    qttools
-  ];
-  buildInputs = [
-    hamlib
-    qtbase
-    qtserialport
-    qtcharts
-  ];
-
-  qmakeFlags = [ "KLog.pro" ];
-
-  meta = {
-    description = "Multiplatform free hamradio logger";
-    mainProgram = "klog";
-    longDescription = ''
-      KLog provides QSO management, useful QSL management DX-Cluster client, DXCC management,
-      ClubLog integration, WSJT-X, DX-Marathon support and much more.
-    '';
-    homepage = "https://www.klog.xyz/";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ pulsation ];
-  };
-}
diff --git a/pkgs/by-name/kl/klog/package.nix b/pkgs/by-name/kl/klog/package.nix
new file mode 100644
index 000000000000..f6d13a2b05ad
--- /dev/null
+++ b/pkgs/by-name/kl/klog/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  hamlib,
+  pkg-config,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "klog";
+  version = "1.3.2";
+
+  src = fetchurl {
+    url = "mirror://savannah/${finalAttrs.pname}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    sha256 = "1d5x7rq0mgfrqws3q1y4z8wh2qa3gvsmd0ssf2yqgkyq3fhdrb5c";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+    libsForQt5.qmake
+    libsForQt5.qttools
+  ];
+  buildInputs = [
+    hamlib
+    libsForQt5.qtbase
+    libsForQt5.qtserialport
+    libsForQt5.qtcharts
+  ];
+
+  qmakeFlags = [ "KLog.pro" ];
+
+  meta = {
+    description = "Multiplatform free hamradio logger";
+    mainProgram = "klog";
+    longDescription = ''
+      KLog provides QSO management, useful QSL management DX-Cluster client, DXCC management,
+      ClubLog integration, WSJT-X, DX-Marathon support and much more.
+    '';
+    homepage = "https://www.klog.xyz/";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ pulsation ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a09c77b2e54..019be4c8520e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1814,8 +1814,6 @@ with pkgs;
 
   klipper-genconf = callPackage ../servers/klipper/klipper-genconf.nix { };
 
-  klog = qt5.callPackage ../applications/radio/klog { };
-
   lexicon = with python3Packages; toPythonApplication dns-lexicon;
 
   lgogdownloader-gui = callPackage ../by-name/lg/lgogdownloader/package.nix { enableGui = true; };
