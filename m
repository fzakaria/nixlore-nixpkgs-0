From: "ktechmidas" <daniel@ktechmidas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] chore: fmt
Date: Thu, 21 Aug 2025 07:44:35 +0000
Message-ID: <435503.patch.0118b7d50773@nixpkgs.nixlore.dev>
In-Reply-To: <435503@nixpkgs.nixlore.dev>
References: <435503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435503/commits/0118b7d50773be1c676d21b74289f59c2af28fe0
X-GitHub-Login: ktechmidas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/dashcore/default.nix          | 82 ++++++++++---------
 1 file changed, 45 insertions(+), 37 deletions(-)

diff --git a/pkgs/applications/blockchains/dashcore/default.nix b/pkgs/applications/blockchains/dashcore/default.nix
index 4faad24cc502..2379abe81075 100644
--- a/pkgs/applications/blockchains/dashcore/default.nix
+++ b/pkgs/applications/blockchains/dashcore/default.nix
@@ -1,30 +1,31 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, pkg-config
-, boost
-, libevent
-, db48
-, autoSignDarwinBinariesHook
-, sqlite
-, zeromq
-, zlib
-, miniupnpc
-, qtbase ? null
-, qttools ? null
-, wrapQtAppsHook ? null
-, protobuf
-, qrencode
-, python3
-, gmp
-, libbacktrace
-, copyDesktopItems
-, makeDesktopItem
-, util-linux
-, gitUpdater
-, withGui ? true
-, withWallet ? true
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  boost,
+  libevent,
+  db48,
+  autoSignDarwinBinariesHook,
+  sqlite,
+  zeromq,
+  zlib,
+  miniupnpc,
+  qtbase ? null,
+  qttools ? null,
+  wrapQtAppsHook ? null,
+  protobuf,
+  qrencode,
+  python3,
+  gmp,
+  libbacktrace,
+  copyDesktopItems,
+  makeDesktopItem,
+  util-linux,
+  gitUpdater,
+  withGui ? true,
+  withWallet ? true,
 }:
 
 stdenv.mkDerivation rec {
@@ -43,11 +44,11 @@ stdenv.mkDerivation rec {
     pkg-config
     python3
     util-linux
-  ] 
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
     autoSignDarwinBinariesHook
-    ]
-    ++ lib.optionals withGui [
+  ]
+  ++ lib.optionals withGui [
     wrapQtAppsHook
     copyDesktopItems
     qttools
@@ -61,10 +62,12 @@ stdenv.mkDerivation rec {
     protobuf
     gmp
     libbacktrace
-  ] ++ lib.optionals withWallet [
+  ]
+  ++ lib.optionals withWallet [
     db48
     sqlite
-  ] ++ lib.optionals withGui [
+  ]
+  ++ lib.optionals withGui [
     qtbase
     qttools
     qrencode
@@ -77,14 +80,16 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--with-boost-libdir=${boost.out}/lib"
     "--disable-bench"
-  ] ++ lib.optionals (!withWallet) [
+  ]
+  ++ lib.optionals (!withWallet) [
     "--disable-wallet"
-  ] ++ lib.optionals (!withGui) [
+  ]
+  ++ lib.optionals (!withGui) [
     "--without-gui"
   ];
 
   enableParallelBuilding = true;
-  
+
   # Qt tests require a display and fail in sandboxed builds
   doCheck = !withGui;
 
@@ -101,7 +106,10 @@ stdenv.mkDerivation rec {
       desktopName = "Dash Core";
       genericName = "Dash Core QT";
       comment = "Dash Core QT - Digital Cash";
-      categories = [ "Finance" "Network" ];
+      categories = [
+        "Finance"
+        "Network"
+      ];
       mimeTypes = [ "x-scheme-handler/dash" ];
     })
   ];
