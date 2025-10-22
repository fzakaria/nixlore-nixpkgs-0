From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] asc: migrate to pkgs/by-name
Date: Wed, 22 Oct 2025 00:52:26 +0000
Message-ID: <454406.patch.8636b8e8e23d@nixpkgs.nixlore.dev>
In-Reply-To: <454406@nixpkgs.nixlore.dev>
References: <454406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454406/commits/8636b8e8e23d0bac5acc69e4679bc6179989f65a
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asc/package.nix | 86 +++++++++++++++++++++++++++++++++
 pkgs/games/asc/default.nix      | 86 ---------------------------------
 pkgs/top-level/all-packages.nix |  5 --
 3 files changed, 86 insertions(+), 91 deletions(-)
 create mode 100644 pkgs/by-name/as/asc/package.nix
 delete mode 100644 pkgs/games/asc/default.nix

diff --git a/pkgs/by-name/as/asc/package.nix b/pkgs/by-name/as/asc/package.nix
new file mode 100644
index 000000000000..71bf31793b6a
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
+  physfs_2,
+  boost,
+  expat,
+  freetype,
+  libjpeg,
+  wxGTK32,
+  lua5_1,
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
+    sha256 = "atamYCN2mOqxV6auToTeWdpKuFfC+GLfLdRsfT0ouwQ=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    SDL
+    SDL_image
+    SDL_mixer
+    SDL_sound
+    physfs_2
+    boost
+    expat
+    freetype
+    libjpeg
+    wxGTK32
+    lua5_1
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
+  meta = with lib; {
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
+    license = licenses.gpl2Plus;
+
+    maintainers = with maintainers; [ raskin ];
+    platforms = platforms.linux;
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
index 4bc9f799f250..354df0f6d281 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13208,11 +13208,6 @@ with pkgs;
     fftw = fftwSinglePrec;
   };
 
-  asc = callPackage ../games/asc {
-    lua = lua5_1;
-    physfs = physfs_2;
-  };
-
   beancount-ing-diba = callPackage ../applications/office/beancount/beancount-ing-diba.nix {
     inherit (python3Packages) beancount beangulp;
   };
