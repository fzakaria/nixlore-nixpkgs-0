From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zynaddsubfx: migrate to by-name
Date: Thu, 12 Mar 2026 00:27:47 +0000
Message-ID: <499096.patch.c947f5385899@nixpkgs.nixlore.dev>
In-Reply-To: <499096@nixpkgs.nixlore.dev>
References: <499096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499096/commits/c947f53858999173c07329dbbcc419890e2b9c27
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/zynaddsubfx/ZynLogo.svg             |   6 -
 .../audio/zynaddsubfx/default.nix             | 207 -----------------
 .../audio/zynaddsubfx/mruby-zest/default.nix  |  73 ------
 .../mruby-zest/force-cxx-as-linker.patch      |  13 --
 pkgs/by-name/zy/zynaddsubfx/ZynLogo.svg       |   6 +
 .../zy/zynaddsubfx/mruby-zest/default.nix     |  73 ++++++
 .../mruby-zest/force-cxx-as-linker.patch      |  13 ++
 pkgs/by-name/zy/zynaddsubfx/package.nix       | 211 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   5 -
 9 files changed, 303 insertions(+), 304 deletions(-)
 delete mode 100644 pkgs/applications/audio/zynaddsubfx/ZynLogo.svg
 delete mode 100644 pkgs/applications/audio/zynaddsubfx/default.nix
 delete mode 100644 pkgs/applications/audio/zynaddsubfx/mruby-zest/default.nix
 delete mode 100644 pkgs/applications/audio/zynaddsubfx/mruby-zest/force-cxx-as-linker.patch
 create mode 100644 pkgs/by-name/zy/zynaddsubfx/ZynLogo.svg
 create mode 100644 pkgs/by-name/zy/zynaddsubfx/mruby-zest/default.nix
 create mode 100644 pkgs/by-name/zy/zynaddsubfx/mruby-zest/force-cxx-as-linker.patch
 create mode 100644 pkgs/by-name/zy/zynaddsubfx/package.nix

diff --git a/pkgs/applications/audio/zynaddsubfx/ZynLogo.svg b/pkgs/applications/audio/zynaddsubfx/ZynLogo.svg
deleted file mode 100644
index 8a1bc56d0874..000000000000
--- a/pkgs/applications/audio/zynaddsubfx/ZynLogo.svg
+++ /dev/null
@@ -1,6 +0,0 @@
-<svg viewBox="64 60 33 33" xmlns="http://www.w3.org/2000/svg">
-  <polygon points="97 64 64 61 67.3 63.3 64 63 87 79 97 66 95.6 65.9" fill="#2E3239"/>
-  <polygon points="97 90 74 74 64 87 65.4 87.1 64 89 97 92 93.7 89.7" fill="#2E3239"/>
-  <polygon points="64 62 97 65 87 78" fill="#50C3C7"/>
-  <polygon points="97 91 64 88 74 75" fill="#57C1A6"/>
-</svg>
diff --git a/pkgs/applications/audio/zynaddsubfx/default.nix b/pkgs/applications/audio/zynaddsubfx/default.nix
deleted file mode 100644
index 7c5506413386..000000000000
--- a/pkgs/applications/audio/zynaddsubfx/default.nix
+++ /dev/null
@@ -1,207 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  callPackage,
-  fetchpatch,
-
-  # Required build tools
-  cmake,
-  makeWrapper,
-  pkg-config,
-
-  # Required dependencies
-  fftw,
-  liblo,
-  minixml,
-  zlib,
-
-  # Optional dependencies
-  alsaSupport ? stdenv.hostPlatform.isLinux,
-  alsa-lib,
-  dssiSupport ? false,
-  dssi,
-  ladspa-header,
-  jackSupport ? true,
-  libjack2,
-  ossSupport ? true,
-  portaudioSupport ? true,
-  portaudio,
-  sndioSupport ? stdenv.hostPlatform.isOpenBSD,
-  sndio,
-
-  # Optional GUI dependencies
-  guiModule ? "off",
-  cairo,
-  fltk,
-  libGL,
-  libjpeg,
-  libx11,
-  libxpm,
-  ntk,
-
-  # Test dependencies
-  cxxtest,
-  ruby,
-  ctestCheckHook,
-}:
-
-assert builtins.elem guiModule [
-  "fltk"
-  "ntk"
-  "zest"
-  "off"
-];
-
-let
-  guiName =
-    {
-      "fltk" = "FLTK";
-      "ntk" = "NTK";
-      "zest" = "Zyn-Fusion";
-    }
-    .${guiModule};
-
-  mruby-zest = callPackage ./mruby-zest { };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "zynaddsubfx";
-  version = "3.0.6";
-
-  src = fetchFromGitHub {
-    owner = "zynaddsubfx";
-    repo = "zynaddsubfx";
-    tag = finalAttrs.version;
-    fetchSubmodules = true;
-    hash = "sha256-0siAx141DZx39facXWmKbsi0rHBNpobApTdey07EcXg=";
-  };
-
-  outputs = [
-    "out"
-    "doc"
-  ];
-
-  patches = [
-    # Lazily expand ZYN_DATADIR to fix builtin banks across updates
-    (fetchpatch {
-      url = "https://github.com/zynaddsubfx/zynaddsubfx/commit/853aa03f4f92a180b870fa62a04685d12fca55a7.patch";
-      hash = "sha256-4BsRZ9keeqKopr6lCQJznaZ3qWuMgD1/mCrdMiskusg=";
-    })
-  ];
-
-  postPatch = ''
-    patchShebangs rtosc/test/test-port-checker.rb src/Tests/check-ports.rb
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    makeWrapper
-    pkg-config
-  ];
-
-  buildInputs = [
-    fftw
-    liblo
-    minixml
-    zlib
-  ]
-  ++ lib.optionals alsaSupport [ alsa-lib ]
-  ++ lib.optionals dssiSupport [
-    dssi
-    ladspa-header
-  ]
-  ++ lib.optionals jackSupport [ libjack2 ]
-  ++ lib.optionals portaudioSupport [ portaudio ]
-  ++ lib.optionals sndioSupport [ sndio ]
-  ++ lib.optionals (guiModule == "fltk") [
-    fltk
-    libjpeg
-    libxpm
-  ]
-  ++ lib.optionals (guiModule == "ntk") [
-    ntk
-    cairo
-    libxpm
-  ]
-  ++ lib.optionals (guiModule == "zest") [
-    libGL
-    libx11
-  ];
-
-  cmakeFlags = [
-    "-DGuiModule=${guiModule}"
-    "-DZYN_DATADIR=${placeholder "out"}/share/zynaddsubfx"
-    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
-  ]
-  # OSS library is included in glibc.
-  # Must explicitly disable if support is not wanted.
-  ++ lib.optional (!ossSupport) "-DOssEnable=OFF"
-  # Find FLTK without requiring an OpenGL library in buildInputs
-  ++ lib.optional (guiModule == "fltk") "-DFLTK_SKIP_OPENGL=ON";
-
-  env.CXXFLAGS = toString [
-    # GCC 13: error: 'uint8_t' does not name a type
-    "-include cstdint"
-  ];
-
-  doCheck = true;
-  nativeCheckInputs = [
-    cxxtest
-    ruby
-    ctestCheckHook
-  ];
-
-  disabledTests =
-    # PortChecker is non-deterministic. It's fixed in the master
-    # branch, but backporting would require an update to rtosc, so
-    # we'll just disable it until the next release.
-    [ "PortChecker" ]
-    # Tests fail on aarch64
-    ++ lib.optionals stdenv.hostPlatform.isAarch64 [
-      "MessageTest"
-      "UnisonTest"
-    ];
-
-  # Use Zyn-Fusion logo for zest build
-  # An SVG version of the logo isn't hosted anywhere we can fetch, I
-  # had to manually derive it from the code that draws it in-app:
-  # https://github.com/mruby-zest/mruby-zest-build/blob/3.0.6/src/mruby-zest/example/ZynLogo.qml#L65-L97
-  postInstall = lib.optionalString (guiModule == "zest") ''
-    rm -r "$out/share/pixmaps"
-    mkdir -p "$out/share/icons/hicolor/scalable/apps"
-    cp ${./ZynLogo.svg} "$out/share/icons/hicolor/scalable/apps/zynaddsubfx.svg"
-  '';
-
-  # When building with zest GUI, patch plugins
-  # and standalone executable to properly locate zest
-  postFixup = lib.optionalString (guiModule == "zest") ''
-    for lib in "$out/lib/lv2/ZynAddSubFX.lv2/ZynAddSubFX_ui.so" "$out/lib/vst/ZynAddSubFX.so"; do
-      patchelf --set-rpath "${mruby-zest}:$(patchelf --print-rpath "$lib")" "$lib"
-    done
-
-    wrapProgram "$out/bin/zynaddsubfx" \
-      --prefix PATH : ${mruby-zest} \
-      --prefix LD_LIBRARY_PATH : ${mruby-zest}
-  '';
-
-  meta = {
-    description = "High quality software synthesizer (${guiName} GUI)";
-    mainProgram = "zynaddsubfx";
-    homepage =
-      if guiModule == "zest" then
-        "https://zynaddsubfx.sourceforge.io/zyn-fusion.html"
-      else
-        "https://zynaddsubfx.sourceforge.io";
-
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ kira-bruneau ];
-    platforms = lib.platforms.all;
-
-    # On macOS:
-    # - Tests don't compile (ld: unknown option: --no-as-needed)
-    # - ZynAddSubFX LV2 & VST plugin fail to compile (not setup to use ObjC version of pugl)
-    # - TTL generation crashes (`pointer being freed was not allocated`) for all VST plugins using AbstractFX
-    # - Zest UI fails to start on pulg_setup: Could not open display, aborting.
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-})
diff --git a/pkgs/applications/audio/zynaddsubfx/mruby-zest/default.nix b/pkgs/applications/audio/zynaddsubfx/mruby-zest/default.nix
deleted file mode 100644
index ff9ce3f10486..000000000000
--- a/pkgs/applications/audio/zynaddsubfx/mruby-zest/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  bison,
-  pkg-config,
-  rake,
-  ruby,
-  libGL,
-  libuv,
-  libx11,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mruby-zest";
-  version = "3.0.6";
-
-  src = fetchFromGitHub {
-    owner = "mruby-zest";
-    repo = "mruby-zest-build";
-    tag = finalAttrs.version;
-    fetchSubmodules = true;
-    sha256 = "sha256-rIb6tQimwrUj+623IU5zDyKNWsNYYBElLQClOsP+5Dc=";
-  };
-
-  patches = [
-    ./force-cxx-as-linker.patch
-  ];
-
-  nativeBuildInputs = [
-    bison
-    pkg-config
-    rake
-    ruby
-  ];
-
-  buildInputs = [
-    libGL
-    libuv
-    libx11
-  ];
-
-  # Force optimization to fix:
-  # warning: #warning _FORTIFY_SOURCE requires compiling with optimization (-O)
-  env.NIX_CFLAGS_COMPILE = "-O3";
-
-  # Remove pre-built y.tab.c to generate with nixpkgs bison
-  preBuild = ''
-    rm mruby/mrbgems/mruby-compiler/core/y.tab.c
-  '';
-
-  installTargets = [ "pack" ];
-
-  postInstall = ''
-    ln -s "$out/zest" "$out/zyn-fusion"
-    cp -a package/{font,libzest.so,schema,zest} "$out"
-
-    # mruby-widget-lib/src/api.c requires MainWindow.qml as part of a
-    # sanity check, even though qml files are compiled into the binary
-    # https://github.com/mruby-zest/mruby-zest-build/blob/3.0.6/src/mruby-widget-lib/src/api.c#L107-L124
-    # https://github.com/mruby-zest/mruby-zest-build/blob/3.0.6/linux-pack.sh#L17-L18
-    mkdir -p "$out/qml"
-    touch "$out/qml/MainWindow.qml"
-  '';
-
-  meta = {
-    description = "Zest Framework used in ZynAddSubFX's UI";
-    homepage = "https://github.com/mruby-zest";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ kira-bruneau ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/applications/audio/zynaddsubfx/mruby-zest/force-cxx-as-linker.patch b/pkgs/applications/audio/zynaddsubfx/mruby-zest/force-cxx-as-linker.patch
deleted file mode 100644
index bd5cd1edd8ee..000000000000
--- a/pkgs/applications/audio/zynaddsubfx/mruby-zest/force-cxx-as-linker.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/mruby/tasks/toolchains/gcc.rake b/mruby/tasks/toolchains/gcc.rake
-index 51bda6517..9bc96d0e2 100644
---- a/mruby/tasks/toolchains/gcc.rake
-+++ b/mruby/tasks/toolchains/gcc.rake
-@@ -23,7 +23,7 @@ MRuby::Toolchain.new(:gcc) do |conf, params|
-   end
- 
-   conf.linker do |linker|
--    linker.command = ENV['LD'] || ENV['CXX'] || ENV['CC'] || default_command
-+    linker.command = ENV['CXX'] || ENV['CC'] || default_command
-     linker.flags = [ENV['LDFLAGS'] || %w()]
-     linker.libraries = %w(m)
-     linker.library_paths = []
diff --git a/pkgs/by-name/zy/zynaddsubfx/ZynLogo.svg b/pkgs/by-name/zy/zynaddsubfx/ZynLogo.svg
new file mode 100644
index 000000000000..8a1bc56d0874
--- /dev/null
+++ b/pkgs/by-name/zy/zynaddsubfx/ZynLogo.svg
@@ -0,0 +1,6 @@
+<svg viewBox="64 60 33 33" xmlns="http://www.w3.org/2000/svg">
+  <polygon points="97 64 64 61 67.3 63.3 64 63 87 79 97 66 95.6 65.9" fill="#2E3239"/>
+  <polygon points="97 90 74 74 64 87 65.4 87.1 64 89 97 92 93.7 89.7" fill="#2E3239"/>
+  <polygon points="64 62 97 65 87 78" fill="#50C3C7"/>
+  <polygon points="97 91 64 88 74 75" fill="#57C1A6"/>
+</svg>
diff --git a/pkgs/by-name/zy/zynaddsubfx/mruby-zest/default.nix b/pkgs/by-name/zy/zynaddsubfx/mruby-zest/default.nix
new file mode 100644
index 000000000000..2ac6578b2b66
--- /dev/null
+++ b/pkgs/by-name/zy/zynaddsubfx/mruby-zest/default.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  bison,
+  pkg-config,
+  rake,
+  ruby,
+  libGL,
+  libuv,
+  libx11,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mruby-zest";
+  version = "3.0.6";
+
+  src = fetchFromGitHub {
+    owner = "mruby-zest";
+    repo = "mruby-zest-build";
+    tag = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-rIb6tQimwrUj+623IU5zDyKNWsNYYBElLQClOsP+5Dc=";
+  };
+
+  patches = [
+    ./force-cxx-as-linker.patch
+  ];
+
+  nativeBuildInputs = [
+    bison
+    pkg-config
+    rake
+    ruby
+  ];
+
+  buildInputs = [
+    libGL
+    libuv
+    libx11
+  ];
+
+  # Force optimization to fix:
+  # warning: #warning _FORTIFY_SOURCE requires compiling with optimization (-O)
+  env.NIX_CFLAGS_COMPILE = "-O3";
+
+  # Remove pre-built y.tab.c to generate with nixpkgs bison
+  preBuild = ''
+    rm mruby/mrbgems/mruby-compiler/core/y.tab.c
+  '';
+
+  installTargets = [ "pack" ];
+
+  postInstall = ''
+    ln -s "$out/zest" "$out/zyn-fusion"
+    cp -a package/{font,libzest.so,schema,zest} "$out"
+
+    # mruby-widget-lib/src/api.c requires MainWindow.qml as part of a
+    # sanity check, even though qml files are compiled into the binary
+    # https://github.com/mruby-zest/mruby-zest-build/blob/3.0.6/src/mruby-widget-lib/src/api.c#L107-L124
+    # https://github.com/mruby-zest/mruby-zest-build/blob/3.0.6/linux-pack.sh#L17-L18
+    mkdir -p "$out/qml"
+    touch "$out/qml/MainWindow.qml"
+  '';
+
+  meta = {
+    description = "Zest Framework used in ZynAddSubFX's UI";
+    homepage = "https://github.com/mruby-zest";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ kira-bruneau ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/zy/zynaddsubfx/mruby-zest/force-cxx-as-linker.patch b/pkgs/by-name/zy/zynaddsubfx/mruby-zest/force-cxx-as-linker.patch
new file mode 100644
index 000000000000..bd5cd1edd8ee
--- /dev/null
+++ b/pkgs/by-name/zy/zynaddsubfx/mruby-zest/force-cxx-as-linker.patch
@@ -0,0 +1,13 @@
+diff --git a/mruby/tasks/toolchains/gcc.rake b/mruby/tasks/toolchains/gcc.rake
+index 51bda6517..9bc96d0e2 100644
+--- a/mruby/tasks/toolchains/gcc.rake
++++ b/mruby/tasks/toolchains/gcc.rake
+@@ -23,7 +23,7 @@ MRuby::Toolchain.new(:gcc) do |conf, params|
+   end
+ 
+   conf.linker do |linker|
+-    linker.command = ENV['LD'] || ENV['CXX'] || ENV['CC'] || default_command
++    linker.command = ENV['CXX'] || ENV['CC'] || default_command
+     linker.flags = [ENV['LDFLAGS'] || %w()]
+     linker.libraries = %w(m)
+     linker.library_paths = []
diff --git a/pkgs/by-name/zy/zynaddsubfx/package.nix b/pkgs/by-name/zy/zynaddsubfx/package.nix
new file mode 100644
index 000000000000..03ae96580f2e
--- /dev/null
+++ b/pkgs/by-name/zy/zynaddsubfx/package.nix
@@ -0,0 +1,211 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  callPackage,
+  fetchpatch,
+
+  # Required build tools
+  cmake,
+  makeWrapper,
+  pkg-config,
+
+  # Required dependencies
+  fftwSinglePrec,
+  liblo,
+  minixml,
+  zlib,
+
+  # Optional dependencies
+  alsaSupport ? stdenv.hostPlatform.isLinux,
+  alsa-lib,
+  dssiSupport ? false,
+  dssi,
+  ladspa-header,
+  jackSupport ? true,
+  libjack2,
+  ossSupport ? true,
+  portaudioSupport ? true,
+  portaudio,
+  sndioSupport ? stdenv.hostPlatform.isOpenBSD,
+  sndio,
+
+  # Optional GUI dependencies
+  guiModule ? "zest",
+  cairo,
+  fltk,
+  libGL,
+  libjpeg,
+  libx11,
+  libxpm,
+  ntk,
+
+  # Test dependencies
+  cxxtest,
+  ruby,
+  ctestCheckHook,
+}:
+
+assert builtins.elem guiModule [
+  "fltk"
+  "ntk"
+  "zest"
+  "off"
+];
+
+let
+  guiName =
+    {
+      "fltk" = "FLTK";
+      "ntk" = "NTK";
+      "zest" = "Zyn-Fusion";
+    }
+    .${guiModule};
+
+  mruby-zest = callPackage ./mruby-zest { };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zynaddsubfx";
+  version = "3.0.6";
+
+  src = fetchFromGitHub {
+    owner = "zynaddsubfx";
+    repo = "zynaddsubfx";
+    tag = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-0siAx141DZx39facXWmKbsi0rHBNpobApTdey07EcXg=";
+  };
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  patches = [
+    # Lazily expand ZYN_DATADIR to fix builtin banks across updates
+    (fetchpatch {
+      url = "https://github.com/zynaddsubfx/zynaddsubfx/commit/853aa03f4f92a180b870fa62a04685d12fca55a7.patch";
+      hash = "sha256-4BsRZ9keeqKopr6lCQJznaZ3qWuMgD1/mCrdMiskusg=";
+    })
+  ];
+
+  postPatch = ''
+    patchShebangs rtosc/test/test-port-checker.rb src/Tests/check-ports.rb
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+    pkg-config
+  ];
+
+  buildInputs = [
+    fftwSinglePrec
+    liblo
+    minixml
+    zlib
+  ]
+  ++ lib.optionals alsaSupport [ alsa-lib ]
+  ++ lib.optionals dssiSupport [
+    dssi
+    ladspa-header
+  ]
+  ++ lib.optionals jackSupport [ libjack2 ]
+  ++ lib.optionals portaudioSupport [ portaudio ]
+  ++ lib.optionals sndioSupport [ sndio ]
+  ++ lib.optionals (guiModule == "fltk") [
+    fltk
+    libjpeg
+    libxpm
+  ]
+  ++ lib.optionals (guiModule == "ntk") [
+    ntk
+    cairo
+    libxpm
+  ]
+  ++ lib.optionals (guiModule == "zest") [
+    libGL
+    libx11
+  ];
+
+  cmakeFlags = [
+    "-DGuiModule=${guiModule}"
+    "-DZYN_DATADIR=${placeholder "out"}/share/zynaddsubfx"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ]
+  # OSS library is included in glibc.
+  # Must explicitly disable if support is not wanted.
+  ++ lib.optional (!ossSupport) "-DOssEnable=OFF"
+  # Find FLTK without requiring an OpenGL library in buildInputs
+  ++ lib.optional (guiModule == "fltk") "-DFLTK_SKIP_OPENGL=ON";
+
+  env.CXXFLAGS = toString [
+    # GCC 13: error: 'uint8_t' does not name a type
+    "-include cstdint"
+  ];
+
+  doCheck = true;
+  nativeCheckInputs = [
+    cxxtest
+    ruby
+    ctestCheckHook
+  ];
+
+  disabledTests =
+    # PortChecker is non-deterministic. It's fixed in the master
+    # branch, but backporting would require an update to rtosc, so
+    # we'll just disable it until the next release.
+    [ "PortChecker" ]
+    # Tests fail on aarch64
+    ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+      "MessageTest"
+      "UnisonTest"
+    ];
+
+  # Use Zyn-Fusion logo for zest build
+  # An SVG version of the logo isn't hosted anywhere we can fetch, I
+  # had to manually derive it from the code that draws it in-app:
+  # https://github.com/mruby-zest/mruby-zest-build/blob/3.0.6/src/mruby-zest/example/ZynLogo.qml#L65-L97
+  postInstall = lib.optionalString (guiModule == "zest") ''
+    rm -r "$out/share/pixmaps"
+    mkdir -p "$out/share/icons/hicolor/scalable/apps"
+    cp ${./ZynLogo.svg} "$out/share/icons/hicolor/scalable/apps/zynaddsubfx.svg"
+  '';
+
+  # When building with zest GUI, patch plugins
+  # and standalone executable to properly locate zest
+  postFixup = lib.optionalString (guiModule == "zest") ''
+    for lib in "$out/lib/lv2/ZynAddSubFX.lv2/ZynAddSubFX_ui.so" "$out/lib/vst/ZynAddSubFX.so"; do
+      patchelf --set-rpath "${mruby-zest}:$(patchelf --print-rpath "$lib")" "$lib"
+    done
+
+    wrapProgram "$out/bin/zynaddsubfx" \
+      --prefix PATH : ${mruby-zest} \
+      --prefix LD_LIBRARY_PATH : ${mruby-zest}
+  '';
+
+  passthru = {
+    inherit mruby-zest;
+  };
+
+  meta = {
+    description = "High quality software synthesizer (${guiName} GUI)";
+    homepage =
+      if guiModule == "zest" then
+        "https://zynaddsubfx.sourceforge.io/zyn-fusion.html"
+      else
+        "https://zynaddsubfx.sourceforge.io";
+
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ kira-bruneau ];
+    platforms = lib.platforms.all;
+    mainProgram = "zynaddsubfx";
+
+    # On macOS:
+    # - Tests don't compile (ld: unknown option: --no-as-needed)
+    # - ZynAddSubFX LV2 & VST plugin fail to compile (not setup to use ObjC version of pugl)
+    # - TTL generation crashes (`pointer being freed was not allocated`) for all VST plugins using AbstractFX
+    # - Zest UI fails to start on pulg_setup: Could not open display, aborting.
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b337dc2037a6..dbfe930701ce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11000,11 +11000,6 @@ with pkgs;
     SDL_image = SDL_image.override { SDL = SDL_sixel; };
   };
 
-  zynaddsubfx = callPackage ../applications/audio/zynaddsubfx {
-    guiModule = "zest";
-    fftw = fftwSinglePrec;
-  };
-
   zynaddsubfx-fltk = zynaddsubfx.override {
     guiModule = "fltk";
   };
