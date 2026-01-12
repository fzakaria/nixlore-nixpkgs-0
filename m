From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/32] fox{,_1_6}: move to pkgs/by-name
Date: Mon, 12 Jan 2026 16:31:39 +0000
Message-ID: <479415.patch.3602358587f0@nixpkgs.nixlore.dev>
In-Reply-To: <479415@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415/commits/3602358587f0e2bdc3fa656fb692118c7547548d
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/fo/fox/package.nix            | 62 ++++++++++++++++++++
 pkgs/by-name/fo/fox_1_6/package.nix        | 67 ++++++++++++++++++++++
 pkgs/development/libraries/fox/default.nix | 62 --------------------
 pkgs/development/libraries/fox/fox-1.6.nix | 67 ----------------------
 pkgs/top-level/all-packages.nix            |  4 --
 5 files changed, 129 insertions(+), 133 deletions(-)
 create mode 100644 pkgs/by-name/fo/fox/package.nix
 create mode 100644 pkgs/by-name/fo/fox_1_6/package.nix
 delete mode 100644 pkgs/development/libraries/fox/default.nix
 delete mode 100644 pkgs/development/libraries/fox/fox-1.6.nix

diff --git a/pkgs/by-name/fo/fox/package.nix b/pkgs/by-name/fo/fox/package.nix
new file mode 100644
index 000000000000..fe0464cdb291
--- /dev/null
+++ b/pkgs/by-name/fo/fox/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libpng,
+  libjpeg,
+  libtiff,
+  zlib,
+  bzip2,
+  mesa_glu,
+  libXcursor,
+  libXext,
+  libXrandr,
+  libXft,
+  cups,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fox";
+  version = "1.7.81";
+
+  src = fetchurl {
+    url = "http://fox-toolkit.org/ftp/${pname}-${version}.tar.gz";
+    sha256 = "sha256-bu+IEqNkv9OAf96dPYre3CP759pjalVIbYyc3QSQW2w=";
+  };
+
+  buildInputs = [
+    libpng
+    libjpeg
+    libtiff
+    zlib
+    bzip2
+    mesa_glu
+    libXcursor
+    libXext
+    libXrandr
+    libXft
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    cups
+  ];
+
+  doCheck = true;
+
+  enableParallelBuilding = true;
+
+  hardeningDisable = [ "format" ];
+
+  meta = {
+    description = "C++ based class library for building Graphical User Interfaces";
+    longDescription = ''
+      FOX stands for Free Objects for X.
+      It is a C++ based class library for building Graphical User Interfaces.
+      Initially, it was developed for LINUX, but the scope of this project has in the course of time become somewhat more ambitious.
+      Current aims are to make FOX completely platform independent, and thus programs written against the FOX library will be only a compile away from running on a variety of platforms.
+    '';
+    homepage = "http://fox-toolkit.org";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = [ ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/by-name/fo/fox_1_6/package.nix b/pkgs/by-name/fo/fox_1_6/package.nix
new file mode 100644
index 000000000000..24b81816aeaf
--- /dev/null
+++ b/pkgs/by-name/fo/fox_1_6/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libpng,
+  libjpeg,
+  libtiff,
+  zlib,
+  bzip2,
+  libXcursor,
+  libXrandr,
+  libGLU,
+  libGL,
+  libXext,
+  libXft,
+  libXfixes,
+  mesa,
+  xinput,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fox";
+  version = "1.6.57";
+
+  src = fetchurl {
+    url = "ftp://ftp.fox-toolkit.org/pub/${pname}-${version}.tar.gz";
+    sha256 = "08w98m6wjadraw1pi13igzagly4b2nfa57kdqdnkjfhgkvg1bvv5";
+  };
+
+  buildInputs = [
+    libpng
+    libjpeg
+    libtiff
+    zlib
+    bzip2
+    libXcursor
+    libXrandr
+    libXext
+    libXft
+    libGLU
+    libGL
+    libXfixes
+    xinput
+  ];
+
+  doCheck = true;
+
+  enableParallelBuilding = true;
+
+  hardeningDisable = [ "format" ];
+
+  meta = {
+    broken = stdenv.hostPlatform.isDarwin;
+    branch = "1.6";
+    description = "C++ based class library for building Graphical User Interfaces";
+    longDescription = ''
+      FOX stands for Free Objects for X.
+      It is a C++ based class library for building Graphical User Interfaces.
+      Initially, it was developed for LINUX, but the scope of this project has in the course of time become somewhat more ambitious.
+      Current aims are to make FOX completely platform independent, and thus programs written against the FOX library will be only a compile away from running on a variety of platforms.
+    '';
+    homepage = "http://fox-toolkit.org";
+    license = lib.licenses.lgpl3;
+    maintainers = [ ];
+    inherit (mesa.meta) platforms;
+  };
+}
diff --git a/pkgs/development/libraries/fox/default.nix b/pkgs/development/libraries/fox/default.nix
deleted file mode 100644
index fe0464cdb291..000000000000
--- a/pkgs/development/libraries/fox/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libpng,
-  libjpeg,
-  libtiff,
-  zlib,
-  bzip2,
-  mesa_glu,
-  libXcursor,
-  libXext,
-  libXrandr,
-  libXft,
-  cups,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fox";
-  version = "1.7.81";
-
-  src = fetchurl {
-    url = "http://fox-toolkit.org/ftp/${pname}-${version}.tar.gz";
-    sha256 = "sha256-bu+IEqNkv9OAf96dPYre3CP759pjalVIbYyc3QSQW2w=";
-  };
-
-  buildInputs = [
-    libpng
-    libjpeg
-    libtiff
-    zlib
-    bzip2
-    mesa_glu
-    libXcursor
-    libXext
-    libXrandr
-    libXft
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    cups
-  ];
-
-  doCheck = true;
-
-  enableParallelBuilding = true;
-
-  hardeningDisable = [ "format" ];
-
-  meta = {
-    description = "C++ based class library for building Graphical User Interfaces";
-    longDescription = ''
-      FOX stands for Free Objects for X.
-      It is a C++ based class library for building Graphical User Interfaces.
-      Initially, it was developed for LINUX, but the scope of this project has in the course of time become somewhat more ambitious.
-      Current aims are to make FOX completely platform independent, and thus programs written against the FOX library will be only a compile away from running on a variety of platforms.
-    '';
-    homepage = "http://fox-toolkit.org";
-    license = lib.licenses.lgpl3Plus;
-    maintainers = [ ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/development/libraries/fox/fox-1.6.nix b/pkgs/development/libraries/fox/fox-1.6.nix
deleted file mode 100644
index 24b81816aeaf..000000000000
--- a/pkgs/development/libraries/fox/fox-1.6.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libpng,
-  libjpeg,
-  libtiff,
-  zlib,
-  bzip2,
-  libXcursor,
-  libXrandr,
-  libGLU,
-  libGL,
-  libXext,
-  libXft,
-  libXfixes,
-  mesa,
-  xinput,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fox";
-  version = "1.6.57";
-
-  src = fetchurl {
-    url = "ftp://ftp.fox-toolkit.org/pub/${pname}-${version}.tar.gz";
-    sha256 = "08w98m6wjadraw1pi13igzagly4b2nfa57kdqdnkjfhgkvg1bvv5";
-  };
-
-  buildInputs = [
-    libpng
-    libjpeg
-    libtiff
-    zlib
-    bzip2
-    libXcursor
-    libXrandr
-    libXext
-    libXft
-    libGLU
-    libGL
-    libXfixes
-    xinput
-  ];
-
-  doCheck = true;
-
-  enableParallelBuilding = true;
-
-  hardeningDisable = [ "format" ];
-
-  meta = {
-    broken = stdenv.hostPlatform.isDarwin;
-    branch = "1.6";
-    description = "C++ based class library for building Graphical User Interfaces";
-    longDescription = ''
-      FOX stands for Free Objects for X.
-      It is a C++ based class library for building Graphical User Interfaces.
-      Initially, it was developed for LINUX, but the scope of this project has in the course of time become somewhat more ambitious.
-      Current aims are to make FOX completely platform independent, and thus programs written against the FOX library will be only a compile away from running on a variety of platforms.
-    '';
-    homepage = "http://fox-toolkit.org";
-    license = lib.licenses.lgpl3;
-    maintainers = [ ];
-    inherit (mesa.meta) platforms;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index faa6247acfbd..e8758b5be9a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2553,10 +2553,6 @@ with pkgs;
     inherit (darwin) autoSignDarwinBinariesHook;
   };
 
-  fox = callPackage ../development/libraries/fox { };
-
-  fox_1_6 = callPackage ../development/libraries/fox/fox-1.6.nix { };
-
   fpm = callPackage ../tools/package-management/fpm { };
 
   ferdium = callPackage ../applications/networking/instant-messengers/ferdium {
