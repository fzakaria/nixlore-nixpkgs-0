From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] teensyduino: libpng12 -> libpng, mark broken (for unrelated reasons)
Date: Fri, 23 Oct 2026 15:32:32 +0000
Message-ID: <577920.patch.85c8588b5dfd@nixpkgs.nixlore.dev>
In-Reply-To: <577920@nixpkgs.nixlore.dev>
References: <577920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577920/commits/85c8588b5dfddcf2e24b71072115531099d57a6b
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is broken, with or without `libpng12`.
Mark it as such and move on. Package maintainers can
fix it if there is any interest, I do not care about
trying to fix broken unfree stuff while removing
vulnerable outdated garbage.
---
 pkgs/by-name/ar/arduino-core-unwrapped/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arduino-core-unwrapped/package.nix b/pkgs/by-name/ar/arduino-core-unwrapped/package.nix
index ffa2e6902cdc..c8d9731c4ca6 100644
--- a/pkgs/by-name/ar/arduino-core-unwrapped/package.nix
+++ b/pkgs/by-name/ar/arduino-core-unwrapped/package.nix
@@ -31,7 +31,7 @@
   pango,
   gdk-pixbuf,
   gtk2,
-  libpng12,
+  libpng, # AUR builds with libpng 1.2, we are on 1.6. Teensyduino is broken no matter which version of libpng is used though, and libpng12 is being dropped.
   expat,
   freetype,
   cairo,
@@ -75,7 +75,7 @@ let
     gdk-pixbuf
     glib
     gtk2
-    libpng12
+    libpng
     libusb-compat-0_1
     pango
     udev
@@ -302,5 +302,6 @@ stdenv.mkDerivation rec {
       robberer
       bjornfor
     ];
+    broken = withTeensyduino; # /nix/store/[...]-stdenv-linux/setup: line 1809:   421 Segmentation fault         (core dumped) ./TeensyduinoInstall.linux64 --dir=$out/share/arduino
   };
 }
