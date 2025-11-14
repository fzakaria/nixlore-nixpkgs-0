From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asc: migrate to by-name
Date: Fri, 14 Nov 2025 16:35:51 +0000
Message-ID: <461630.patch.ac700b363449@nixpkgs.nixlore.dev>
In-Reply-To: <461630@nixpkgs.nixlore.dev>
References: <461630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461630/commits/ac700b363449b9baa3317a6ab410ef7257d57961
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Move package from pkgs/games/asc/default.nix to pkgs/by-name/as/asc/package.nix
- Update fetchFromGitHub to use `hash` instead of `sha256`
- Drop local `with lib` block; reference `lib.licenses`, `lib.maintainers`, and `lib.platforms` explicitly
- Remove top-level all-packages.nix entry; by-name layout exposes `pkgs.asc` automatically
---
 pkgs/by-name/as/asc/package.nix | 86 +++++++++++++++++++++++++++++++++
 pkgs/games/asc/default.nix      | 86 ---------------------------------
 pkgs/top-level/all-packages.nix |  5 --
 3 files changed, 86 insertions(+), 91 deletions(-)
 create mode 100644 pkgs/by-name/as/asc/package.nix
 delete mode 100644 pkgs/games/asc/default.nix

diff --git a/pkgs/by-name/as/asc/package.nix b/pkgs/by-name/as/asc/package.nix
new file mode 100644
index 000000000000..cad2d9710a09
--- /dev/null
+++ b/pkgs/by-name/as/asc/package.nix
@@ -0,0 +1,86 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  SDL,
+  SDL_image,
+  SDL_mixer,
+  SDL_sound,
+  libsigcxx,
+  physfs,
+  boost,
+  expat,
+  freetype,
+  libjpeg,
+  wxGTK32,
+  lua,
+  perl,
+  pkg-config,
+  zlib,
+  zip,
+  bzip2,
+  libpng,
+  libtiff,
+  fluidsynth,
+  libmikmod,
+  libvorbis,
+  flac,
+  libogg,
+}:
+
+stdenv.mkDerivation {
+  pname = "asc";
+  version = "2.6.3.0";
+
+  src = fetchFromGitHub {
+    owner = "ValHaris";
+    repo = "asc-hq";
+    rev = "fa3bca082a5cea2b35812349f99b877f0113aef0";
+    hash = "sha256-atamYCN2mOqxV6auToTeWdpKuFfC+GLfLdRsfT0ouwQ=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    SDL
+    SDL_image
+    SDL_mixer
+    SDL_sound
+    physfs
+    boost
+    expat
+    freetype
+    libjpeg
+    wxGTK32
+    lua
+    perl
+    zlib
+    zip
+    bzip2
+    libpng
+    libtiff
+    fluidsynth
+    libmikmod
+    flac
+    libvorbis
+    libogg
+    libsigcxx
+  ];
+
+  meta = {
+    description = "Turn based strategy game";
+
+    longDescription = ''
+      Advanced Strategic Command is a free, turn based strategy game. It is
+      designed in the tradition of the Battle Isle series from Bluebyte and is
+      currently available for Windows and Linux.
+    '';
+
+    homepage = "https://www.asc-hq.org/";
+
+    license = lib.licenses.gpl2Plus;
+
+    maintainers = with lib.maintainers; [ raskin ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/games/asc/default.nix b/pkgs/games/asc/default.nix
deleted file mode 100644
index 008d10ab6566..000000000000
--- a/pkgs/games/asc/default.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{
-  fetchFromGitHub,
-  lib,
-  stdenv,
-  SDL,
-  SDL_image,
-  SDL_mixer,
-  SDL_sound,
-  libsigcxx,
-  physfs,
-  boost,
-  expat,
-  freetype,
-  libjpeg,
-  wxGTK32,
-  lua,
-  perl,
-  pkg-config,
-  zlib,
-  zip,
-  bzip2,
-  libpng,
-  libtiff,
-  fluidsynth,
-  libmikmod,
-  libvorbis,
-  flac,
-  libogg,
-}:
-
-stdenv.mkDerivation {
-  pname = "asc";
-  version = "2.6.3.0";
-
-  src = fetchFromGitHub {
-    owner = "ValHaris";
-    repo = "asc-hq";
-    rev = "fa3bca082a5cea2b35812349f99b877f0113aef0";
-    sha256 = "atamYCN2mOqxV6auToTeWdpKuFfC+GLfLdRsfT0ouwQ=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    SDL
-    SDL_image
-    SDL_mixer
-    SDL_sound
-    physfs
-    boost
-    expat
-    freetype
-    libjpeg
-    wxGTK32
-    lua
-    perl
-    zlib
-    zip
-    bzip2
-    libpng
-    libtiff
-    fluidsynth
-    libmikmod
-    flac
-    libvorbis
-    libogg
-    libsigcxx
-  ];
-
-  meta = with lib; {
-    description = "Turn based strategy game";
-
-    longDescription = ''
-      Advanced Strategic Command is a free, turn based strategy game. It is
-      designed in the tradition of the Battle Isle series from Bluebyte and is
-      currently available for Windows and Linux.
-    '';
-
-    homepage = "https://www.asc-hq.org/";
-
-    license = licenses.gpl2Plus;
-
-    maintainers = with maintainers; [ raskin ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d79a0a739829..ca9efa8923a0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12939,11 +12939,6 @@ with pkgs;
 
   arx-libertatis = libsForQt5.callPackage ../games/arx-libertatis { };
 
-  asc = callPackage ../games/asc {
-    lua = lua5_1;
-    physfs = physfs_2;
-  };
-
   beancount-ing-diba = callPackage ../applications/office/beancount/beancount-ing-diba.nix {
     inherit (python3Packages) beancount beangulp;
   };
