From: "GiggleSquid" <jack.connors@gigglesquid.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gridcoin-research: migrate to pkgs by-name
Date: Sun, 03 May 2026 20:59:23 +0000
Message-ID: <516232.patch.5ca414228195@nixpkgs.nixlore.dev>
In-Reply-To: <516232@nixpkgs.nixlore.dev>
References: <516232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516232/commits/5ca414228195772dd7244095bfdf0481a2c70a89
X-GitHub-Login: div72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f6498328fca8e048bc57116bb670d56f9fc855e5)
---
 .../blockchains/gridcoin-research/default.nix | 88 ------------------
 pkgs/by-name/gr/gridcoin-research/package.nix | 91 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 92 insertions(+), 89 deletions(-)
 delete mode 100644 pkgs/applications/blockchains/gridcoin-research/default.nix
 create mode 100644 pkgs/by-name/gr/gridcoin-research/package.nix

diff --git a/pkgs/applications/blockchains/gridcoin-research/default.nix b/pkgs/applications/blockchains/gridcoin-research/default.nix
deleted file mode 100644
index 09fb71603d77..000000000000
--- a/pkgs/applications/blockchains/gridcoin-research/default.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  qt6,
-
-  # nativeBuildInputs
-  cmake,
-  pkg-config,
-
-  # buildInputs
-  boost,
-  curl,
-  libevent,
-  libzip,
-  miniupnpc,
-  openssl,
-  qrencode,
-
-  # options
-  withGui ? true,
-  withDbus ? withGui,
-  withQrencode ? withGui,
-  withUpnp ? false,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gridcoin-research";
-  version = "5.5.0.0";
-
-  src = fetchFromGitHub {
-    owner = "gridcoin-community";
-    repo = "Gridcoin-Research";
-    tag = "${finalAttrs.version}";
-    hash = "sha256-PN0yDVHlty+4CcRfMWe4LG6wHXaTOyLo7lxtrVCSLHA=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ]
-  ++ lib.optionals withGui [ qt6.wrapQtAppsHook ];
-
-  buildInputs = [
-    boost
-    curl
-    libevent
-    libzip
-    openssl
-  ]
-  ++ lib.optionals withGui [
-    qt6.qt5compat
-    qt6.qtbase
-    qt6.qtcharts
-    qt6.qttools
-  ]
-  ++ lib.optionals withQrencode [
-    qrencode
-  ]
-  ++ lib.optionals withUpnp [
-    miniupnpc
-  ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "ENABLE_PIE" true)
-    (lib.cmakeBool "ENABLE_GUI" withGui)
-    (lib.cmakeBool "USE_QT6" withGui)
-    (lib.cmakeBool "USE_DBUS" withDbus)
-    (lib.cmakeBool "ENABLE_QRENCODE" withQrencode)
-    (lib.cmakeBool "ENABLE_UPNP" withUpnp)
-    (lib.cmakeBool "DEFAULT_UPNP" withUpnp)
-  ];
-
-  meta = {
-    description = "POS-based cryptocurrency that rewards users for participating on the BOINC network";
-    longDescription = ''
-      A POS-based cryptocurrency that rewards users for participating on the BOINC network,
-      using peer-to-peer technology to operate with no central authority - managing transactions,
-      issuing money and contributing to scientific research are carried out collectively by the network
-    '';
-    homepage = "https://gridcoin.us/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ gigglesquid ];
-    platforms = lib.platforms.linux;
-    changelog = "https://github.com/gridcoin-community/Gridcoin-Research/releases/tag/${finalAttrs.src.tag}";
-    mainProgram = if withGui then "gridcoinresearch" else "gridcoinresearchd";
-  };
-})
diff --git a/pkgs/by-name/gr/gridcoin-research/package.nix b/pkgs/by-name/gr/gridcoin-research/package.nix
new file mode 100644
index 000000000000..a8df0e918ff6
--- /dev/null
+++ b/pkgs/by-name/gr/gridcoin-research/package.nix
@@ -0,0 +1,91 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  qt6,
+
+  # nativeBuildInputs
+  cmake,
+  pkg-config,
+
+  # buildInputs
+  boost,
+  curl,
+  libevent,
+  libzip,
+  miniupnpc,
+  openssl,
+  qrencode,
+
+  # options
+  withGui ? true,
+  withDbus ? withGui,
+  withQrencode ? withGui,
+  withUpnp ? false,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = if withGui then "gridcoin-research" else "gridcoin-researchd";
+  version = "5.5.0.0";
+
+  src = fetchFromGitHub {
+    owner = "gridcoin-community";
+    repo = "Gridcoin-Research";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-PN0yDVHlty+4CcRfMWe4LG6wHXaTOyLo7lxtrVCSLHA=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ]
+  ++ lib.optionals withGui [ qt6.wrapQtAppsHook ];
+
+  buildInputs = [
+    boost
+    curl
+    libevent
+    libzip
+    openssl
+  ]
+  ++ lib.optionals withGui [
+    qt6.qt5compat
+    qt6.qtbase
+    qt6.qtcharts
+    qt6.qttools
+  ]
+  ++ lib.optionals withQrencode [
+    qrencode
+  ]
+  ++ lib.optionals withUpnp [
+    miniupnpc
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_PIE" true)
+    (lib.cmakeBool "ENABLE_GUI" withGui)
+    (lib.cmakeBool "USE_QT6" withGui)
+    (lib.cmakeBool "USE_DBUS" withDbus)
+    (lib.cmakeBool "ENABLE_QRENCODE" withQrencode)
+    (lib.cmakeBool "ENABLE_UPNP" withUpnp)
+    (lib.cmakeBool "DEFAULT_UPNP" withUpnp)
+  ];
+
+  meta = {
+    description = "POS-based cryptocurrency that rewards users for participating on the BOINC network";
+    longDescription = ''
+      A POS-based cryptocurrency that rewards users for participating on the BOINC network,
+      using peer-to-peer technology to operate with no central authority - managing transactions,
+      issuing money and contributing to scientific research are carried out collectively by the network
+    '';
+    homepage = "https://gridcoin.us/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gigglesquid ];
+    platforms = lib.platforms.linux;
+    changelog = "https://github.com/gridcoin-community/Gridcoin-Research/releases/tag/${finalAttrs.src.tag}";
+    mainProgram = if withGui then "gridcoinresearch" else "gridcoinresearchd";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b4ef586fbe6..da216b62af90 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12825,7 +12825,7 @@ with pkgs;
     inherit (darwin) autoSignDarwinBinariesHook;
   };
 
-  gridcoin-research = callPackage ../applications/blockchains/gridcoin-research { };
+  gridcoin-researchd = gridcoin-research.override { withGui = false; };
 
   groestlcoin = libsForQt5.callPackage ../applications/blockchains/groestlcoin {
     withGui = true;
