From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kxstitch: unstable-2023-12-31 -> unstable-2025-08-16
Date: Mon, 25 Aug 2025 18:08:20 +0000
Message-ID: <436833.patch.615e8c181f22@nixpkgs.nixlore.dev>
In-Reply-To: <436833@nixpkgs.nixlore.dev>
References: <436833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436833/commits/615e8c181f22637aac01590ea234afec0e80040a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kxstitch: move to KDE6 frameworks
---
 pkgs/by-name/kx/kxstitch/package.nix | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/kx/kxstitch/package.nix b/pkgs/by-name/kx/kxstitch/package.nix
index 6b5f5f272c8b..15d5f03339d4 100644
--- a/pkgs/by-name/kx/kxstitch/package.nix
+++ b/pkgs/by-name/kx/kxstitch/package.nix
@@ -3,35 +3,40 @@
   lib,
   fetchgit,
   cmake,
-  extra-cmake-modules,
   imagemagick,
-  libsForQt5,
+  kdePackages,
+  pkg-config,
 }:
 
 stdenv.mkDerivation {
   pname = "kxstitch";
-  version = "unstable-2023-12-31";
+  version = "unstable-2025-08-16";
 
   src = fetchgit {
     url = "https://invent.kde.org/graphics/kxstitch.git";
-    rev = "4bb575dcb89e3c997e67409c8833e675962e101a";
-    hash = "sha256-pi+RpuT8YQYp1ogGtIgXpTPdYSFk19TUHTHDVyOcrMI=";
+    rev = "bfe934ffc2c2dfa1cc554bc4483a3285b027b00c";
+    hash = "sha256-B81nwInFWcQVDJU6VINII8crVPtV5zYBXADVVe+wCu4=";
   };
 
-  buildInputs = with libsForQt5; [
+  buildInputs = with kdePackages; [
     qtbase
     kconfig
     kconfigwidgets
     kcompletion
     kio
+    ktextwidgets
+    kxmlgui
   ];
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
     imagemagick
-    libsForQt5.wrapQtAppsHook
-  ];
+    pkg-config
+  ]
+  ++ (with kdePackages; [
+    extra-cmake-modules
+    wrapQtAppsHook
+  ]);
 
   postInstall = ''
     install -D $src/org.kde.kxstitch.desktop $out/share/applications/org.kde.kxstitch.desktop
