From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/32] petrifoo: modernize, move to by-name/
Date: Tue, 21 Oct 2025 00:10:42 +0000
Message-ID: <454032.patch.36967779e93f@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032/commits/36967779e93f9c657dc288aabedf7f78f2764c68
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/petrifoo/default.nix | 73 --------------------
 pkgs/by-name/pe/petrifoo/package.nix         | 73 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  4 --
 3 files changed, 73 insertions(+), 77 deletions(-)
 delete mode 100644 pkgs/applications/audio/petrifoo/default.nix
 create mode 100644 pkgs/by-name/pe/petrifoo/package.nix

diff --git a/pkgs/applications/audio/petrifoo/default.nix b/pkgs/applications/audio/petrifoo/default.nix
deleted file mode 100644
index 71eb8a766482..000000000000
--- a/pkgs/applications/audio/petrifoo/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  alsa-lib,
-  cmake,
-  gtk2,
-  libjack2,
-  libgnomecanvas,
-  libpthreadstubs,
-  libsamplerate,
-  libsndfile,
-  libtool,
-  libxml2,
-  pkg-config,
-  openssl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "petri-foo";
-  version = "0.1.87";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/petri-foo/${pname}-${version}.tar.bz2";
-    sha256 = "0b25iicgn8c42487fdw32ycfrll1pm2zjgy5djvgw6mfcaa4gizh";
-  };
-
-  patches = [
-    # Pull patch pending upstream inclusion for -fno-common toollchain support:
-    #  https://github.com/petri-foo/Petri-Foo/pull/43
-    (fetchpatch {
-      name = "fno-common.patch";
-      url = "https://github.com/petri-foo/Petri-Foo/commit/6a3256c9b619b1fed18ad15063f110e8d91aa6fe.patch";
-      sha256 = "05yc4g22iwnd054jmvihrl461yr0cxnghslfrbhan6bac6fcvlal";
-    })
-  ];
-
-  # See https://github.com/NixOS/nixpkgs/issues/445447
-  postPatch = ''
-    substituteInPlace CMakeLists.txt --replace-fail \
-      "cmake_minimum_required(VERSION 2.6)" \
-      "cmake_minimum_required(VERSION 3.10)"
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    alsa-lib
-    gtk2
-    libjack2
-    libgnomecanvas
-    libpthreadstubs
-    libsamplerate
-    libsndfile
-    libtool
-    libxml2
-    openssl
-  ];
-
-  meta = with lib; {
-    description = "MIDI controllable audio sampler";
-    longDescription = "a fork of Specimen";
-    homepage = "https://petri-foo.sourceforge.net";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = [ ];
-    mainProgram = "petri-foo";
-  };
-}
diff --git a/pkgs/by-name/pe/petrifoo/package.nix b/pkgs/by-name/pe/petrifoo/package.nix
new file mode 100644
index 000000000000..864c1668c47a
--- /dev/null
+++ b/pkgs/by-name/pe/petrifoo/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  alsa-lib,
+  cmake,
+  gtk2,
+  libjack2,
+  gnome2,
+  libpthreadstubs,
+  libsamplerate,
+  libsndfile,
+  libtool,
+  libxml2,
+  pkg-config,
+  openssl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "petri-foo";
+  version = "0.1.87";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/petri-foo/petri-foo-${finalAttrs.version}.tar.bz2";
+    sha256 = "0b25iicgn8c42487fdw32ycfrll1pm2zjgy5djvgw6mfcaa4gizh";
+  };
+
+  patches = [
+    # Pull patch pending upstream inclusion for -fno-common toollchain support:
+    #  https://github.com/petri-foo/Petri-Foo/pull/43
+    (fetchpatch {
+      name = "fno-common.patch";
+      url = "https://github.com/petri-foo/Petri-Foo/commit/6a3256c9b619b1fed18ad15063f110e8d91aa6fe.patch";
+      sha256 = "05yc4g22iwnd054jmvihrl461yr0cxnghslfrbhan6bac6fcvlal";
+    })
+  ];
+
+  # See https://github.com/NixOS/nixpkgs/issues/445447
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      "cmake_minimum_required(VERSION 2.6)" \
+      "cmake_minimum_required(VERSION 3.10)"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    alsa-lib
+    gtk2
+    libjack2
+    gnome2.libgnomecanvas
+    libpthreadstubs
+    libsamplerate
+    libsndfile
+    libtool
+    libxml2
+    openssl
+  ];
+
+  meta = {
+    description = "MIDI controllable audio sampler";
+    longDescription = "a fork of Specimen";
+    homepage = "https://petri-foo.sourceforge.net";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+    mainProgram = "petri-foo";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 68af85ebbdb7..f219668bf496 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12084,10 +12084,6 @@ with pkgs;
     sed = gnused;
   };
 
-  petrifoo = callPackage ../applications/audio/petrifoo {
-    inherit (gnome2) libgnomecanvas;
-  };
-
   pdfpc = callPackage ../applications/misc/pdfpc {
     inherit (gst_all_1)
       gstreamer
