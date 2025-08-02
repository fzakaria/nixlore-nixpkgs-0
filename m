From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/59] wacomtablet: drop
Date: Sat, 02 Aug 2025 07:02:44 +0000
Message-ID: <430298.patch.97b63ce4bb98@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/97b63ce4bb98722c27c2ee38d76ae6a65d6babf9
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old Qt5 version.
---
 pkgs/tools/misc/wacomtablet/default.nix | 47 -------------------------
 pkgs/top-level/all-packages.nix         |  2 --
 2 files changed, 49 deletions(-)
 delete mode 100644 pkgs/tools/misc/wacomtablet/default.nix

diff --git a/pkgs/tools/misc/wacomtablet/default.nix b/pkgs/tools/misc/wacomtablet/default.nix
deleted file mode 100644
index 6529ec029908..000000000000
--- a/pkgs/tools/misc/wacomtablet/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  mkDerivation,
-  fetchurl,
-  fetchpatch,
-  extra-cmake-modules,
-  qtx11extras,
-  plasma-workspace,
-  libwacom,
-  xf86_input_wacom,
-}:
-
-mkDerivation rec {
-  pname = "wacomtablet";
-  version = "3.2.0";
-  src = fetchurl {
-    url = "mirror://kde/stable/wacomtablet/${version}/wacomtablet-${version}.tar.xz";
-    sha256 = "197pwpl87gqlnza36bp68jvw8ww25znk08acmi8bpz7n84xfc368";
-  };
-  patches = [
-    (fetchpatch {
-      url = "https://invent.kde.org/system/wacomtablet/commit/4f73ff02b3efd5e8728b18fcf1067eca166704ee.patch";
-      sha256 = "0185gbh1vywfz8a3wnvncmzdk0dd189my4bzimkbh85rlrqq2nf8";
-    })
-  ];
-
-  nativeBuildInputs = [ extra-cmake-modules ];
-  buildInputs = [
-    qtx11extras
-    plasma-workspace
-    libwacom
-    xf86_input_wacom
-  ];
-
-  meta = {
-    description = "KDE Configuration Module for Wacom Graphics Tablets";
-    mainProgram = "kde_wacom_tabletfinder";
-    longDescription = ''
-      This module implements a GUI for the Wacom Linux Drivers and extends it
-      with profile support to handle different button / pen layouts per profile.
-    '';
-    homepage = "https://invent.kde.org/system/wacomtablet";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.Thra11 ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a983549f0c02..10e0970bcbe2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15683,8 +15683,6 @@ with pkgs;
 
   py-wacz = with python3Packages; toPythonApplication wacz;
 
-  wacomtablet = libsForQt5.callPackage ../tools/misc/wacomtablet { };
-
   wibo = pkgsi686Linux.callPackage ../applications/emulators/wibo { };
 
   winePackagesFor =
