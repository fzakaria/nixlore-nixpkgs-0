From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcloud: 2.0.4 -> 2.1.0
Date: Tue, 12 May 2026 20:25:03 +0000
Message-ID: <519537.patch.473ab1424b99@nixpkgs.nixlore.dev>
In-Reply-To: <519537@nixpkgs.nixlore.dev>
References: <519537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519537/commits/473ab1424b997cd1713b44a9f9bda175c3a08d32
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done:

- use libdbusmenu-gtk3  instead of libdbusmenu-gtk2
- add bashInteractive to buildinputs, as required by a function in the runner
- add meta.downloadPage

Upstream changelog:

- 2.1.0 (12/05/2026)
  This update expands sharing — accept or decline pending folder
invitations, and share multiple files at once.
  The app is now built on Electron 39 (Chromium 142), with improved
Wayland support and better desktop integration.
  It also brings stability and reliability improvements across the app,
including a more reliable updater and fixes for sync, file transfers,
mounted Drive, Crypto folder, and peer-to-peer connections.
---
 pkgs/by-name/pc/pcloud/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pc/pcloud/package.nix b/pkgs/by-name/pc/pcloud/package.nix
index 7b63b0d96d30..eb12eed318d7 100644
--- a/pkgs/by-name/pc/pcloud/package.nix
+++ b/pkgs/by-name/pc/pcloud/package.nix
@@ -22,6 +22,7 @@
   fetchzip,
   lib,
   stdenv,
+  bashInteractive,
 
   # Runtime dependencies;
   # A few additional ones (e.g. Node) are already shipped together with the
@@ -31,7 +32,7 @@
   fuse,
   gsettings-desktop-schemas,
   gtk3,
-  libdbusmenu-gtk2,
+  libdbusmenu-gtk3,
   libgbm,
   libxdamage,
   nss,
@@ -40,13 +41,13 @@
 
 let
   pname = "pcloud";
-  version = "2.0.4";
-  code = "XZNttt5ZD5h5yXmbVPHHIIr4nEUwduLH837X";
+  version = "2.1.0";
+  code = "XZC8VU5ZEmdCknyJULblvtv3890nA80TSUiX";
 
   # Archive link's codes: https://www.pcloud.com/release-notes/linux.html
   src = fetchzip {
     url = "https://api.pcloud.com/getpubzip?code=${code}&filename=pcloud-${version}.zip";
-    hash = "sha256-VINx6xM8/unPC9xopV2ml64wqU0FdhZdGTnxLUpCiyY=";
+    hash = "sha256-vdQn1jIc44dGxUgK2xJMbVNObdF3hh8NvZi/YKpf+is=";
   };
 
 in
@@ -72,11 +73,12 @@ stdenv.mkDerivation {
     dbus-glib
     fuse
     gtk3
-    libdbusmenu-gtk2
+    libdbusmenu-gtk3
     libgbm
     libxdamage
     nss
     udev
+    bashInteractive
   ];
 
   installPhase = ''
@@ -128,6 +130,7 @@ stdenv.mkDerivation {
     description = "Secure and simple to use cloud storage for your files; pCloud Drive, Electron Edition";
     homepage = "https://www.pcloud.com/";
     changelog = "https://www.pcloud.com/release-notes/linux.html";
+    downloadPage = "https://www.pcloud.com/release-notes/linux.html";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [ patryk27 ];
