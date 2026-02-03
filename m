From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.qtbase: configure the pkg-config includedir
Date: Tue, 03 Feb 2026 17:36:35 +0000
Message-ID: <486622.patch.3aa8e999f014@nixpkgs.nixlore.dev>
In-Reply-To: <486622@nixpkgs.nixlore.dev>
References: <486622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486622/commits/3aa8e999f014f6fc56a7da34f20685b740ecd6f4
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/development/libraries/qt-5/modules/qtbase.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 0720a23b8936..2b24bdd3b94a 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -283,6 +283,7 @@ stdenv.mkDerivation (
         echo "QMAKE_LFLAGS=''${LDFLAGS}" >> mkspecs/devices/${qtPlatformCross stdenv.hostPlatform}/qmake.conf
         echo "QMAKE_CFLAGS=''${CFLAGS}" >> mkspecs/devices/${qtPlatformCross stdenv.hostPlatform}/qmake.conf
         echo "QMAKE_CXXFLAGS=''${CXXFLAGS}" >> mkspecs/devices/${qtPlatformCross stdenv.hostPlatform}/qmake.conf
+        echo "QMAKE_PKGCONFIG_INCDIR=${placeholder "dev"}/include" >> mkspecs/devices/${qtPlatformCross stdenv.hostPlatform}/qmake.conf
       '';
 
       postConfigure = ''
