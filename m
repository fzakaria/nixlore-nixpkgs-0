From: "GiggleSquid" <jack.connors@gigglesquid.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gridcoin-research: 5.4.9.0 -> 5.5.0.0
Date: Sun, 03 May 2026 20:59:22 +0000
Message-ID: <516232.patch.2b78a311732e@nixpkgs.nixlore.dev>
In-Reply-To: <516232@nixpkgs.nixlore.dev>
References: <516232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516232/commits/2b78a311732e9be01519e8dc2c1e8d9903217548
X-GitHub-Login: div72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6d61004e4dced6d1a1a636841f742a5711f6512f)
---
 .../blockchains/gridcoin-research/default.nix | 79 +++++++++++--------
 pkgs/top-level/all-packages.nix               |  4 +-
 2 files changed, 48 insertions(+), 35 deletions(-)

diff --git a/pkgs/applications/blockchains/gridcoin-research/default.nix b/pkgs/applications/blockchains/gridcoin-research/default.nix
index ba5a14a53845..09fb71603d77 100644
--- a/pkgs/applications/blockchains/gridcoin-research/default.nix
+++ b/pkgs/applications/blockchains/gridcoin-research/default.nix
@@ -1,63 +1,76 @@
 {
-  fetchFromGitHub,
   stdenv,
   lib,
-  openssl,
+  fetchFromGitHub,
+  qt6,
+
+  # nativeBuildInputs
+  cmake,
+  pkg-config,
+
+  # buildInputs
   boost,
   curl,
   libevent,
   libzip,
-  qrencode,
-  qtbase,
-  qttools,
-  wrapQtAppsHook,
-  autoreconfHook,
-  pkg-config,
-  libtool,
   miniupnpc,
-  hexdump,
+  openssl,
+  qrencode,
+
+  # options
+  withGui ? true,
+  withDbus ? withGui,
+  withQrencode ? withGui,
+  withUpnp ? false,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gridcoin-research";
-  version = "5.4.9.0";
+  version = "5.5.0.0";
 
   src = fetchFromGitHub {
     owner = "gridcoin-community";
     repo = "Gridcoin-Research";
-    rev = "${version}";
-    hash = "sha256-nupZB4nNbitpf5EBCNy0e+ovjayAszup/r7qxbxA5jI=";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-PN0yDVHlty+4CcRfMWe4LG6wHXaTOyLo7lxtrVCSLHA=";
   };
 
   nativeBuildInputs = [
+    cmake
     pkg-config
-    wrapQtAppsHook
-    autoreconfHook
-    libtool
-    hexdump
-  ];
+  ]
+  ++ lib.optionals withGui [ qt6.wrapQtAppsHook ];
 
   buildInputs = [
-    qttools
-    qtbase
-    qrencode
+    boost
+    curl
     libevent
     libzip
     openssl
-    boost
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
     miniupnpc
-    curl
   ];
 
-  configureFlags = [
-    "--with-gui=qt5"
-    "--with-qt-bindir=${qtbase.dev}/bin:${qttools.dev}/bin"
-    "--with-qrencode"
-    "--with-boost-libdir=${boost.out}/lib"
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_PIE" true)
+    (lib.cmakeBool "ENABLE_GUI" withGui)
+    (lib.cmakeBool "USE_QT6" withGui)
+    (lib.cmakeBool "USE_DBUS" withDbus)
+    (lib.cmakeBool "ENABLE_QRENCODE" withQrencode)
+    (lib.cmakeBool "ENABLE_UPNP" withUpnp)
+    (lib.cmakeBool "DEFAULT_UPNP" withUpnp)
   ];
 
-  enableParallelBuilding = true;
-
   meta = {
     description = "POS-based cryptocurrency that rewards users for participating on the BOINC network";
     longDescription = ''
@@ -69,5 +82,7 @@ stdenv.mkDerivation rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ gigglesquid ];
     platforms = lib.platforms.linux;
+    changelog = "https://github.com/gridcoin-community/Gridcoin-Research/releases/tag/${finalAttrs.src.tag}";
+    mainProgram = if withGui then "gridcoinresearch" else "gridcoinresearchd";
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b7672760d4a..4b4ef586fbe6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12825,9 +12825,7 @@ with pkgs;
     inherit (darwin) autoSignDarwinBinariesHook;
   };
 
-  gridcoin-research = libsForQt5.callPackage ../applications/blockchains/gridcoin-research {
-    boost = boost179;
-  };
+  gridcoin-research = callPackage ../applications/blockchains/gridcoin-research { };
 
   groestlcoin = libsForQt5.callPackage ../applications/blockchains/groestlcoin {
     withGui = true;
