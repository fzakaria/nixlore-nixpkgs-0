From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libsForQt5.libdbusmenu: drop
Date: Wed, 17 Sep 2025 13:39:15 +0000
Message-ID: <443745.patch.f6c87dff6581@nixpkgs.nixlore.dev>
In-Reply-To: <443745@nixpkgs.nixlore.dev>
References: <443745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443745/commits/f6c87dff6581ce22aa72c5baec16db94564d6b53
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unused and would be broken by CMake 4.
---
 .../libraries/libdbusmenu-qt/qt-5.5.nix       | 33 -------------------
 pkgs/top-level/qt5-packages.nix               |  2 --
 2 files changed, 35 deletions(-)
 delete mode 100644 pkgs/development/libraries/libdbusmenu-qt/qt-5.5.nix

diff --git a/pkgs/development/libraries/libdbusmenu-qt/qt-5.5.nix b/pkgs/development/libraries/libdbusmenu-qt/qt-5.5.nix
deleted file mode 100644
index ba301b795043..000000000000
--- a/pkgs/development/libraries/libdbusmenu-qt/qt-5.5.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  cmake,
-  qtbase,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libdbusmenu-qt";
-  version = "0.9.3+16";
-
-  src = fetchgit {
-    url = "https://git.launchpad.net/ubuntu/+source/libdbusmenu-qt";
-    rev = "import/${version}.04.20160218-1";
-    sha256 = "039yvklhbmfbcynrbqq9n5ywmj8bjfslnkzcnwpzyhnxdzb6yxlx";
-  };
-
-  buildInputs = [ qtbase ];
-  nativeBuildInputs = [ cmake ];
-
-  cmakeFlags = [ "-DWITH_DOC=OFF" ];
-
-  dontWrapQtApps = true;
-
-  meta = with lib; {
-    homepage = "https://launchpad.net/libdbusmenu-qt";
-    description = "Provides a Qt implementation of the DBusMenu spec";
-    maintainers = [ maintainers.ttuegel ];
-    inherit (qtbase.meta) platforms;
-    license = licenses.lgpl2;
-  };
-}
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index d65f6c3da347..5157e99e82ba 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -108,8 +108,6 @@ makeScopeWithSplicing' {
 
         libcommuni = callPackage ../development/libraries/libcommuni { };
 
-        libdbusmenu = callPackage ../development/libraries/libdbusmenu-qt/qt-5.5.nix { };
-
         libiodata = callPackage ../development/libraries/libiodata { };
 
         liblastfm = callPackage ../development/libraries/liblastfm { };
