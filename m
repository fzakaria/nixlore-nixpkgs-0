From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/32] agg: move to pkgs/by-name
Date: Mon, 12 Jan 2026 16:31:19 +0000
Message-ID: <479415.patch.b18afc4c026e@nixpkgs.nixlore.dev>
In-Reply-To: <479415@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415/commits/b18afc4c026e71a47daeb9a8fd0064556be3ed53
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ag/agg/package.nix            | 82 ++++++++++++++++++++++
 pkgs/development/libraries/agg/default.nix | 80 ---------------------
 pkgs/top-level/all-packages.nix            |  4 --
 3 files changed, 82 insertions(+), 84 deletions(-)
 create mode 100644 pkgs/by-name/ag/agg/package.nix
 delete mode 100644 pkgs/development/libraries/agg/default.nix

diff --git a/pkgs/by-name/ag/agg/package.nix b/pkgs/by-name/ag/agg/package.nix
new file mode 100644
index 000000000000..b55eb554d94e
--- /dev/null
+++ b/pkgs/by-name/ag/agg/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  gccStdenv,
+  fetchurl,
+  autoconf,
+  automake,
+  libtool,
+  pkg-config,
+  freetype,
+  SDL,
+  libX11,
+}:
+let
+  stdenv = gccStdenv;
+in
+stdenv.mkDerivation rec {
+  pname = "agg";
+  version = "2.5";
+  src = fetchurl {
+    url = "https://www.antigrain.com/agg-${version}.tar.gz";
+    sha256 = "07wii4i824vy9qsvjsgqxppgqmfdxq0xa87i5yk53fijriadq7mb";
+  };
+  nativeBuildInputs = [
+    pkg-config
+    autoconf
+    automake
+    libtool
+  ];
+  buildInputs = [
+    freetype
+    SDL
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libX11
+  ];
+
+  postPatch = ''
+    substituteInPlace include/agg_renderer_outline_aa.h \
+      --replace 'line_profile_aa& profile() {' 'const line_profile_aa& profile() {'
+  '';
+
+  # fix build with new automake, from Gentoo ebuild
+  preConfigure = ''
+    sed -i '/^AM_C_PROTOTYPES/d' configure.in
+    sh autogen.sh
+  '';
+
+  configureFlags = [
+    (lib.enableFeature stdenv.hostPlatform.isLinux "platform")
+    (lib.enableFeature (!stdenv.hostPlatform.isDarwin) "sdltest")
+    "--enable-examples=no"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "--x-includes=${lib.getDev libX11}/include"
+    "--x-libraries=${lib.getLib libX11}/lib"
+  ];
+
+  NIX_CFLAGS_COMPILE = [ "-fpermissive" ];
+
+  # libtool --tag=CXX --mode=link g++ -g -O2 libexamples.la ../src/platform/X11/libaggplatformX11.la ../src/libagg.la -o alpha_mask2 alpha_mask2.o
+  # libtool: error: cannot find the library 'libexamples.la'
+  enableParallelBuilding = false;
+
+  meta = {
+    description = "High quality rendering engine for C++";
+
+    longDescription = ''
+      Anti-Grain Geometry (AGG) is an Open Source, free of charge
+      graphic library, written in industrially standard C++.  The
+      terms and conditions of use AGG are described on The License
+      page.  AGG doesn't depend on any graphic API or technology.
+      Basically, you can think of AGG as of a rendering engine that
+      produces pixel images in memory from some vectorial data.  But
+      of course, AGG can do much more than that.
+    '';
+
+    license = lib.licenses.gpl2Plus;
+    homepage = "http://www.antigrain.com/";
+    platforms = lib.platforms.unix;
+    hydraPlatforms = lib.platforms.linux; # build hangs on both Darwin platforms, needs investigation
+  };
+}
diff --git a/pkgs/development/libraries/agg/default.nix b/pkgs/development/libraries/agg/default.nix
deleted file mode 100644
index 6ba398223771..000000000000
--- a/pkgs/development/libraries/agg/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoconf,
-  automake,
-  libtool,
-  pkg-config,
-  freetype,
-  SDL,
-  libX11,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "agg";
-  version = "2.5";
-  src = fetchurl {
-    url = "https://www.antigrain.com/agg-${version}.tar.gz";
-    sha256 = "07wii4i824vy9qsvjsgqxppgqmfdxq0xa87i5yk53fijriadq7mb";
-  };
-  nativeBuildInputs = [
-    pkg-config
-    autoconf
-    automake
-    libtool
-  ];
-  buildInputs = [
-    freetype
-    SDL
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libX11
-  ];
-
-  postPatch = ''
-    substituteInPlace include/agg_renderer_outline_aa.h \
-      --replace 'line_profile_aa& profile() {' 'const line_profile_aa& profile() {'
-  '';
-
-  # fix build with new automake, from Gentoo ebuild
-  preConfigure = ''
-    sed -i '/^AM_C_PROTOTYPES/d' configure.in
-    sh autogen.sh
-  '';
-
-  configureFlags = [
-    (lib.enableFeature stdenv.hostPlatform.isLinux "platform")
-    (lib.enableFeature (!stdenv.hostPlatform.isDarwin) "sdltest")
-    "--enable-examples=no"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    "--x-includes=${lib.getDev libX11}/include"
-    "--x-libraries=${lib.getLib libX11}/lib"
-  ];
-
-  NIX_CFLAGS_COMPILE = [ "-fpermissive" ];
-
-  # libtool --tag=CXX --mode=link g++ -g -O2 libexamples.la ../src/platform/X11/libaggplatformX11.la ../src/libagg.la -o alpha_mask2 alpha_mask2.o
-  # libtool: error: cannot find the library 'libexamples.la'
-  enableParallelBuilding = false;
-
-  meta = {
-    description = "High quality rendering engine for C++";
-
-    longDescription = ''
-      Anti-Grain Geometry (AGG) is an Open Source, free of charge
-      graphic library, written in industrially standard C++.  The
-      terms and conditions of use AGG are described on The License
-      page.  AGG doesn't depend on any graphic API or technology.
-      Basically, you can think of AGG as of a rendering engine that
-      produces pixel images in memory from some vectorial data.  But
-      of course, AGG can do much more than that.
-    '';
-
-    license = lib.licenses.gpl2Plus;
-    homepage = "http://www.antigrain.com/";
-    platforms = lib.platforms.unix;
-    hydraPlatforms = lib.platforms.linux; # build hangs on both Darwin platforms, needs investigation
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f94bfe8a0a49..f0fb85e97afb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6582,10 +6582,6 @@ with pkgs;
 
   acl = callPackage ../development/libraries/acl { };
 
-  agg = callPackage ../development/libraries/agg {
-    stdenv = gccStdenv;
-  };
-
   allegro = allegro4;
   allegro4 = callPackage ../development/libraries/allegro { };
   allegro5 = callPackage ../development/libraries/allegro/5.nix { };
