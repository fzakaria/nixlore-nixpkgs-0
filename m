From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] amoeba: move to by-name, modernize
Date: Thu, 09 Oct 2025 16:55:06 +0000
Message-ID: <450363.patch.c17f026ad77a@nixpkgs.nixlore.dev>
In-Reply-To: <450363@nixpkgs.nixlore.dev>
References: <450363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450363/commits/c17f026ad77a9b62ddb581289c1d95155172cb7d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amoeba/include-string-h.patch | 12 ++++
 pkgs/by-name/am/amoeba/package.nix            | 70 +++++++++++++++++++
 pkgs/games/amoeba/default.nix                 | 70 -------------------
 pkgs/games/amoeba/include-string-h.patch      | 12 ----
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 82 insertions(+), 84 deletions(-)
 create mode 100644 pkgs/by-name/am/amoeba/include-string-h.patch
 create mode 100644 pkgs/by-name/am/amoeba/package.nix
 delete mode 100644 pkgs/games/amoeba/default.nix
 delete mode 100644 pkgs/games/amoeba/include-string-h.patch

diff --git a/pkgs/by-name/am/amoeba/include-string-h.patch b/pkgs/by-name/am/amoeba/include-string-h.patch
new file mode 100644
index 000000000000..828cab88d989
--- /dev/null
+++ b/pkgs/by-name/am/amoeba/include-string-h.patch
@@ -0,0 +1,12 @@
+diff --git a/image/png_image.cpp b/image/png_image.cpp
+index 37875fc..1531d6f 100644
+--- a/image/png_image.cpp
++++ b/image/png_image.cpp
+@@ -4,6 +4,7 @@
+ 
+ #include <stdio.h>
+ #include <stdlib.h>
++#include <string.h>
+ 
+ #include <png.h>
+ #include "png_image.h"
diff --git a/pkgs/by-name/am/amoeba/package.nix b/pkgs/by-name/am/amoeba/package.nix
new file mode 100644
index 000000000000..3b77d67bda29
--- /dev/null
+++ b/pkgs/by-name/am/amoeba/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  amoeba-data,
+  alsa-lib,
+  expat,
+  freetype,
+  gtk3,
+  libvorbis,
+  libGLU,
+  xorg,
+  pkg-config,
+  installShellFiles,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "amoeba";
+  version = "1.1";
+  debver = "31";
+
+  srcs = [
+    (fetchurl {
+      url = "http://http.debian.net/debian/pool/contrib/a/amoeba/amoeba_${finalAttrs.version}.orig.tar.gz";
+      hash = "sha256-NT6oMuAlTcVZEnYjMCF+BD+k3/w7LfWEmj6bkQln3sM=";
+    })
+    (fetchurl {
+      url = "http://http.debian.net/debian/pool/contrib/a/amoeba/amoeba_${finalAttrs.version}-${finalAttrs.debver}.debian.tar.xz";
+      hash = "sha256-Ga/YeXbPXjkG/6qd9Z201d14Hlj/Je6DxgzeIQOqrWc=";
+    })
+  ];
+  sourceRoot = "amoeba-1.1.orig";
+
+  prePatch = ''
+    patches="${./include-string-h.patch} $(echo ../debian/patches/*.diff)"
+  '';
+  postPatch = ''
+    sed -i packer/pakfile.cpp -e 's|/usr/share/amoeba|${amoeba-data}/share/amoeba|'
+    sed -i main/linux-config/linux-config.cpp -e 's|libgdk-x11-2.0.so.0|${gtk3}/lib/&|'
+    sed -i main/linux-config/linux-config.cpp -e 's|libgtk-x11-2.0.so.0|${gtk3}/lib/&|'
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
+  buildInputs = [
+    alsa-lib
+    expat
+    freetype
+    gtk3
+    libvorbis
+    libGLU
+    xorg.libXxf86vm
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp amoeba $out/bin/
+    installManPage ../debian/amoeba.1
+  '';
+
+  meta = {
+    description = "Fast-paced, polished OpenGL demonstration by Excess";
+    homepage = "https://packages.qa.debian.org/a/amoeba.html";
+    license = lib.licenses.gpl2Only; # Engine is GPLv2, data files in amoeba-data nonfree
+    maintainers = with lib.maintainers; [ dezgeg ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/games/amoeba/default.nix b/pkgs/games/amoeba/default.nix
deleted file mode 100644
index 274e91ba33dc..000000000000
--- a/pkgs/games/amoeba/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  amoeba-data,
-  alsa-lib,
-  expat,
-  freetype,
-  gtk3,
-  libvorbis,
-  libGLU,
-  xorg,
-  pkg-config,
-  installShellFiles,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "amoeba";
-  version = "1.1";
-  debver = "31";
-
-  srcs = [
-    (fetchurl {
-      url = "http://http.debian.net/debian/pool/contrib/a/amoeba/amoeba_${version}.orig.tar.gz";
-      hash = "sha256-NT6oMuAlTcVZEnYjMCF+BD+k3/w7LfWEmj6bkQln3sM=";
-    })
-    (fetchurl {
-      url = "http://http.debian.net/debian/pool/contrib/a/amoeba/amoeba_${version}-${debver}.debian.tar.xz";
-      hash = "sha256-Ga/YeXbPXjkG/6qd9Z201d14Hlj/Je6DxgzeIQOqrWc=";
-    })
-  ];
-  sourceRoot = "amoeba-1.1.orig";
-
-  prePatch = ''
-    patches="${./include-string-h.patch} $(echo ../debian/patches/*.diff)"
-  '';
-  postPatch = ''
-    sed -i packer/pakfile.cpp -e 's|/usr/share/amoeba|${amoeba-data}/share/amoeba|'
-    sed -i main/linux-config/linux-config.cpp -e 's|libgdk-x11-2.0.so.0|${gtk3}/lib/&|'
-    sed -i main/linux-config/linux-config.cpp -e 's|libgtk-x11-2.0.so.0|${gtk3}/lib/&|'
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    installShellFiles
-  ];
-  buildInputs = [
-    alsa-lib
-    expat
-    freetype
-    gtk3
-    libvorbis
-    libGLU
-    xorg.libXxf86vm
-  ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp amoeba $out/bin/
-    installManPage ../debian/amoeba.1
-  '';
-
-  meta = with lib; {
-    description = "Fast-paced, polished OpenGL demonstration by Excess";
-    homepage = "https://packages.qa.debian.org/a/amoeba.html";
-    license = licenses.gpl2Only; # Engine is GPLv2, data files in amoeba-data nonfree
-    maintainers = [ maintainers.dezgeg ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/games/amoeba/include-string-h.patch b/pkgs/games/amoeba/include-string-h.patch
deleted file mode 100644
index 828cab88d989..000000000000
--- a/pkgs/games/amoeba/include-string-h.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/image/png_image.cpp b/image/png_image.cpp
-index 37875fc..1531d6f 100644
---- a/image/png_image.cpp
-+++ b/image/png_image.cpp
-@@ -4,6 +4,7 @@
- 
- #include <stdio.h>
- #include <stdlib.h>
-+#include <string.h>
- 
- #include <png.h>
- #include "png_image.h"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a835acbcc8ea..fcd3da4fa1f4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13297,8 +13297,6 @@ with pkgs;
 
   qgo = libsForQt5.callPackage ../games/qgo { };
 
-  amoeba = callPackage ../games/amoeba { };
-
   anki = callPackage ../games/anki {
     protobuf = protobuf_31;
   };
