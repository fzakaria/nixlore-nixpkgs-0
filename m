From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/32] gegl: move to pkgs/by-name
Date: Mon, 12 Jan 2026 16:31:45 +0000
Message-ID: <479415.patch.416684a8e213@nixpkgs.nixlore.dev>
In-Reply-To: <479415@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415/commits/416684a8e213c74038e66367cc848f099b276d1e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ge/gegl/package.nix            | 138 ++++++++++++++++++++
 pkgs/development/libraries/gegl/default.nix | 138 --------------------
 pkgs/top-level/all-packages.nix             |   4 -
 3 files changed, 138 insertions(+), 142 deletions(-)
 create mode 100644 pkgs/by-name/ge/gegl/package.nix
 delete mode 100644 pkgs/development/libraries/gegl/default.nix

diff --git a/pkgs/by-name/ge/gegl/package.nix b/pkgs/by-name/ge/gegl/package.nix
new file mode 100644
index 000000000000..9ae0814d0610
--- /dev/null
+++ b/pkgs/by-name/ge/gegl/package.nix
@@ -0,0 +1,138 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  vala,
+  gi-docgen,
+  gobject-introspection,
+  glib,
+  babl,
+  libpng,
+  llvmPackages,
+  cairo,
+  libjpeg,
+  librsvg,
+  lensfun,
+  libspiro,
+  maxflow,
+  libnsgif,
+  pango,
+  poly2tri-c,
+  poppler,
+  bzip2,
+  json-glib,
+  gettext,
+  meson,
+  ninja,
+  libraw,
+  gexiv2,
+  libwebp,
+  luajit,
+  openexr_2,
+  suitesparse,
+  withLuaJIT ? lib.meta.availableOn stdenv.hostPlatform luajit,
+  gimp,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gegl";
+  version = "0.4.64";
+
+  outputs = [
+    "out"
+    "dev"
+    "devdoc"
+  ];
+  outputBin = "dev";
+
+  src = fetchurl {
+    url = "https://download.gimp.org/pub/gegl/${lib.versions.majorMinor finalAttrs.version}/gegl-${finalAttrs.version}.tar.xz";
+    hash = "sha256-DeHJ3SLBYNXkvfw4jSkvA0R8ymJYVBuaEv7Xg9DPfGA=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+    meson
+    ninja
+    vala
+    gobject-introspection
+    gi-docgen
+  ];
+
+  buildInputs = [
+    libpng
+    cairo
+    libjpeg
+    librsvg
+    lensfun
+    libspiro
+    maxflow
+    libnsgif
+    pango
+    poly2tri-c
+    poppler
+    bzip2
+    libraw
+    libwebp
+    gexiv2
+    openexr_2
+    suitesparse
+  ]
+  ++ lib.optionals stdenv.cc.isClang [
+    llvmPackages.openmp
+  ]
+  ++ lib.optionals withLuaJIT [
+    luajit
+  ];
+
+  # for gegl-4.0.pc
+  propagatedBuildInputs = [
+    glib
+    json-glib
+    babl
+  ];
+
+  mesonFlags = [
+    "-Dmrg=disabled" # not sure what that is
+    "-Dsdl2=disabled"
+    "-Dpygobject=disabled"
+    "-Dlibav=disabled"
+    "-Dlibv4l=disabled"
+    "-Dlibv4l2=disabled"
+    # Disabled due to multiple vulnerabilities, see
+    # https://github.com/NixOS/nixpkgs/pull/73586
+    "-Djasper=disabled"
+  ]
+  ++ lib.optionals (!withLuaJIT) [
+    "-Dlua=disabled"
+  ];
+
+  postPatch = ''
+    chmod +x tests/opencl/opencl_test.sh
+    patchShebangs tests/ff-load-save/tests_ff_load_save.sh tests/opencl/opencl_test.sh tools/xml_insert.sh
+  '';
+
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
+  # tests fail to connect to the com.apple.fonts daemon in sandboxed mode
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  passthru = {
+    tests = {
+      inherit gimp;
+    };
+  };
+
+  meta = {
+    description = "Graph-based image processing framework";
+    homepage = "https://www.gegl.org";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ jtojnar ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/libraries/gegl/default.nix b/pkgs/development/libraries/gegl/default.nix
deleted file mode 100644
index 00ccd6ae9170..000000000000
--- a/pkgs/development/libraries/gegl/default.nix
+++ /dev/null
@@ -1,138 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  vala,
-  gi-docgen,
-  gobject-introspection,
-  glib,
-  babl,
-  libpng,
-  llvmPackages,
-  cairo,
-  libjpeg,
-  librsvg,
-  lensfun,
-  libspiro,
-  maxflow,
-  libnsgif,
-  pango,
-  poly2tri-c,
-  poppler,
-  bzip2,
-  json-glib,
-  gettext,
-  meson,
-  ninja,
-  libraw,
-  gexiv2,
-  libwebp,
-  luajit,
-  openexr,
-  suitesparse,
-  withLuaJIT ? lib.meta.availableOn stdenv.hostPlatform luajit,
-  gimp,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gegl";
-  version = "0.4.64";
-
-  outputs = [
-    "out"
-    "dev"
-    "devdoc"
-  ];
-  outputBin = "dev";
-
-  src = fetchurl {
-    url = "https://download.gimp.org/pub/gegl/${lib.versions.majorMinor finalAttrs.version}/gegl-${finalAttrs.version}.tar.xz";
-    hash = "sha256-DeHJ3SLBYNXkvfw4jSkvA0R8ymJYVBuaEv7Xg9DPfGA=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-    meson
-    ninja
-    vala
-    gobject-introspection
-    gi-docgen
-  ];
-
-  buildInputs = [
-    libpng
-    cairo
-    libjpeg
-    librsvg
-    lensfun
-    libspiro
-    maxflow
-    libnsgif
-    pango
-    poly2tri-c
-    poppler
-    bzip2
-    libraw
-    libwebp
-    gexiv2
-    openexr
-    suitesparse
-  ]
-  ++ lib.optionals stdenv.cc.isClang [
-    llvmPackages.openmp
-  ]
-  ++ lib.optionals withLuaJIT [
-    luajit
-  ];
-
-  # for gegl-4.0.pc
-  propagatedBuildInputs = [
-    glib
-    json-glib
-    babl
-  ];
-
-  mesonFlags = [
-    "-Dmrg=disabled" # not sure what that is
-    "-Dsdl2=disabled"
-    "-Dpygobject=disabled"
-    "-Dlibav=disabled"
-    "-Dlibv4l=disabled"
-    "-Dlibv4l2=disabled"
-    # Disabled due to multiple vulnerabilities, see
-    # https://github.com/NixOS/nixpkgs/pull/73586
-    "-Djasper=disabled"
-  ]
-  ++ lib.optionals (!withLuaJIT) [
-    "-Dlua=disabled"
-  ];
-
-  postPatch = ''
-    chmod +x tests/opencl/opencl_test.sh
-    patchShebangs tests/ff-load-save/tests_ff_load_save.sh tests/opencl/opencl_test.sh tools/xml_insert.sh
-  '';
-
-  postFixup = ''
-    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
-    moveToOutput "share/doc" "$devdoc"
-  '';
-
-  # tests fail to connect to the com.apple.fonts daemon in sandboxed mode
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  passthru = {
-    tests = {
-      inherit gimp;
-    };
-  };
-
-  meta = {
-    description = "Graph-based image processing framework";
-    homepage = "https://www.gegl.org";
-    license = lib.licenses.lgpl3Plus;
-    maintainers = with lib.maintainers; [ jtojnar ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0d65151eddc0..a066bed39ca2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6791,10 +6791,6 @@ with pkgs;
   gecode_6 = qt5.callPackage ../development/libraries/gecode { };
   gecode = gecode_6;
 
-  gegl = callPackage ../development/libraries/gegl {
-    openexr = openexr_2;
-  };
-
   geoclue2-with-demo-agent = geoclue2.override { withDemoAgent = true; };
 
   geoipWithDatabase = makeOverridable (callPackage ../development/libraries/geoip) {
