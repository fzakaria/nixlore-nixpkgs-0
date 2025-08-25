From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manaplus: drop
Date: Mon, 25 Aug 2025 02:07:37 +0000
Message-ID: <436639.patch.df6258685fae@nixpkgs.nixlore.dev>
In-Reply-To: <436639@nixpkgs.nixlore.dev>
References: <436639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436639/commits/df6258685fae9b7e609731dab7a27d924d4921c9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The software build has failed. It has no maintainer, the upstream project has not been updated for a year, and it is difficult to maintain. It should be removed.
---
 ...ibxml2-const-ptr-and-missing-include.patch | 25 ------
 .../manaplus/0002-missing-ctime-include.patch | 30 -------
 pkgs/by-name/ma/manaplus/package.nix          | 81 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 4 files changed, 1 insertion(+), 136 deletions(-)
 delete mode 100644 pkgs/by-name/ma/manaplus/0001-libxml2-const-ptr-and-missing-include.patch
 delete mode 100644 pkgs/by-name/ma/manaplus/0002-missing-ctime-include.patch
 delete mode 100644 pkgs/by-name/ma/manaplus/package.nix

diff --git a/pkgs/by-name/ma/manaplus/0001-libxml2-const-ptr-and-missing-include.patch b/pkgs/by-name/ma/manaplus/0001-libxml2-const-ptr-and-missing-include.patch
deleted file mode 100644
index 2d31c730dddc..000000000000
--- a/pkgs/by-name/ma/manaplus/0001-libxml2-const-ptr-and-missing-include.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-diff --git a/src/utils/dumplibs.cpp b/src/utils/dumplibs.cpp
-index 4215d6183..2d410f150 100644
---- a/src/utils/dumplibs.cpp
-+++ b/src/utils/dumplibs.cpp
-@@ -140,7 +140,7 @@ void dumpLibs()
-     LIBXML_TEST_VERSION
- #endif  // LIBXML_TEST_VERSION
- #ifdef ENABLE_LIBXML
--    const char **xmlVersion = __xmlParserVersion();
-+    const char * const *xmlVersion = __xmlParserVersion();
-     if (xmlVersion != nullptr)
-         logger->log(" libxml2: %s", *xmlVersion);
- #endif  // ENABLE_LIBXML
-diff --git a/src/utils/xml/libxml.inc b/src/utils/xml/libxml.inc
-index c60abd095..cf4c845a9 100644
---- a/src/utils/xml/libxml.inc
-+++ b/src/utils/xml/libxml.inc
-@@ -24,6 +24,7 @@
- 
- #ifdef ENABLE_LIBXML
- 
-+#include <libxml/parser.h>
- #include <libxml/xmlwriter.h>
- 
- __XML_XMLWRITER_H__
diff --git a/pkgs/by-name/ma/manaplus/0002-missing-ctime-include.patch b/pkgs/by-name/ma/manaplus/0002-missing-ctime-include.patch
deleted file mode 100644
index 1b3b0d385758..000000000000
--- a/pkgs/by-name/ma/manaplus/0002-missing-ctime-include.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-diff --git a/src/progs/dyecmd/client.cpp b/src/progs/dyecmd/client.cpp
-index 6321da0d2..bb655519b 100644
---- a/src/progs/dyecmd/client.cpp
-+++ b/src/progs/dyecmd/client.cpp
-@@ -86,9 +86,7 @@ PRAGMA48(GCC diagnostic pop)
- #include <sys/time.h>
- #include "fs/specialfolder.h"
- #undef ERROR
--#endif  // WIN32
--
--#ifdef __clang__
-+#else
- #include <ctime>
- #endif  // __clang__
- 
-diff --git a/src/resources/wallpaper.cpp b/src/resources/wallpaper.cpp
-index 2df412b7d..1658e3d4a 100644
---- a/src/resources/wallpaper.cpp
-+++ b/src/resources/wallpaper.cpp
-@@ -37,9 +37,7 @@
- 
- #ifdef WIN32
- #include <sys/time.h>
--#endif  // WIN32
--
--#ifdef __clang__
-+#else
- #include <ctime>
- #endif  // __clang__
- 
diff --git a/pkgs/by-name/ma/manaplus/package.nix b/pkgs/by-name/ma/manaplus/package.nix
deleted file mode 100644
index cb30d88c53cd..000000000000
--- a/pkgs/by-name/ma/manaplus/package.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  SDL2,
-  SDL2_image,
-  SDL2_ttf,
-  SDL2_mixer,
-  SDL2_net,
-  SDL2_gfx,
-  zlib,
-  physfs,
-  curl,
-  libxml2,
-  libpng,
-  libX11,
-  pkg-config,
-  libGL,
-  autoreconfHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "manaplus";
-  version = "2.1.3.17-unstable-2024-08-15";
-
-  src = fetchFromGitLab {
-    owner = "manaplus";
-    repo = "manaplus";
-    rev = "40ebe02e81b34f5b02ea682d2d470a20e7e63cfc";
-    sha256 = "sha256-OVmCqK8undrBKgY5bB2spezmYwWXnmrPlSpV5euortc=";
-  };
-
-  # The unstable version has this commit that fixes missing <cstdint> include:
-  # https://gitlab.com/manaplus/manaplus/-/commit/63912a8a6bfaecdb6b40d2a89191a2fb5af32906
-  patches = [
-    # https://gitlab.com/manaplus/manaplus/-/issues/33
-    ./0001-libxml2-const-ptr-and-missing-include.patch
-    # https://gitlab.com/manaplus/manaplus/-/issues/32
-    ./0002-missing-ctime-include.patch
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    SDL2
-    SDL2_gfx
-    SDL2_image
-    SDL2_mixer
-    SDL2_net
-    SDL2_ttf
-    curl
-    libGL
-    libpng
-    libX11
-    libxml2
-    physfs
-    zlib
-  ];
-
-  strictDeps = true;
-
-  configureFlags = [
-    (lib.withFeature true "sdl2")
-    (lib.withFeature false "dyecmd")
-    (lib.withFeature false "internalsdlgfx")
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = {
-    maintainers = [ ];
-    description = "Free OpenSource 2D MMORPG client";
-    homepage = "https://manaplus.org/";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.all;
-    badPlatforms = [ lib.systems.inspect.patterns.isDarwin ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6a6ac68b11a7..6666e0e0e903 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1475,6 +1475,7 @@ mapAliases {
   mariadb-client = hiPrio mariadb.client; # added 2019.07.28
   maligned = throw "maligned was deprecated upstream in favor of x/tools/go/analysis/passes/fieldalignment"; # Added 20204-08-24
   manicode = throw "manicode has been renamed to codebuff"; # Added 2024-12-10
+  manaplus = throw "manaplus has been removed, as it was broken"; # Added 2025-08-25
   manta = throw "manta does not support python3, and development has been abandoned upstream"; # Added 2025-03-17
   manticore = throw "manticore is no longer maintained since 2020, and doesn't build since smlnj-110.99.7.1"; # Added 2025-05-17
 
