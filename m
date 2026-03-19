From: "DDoSolitary" <DDoSolitary@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libsForQt5.knotifications: fix tray icon context menu
Date: Thu, 19 Mar 2026 10:10:51 +0000
Message-ID: <501275.patch.27aa75bf804c@nixpkgs.nixlore.dev>
In-Reply-To: <501275@nixpkgs.nixlore.dev>
References: <501275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501275/commits/27aa75bf804caf7c3890fc815ca99999cfb7d57e
X-GitHub-Login: DDoSolitary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libdbusmenu-qt is required for tray icon context menu support.

KDE 6 has a standalone kstatusnotifieritem library which vendors
libdbusmenu-qt with Qt 6 patches. However, this KDE 5 version (which is
used by plasma-integration.qt5) needs libdbusmenu-qt as an external
dependency.
---
 pkgs/development/libraries/kde-frameworks/knotifications.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/kde-frameworks/knotifications.nix b/pkgs/development/libraries/kde-frameworks/knotifications.nix
index 14dd47e4af4f..61e2dd02dc94 100644
--- a/pkgs/development/libraries/kde-frameworks/knotifications.nix
+++ b/pkgs/development/libraries/kde-frameworks/knotifications.nix
@@ -11,6 +11,7 @@
   qttools,
   qtx11extras,
   qtmacextras,
+  libdbusmenu-qt5,
 }:
 
 mkDerivation {
@@ -26,6 +27,7 @@ mkDerivation {
     kwindowsystem
     phonon
     qtx11extras
+    libdbusmenu-qt5
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     qtmacextras
