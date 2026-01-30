From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prusa-slicer: migrate to by-name
Date: Fri, 30 Jan 2026 22:14:23 +0000
Message-ID: <485485.patch.20ef199331d8@nixpkgs.nixlore.dev>
In-Reply-To: <485485@nixpkgs.nixlore.dev>
References: <485485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485485/commits/20ef199331d8d00821b850b98376d26a0825c325
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/prusa-slicer/allow_wayland.patch     |  54 ----
 .../misc/prusa-slicer/default.nix             | 256 -----------------
 .../pr/prusa-slicer/allow_wayland.patch       |  54 ++++
 pkgs/by-name/pr/prusa-slicer/package.nix      | 258 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   7 -
 5 files changed, 312 insertions(+), 317 deletions(-)
 delete mode 100644 pkgs/applications/misc/prusa-slicer/allow_wayland.patch
 delete mode 100644 pkgs/applications/misc/prusa-slicer/default.nix
 create mode 100644 pkgs/by-name/pr/prusa-slicer/allow_wayland.patch
 create mode 100644 pkgs/by-name/pr/prusa-slicer/package.nix

diff --git a/pkgs/applications/misc/prusa-slicer/allow_wayland.patch b/pkgs/applications/misc/prusa-slicer/allow_wayland.patch
deleted file mode 100644
index e780335d00f0..000000000000
--- a/pkgs/applications/misc/prusa-slicer/allow_wayland.patch
+++ /dev/null
@@ -1,54 +0,0 @@
-commit c9282b73f3d09daff23a2603addd94605596ebe7
-Author: Robert Schiele <rschiele@gmail.com>
-Date:   Thu May 8 19:16:46 2025 +0200
-
-    remove forcing GDK_BACKEND to x11
-    
-    It seems the problems on Wayland from the past are removed meanwhile.
-
-diff --git a/src/CLI/GuiParams.cpp b/src/CLI/GuiParams.cpp
-index f44b91651f..41b42ff368 100644
---- a/src/CLI/GuiParams.cpp
-+++ b/src/CLI/GuiParams.cpp
-@@ -107,9 +107,8 @@ int start_gui_with_params(GUI::GUI_InitParams& params)
- #if !defined(_WIN32) && !defined(__APPLE__)
-     // likely some linux / unix system
-     const char* display = boost::nowide::getenv("DISPLAY");
--    // const char *wayland_display = boost::nowide::getenv("WAYLAND_DISPLAY");
--    //if (! ((display && *display) || (wayland_display && *wayland_display))) {
--    if (!(display && *display)) {
-+    const char *wayland_display = boost::nowide::getenv("WAYLAND_DISPLAY");
-+    if (! ((display && *display) || (wayland_display && *wayland_display))) {
-         // DISPLAY not set.
-         boost::nowide::cerr << "DISPLAY not set, GUI mode not available." << std::endl << std::endl;
-         print_help(false);
-@@ -141,4 +140,4 @@ int start_as_gcode_viewer(GUI::GUI_InitParams& gui_params)
- }
- #else // SLIC3R_GUI
-     // If there is no GUI, we shall ignore the parameters. Remove them from the list.
--#endif // SLIC3R_GUI
-\ No newline at end of file
-+#endif // SLIC3R_GUI
-diff --git a/src/CLI/Setup.cpp b/src/CLI/Setup.cpp
-index 82e03d466d..95acdf3477 100644
---- a/src/CLI/Setup.cpp
-+++ b/src/CLI/Setup.cpp
-@@ -212,11 +212,6 @@ static bool setup_common()
-     save_main_thread_id();
- 
- #ifdef __WXGTK__
--    // On Linux, wxGTK has no support for Wayland, and the app crashes on
--    // startup if gtk3 is used. This env var has to be set explicitly to
--    // instruct the window manager to fall back to X server mode.
--    ::setenv("GDK_BACKEND", "x11", /* replace */ true);
--
-     // https://github.com/prusa3d/PrusaSlicer/issues/12969
-     ::setenv("WEBKIT_DISABLE_COMPOSITING_MODE", "1", /* replace */ false);
-     ::setenv("WEBKIT_DISABLE_DMABUF_RENDERER", "1", /* replace */ false);
-@@ -338,4 +333,4 @@ bool setup(Data& cli, int argc, char** argv)
-     return true;
- }
- 
--}
-\ No newline at end of file
-+}
diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
deleted file mode 100644
index 6309889d9d91..000000000000
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ /dev/null
@@ -1,256 +0,0 @@
-{
-  stdenv,
-  lib,
-  binutils,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  wrapGAppsHook3,
-  boost186,
-  cereal,
-  cgal_5,
-  curl,
-  dbus,
-  eigen,
-  expat,
-  glew,
-  glib,
-  glib-networking,
-  gmp,
-  gtk3,
-  hicolor-icon-theme,
-  ilmbase,
-  libpng,
-  mpfr,
-  nanosvg,
-  nlopt,
-  nlohmann_json,
-  opencascade-occt_7_6_1,
-  openvdb,
-  qhull,
-  onetbb,
-  wxGTK32,
-  libx11,
-  libbgcode,
-  heatshrink,
-  catch2_3,
-  webkitgtk_4_1,
-  ctestCheckHook,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
-  systemd,
-  udevCheckHook,
-  z3,
-  nix-update-script,
-  wxGTK-override ? null,
-  opencascade-override ? null,
-}:
-let
-  nanosvg-fltk = nanosvg.overrideAttrs (old: {
-    pname = "nanosvg-fltk";
-    version = "unstable-2022-12-22";
-
-    src = fetchFromGitHub {
-      owner = "fltk";
-      repo = "nanosvg";
-      rev = "abcd277ea45e9098bed752cf9c6875b533c0892f";
-      hash = "sha256-WNdAYu66ggpSYJ8Kt57yEA4mSTv+Rvzj9Rm1q765HpY=";
-    };
-  });
-  wxGTK-override' = if wxGTK-override == null then wxGTK32 else wxGTK-override;
-  opencascade-override' =
-    if opencascade-override == null then opencascade-occt_7_6_1 else opencascade-override;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "prusa-slicer";
-  version = "2.9.4";
-
-  src = fetchFromGitHub {
-    owner = "prusa3d";
-    repo = "PrusaSlicer";
-    hash = "sha256-1ilgr9RaIoWvj0TDVc20XjjUUcNtnicR7KlE0ii3GQE=";
-    rev = "version_${finalAttrs.version}";
-  };
-
-  # only applies to prusa slicer because super-slicer overrides *all* patches
-  patches = [
-    # https://github.com/NixOS/nixpkgs/issues/415703
-    # https://gitlab.archlinux.org/archlinux/packaging/packages/prusa-slicer/-/merge_requests/5
-    ./allow_wayland.patch
-  ];
-
-  # (not applicable to super-slicer fork)
-  postPatch = lib.optionalString (finalAttrs.pname == "prusa-slicer") (
-    # Patch required for GCC 14, but breaks on clang
-    lib.optionalString stdenv.cc.isGNU ''
-      substituteInPlace src/slic3r-arrange/include/arrange/DataStoreTraits.hpp \
-        --replace-fail \
-        "WritableDataStoreTraits<ArrItem>::template set" \
-        "WritableDataStoreTraits<ArrItem>::set"
-    ''
-    # Make Gcode viewer open newer bgcode files.
-    + ''
-      substituteInPlace src/platform/unix/PrusaGcodeviewer.desktop \
-        --replace-fail 'MimeType=text/x.gcode;' 'MimeType=application/x-bgcode;text/x.gcode;'
-    ''
-  );
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapGAppsHook3
-    wxGTK-override'
-    udevCheckHook
-  ];
-
-  buildInputs = [
-    binutils
-    boost186 # does not build with 1.87, see https://github.com/prusa3d/PrusaSlicer/issues/13799
-    cereal
-    cgal_5
-    curl
-    dbus
-    eigen
-    expat
-    glew
-    glib
-    glib-networking
-    gmp
-    gtk3
-    hicolor-icon-theme
-    ilmbase
-    libpng
-    mpfr
-    nanosvg-fltk
-    nlopt
-    opencascade-override'
-    openvdb
-    qhull
-    onetbb
-    wxGTK-override'
-    libx11
-    libbgcode
-    heatshrink
-    catch2_3
-    webkitgtk_4_1
-    z3
-    nlohmann_json
-  ]
-  ++ lib.optionals withSystemd [
-    systemd
-  ];
-
-  strictDeps = true;
-
-  separateDebugInfo = true;
-
-  doInstallCheck = true;
-
-  env = {
-    # The build system uses custom logic - defined in
-    # cmake/modules/FindNLopt.cmake in the package source - for finding the nlopt
-    # library, which doesn't pick up the package in the nix store.  We
-    # additionally need to set the path via the NLOPT environment variable.
-    NLOPT = nlopt;
-  }
-  // lib.optionalAttrs withSystemd {
-    # prusa-slicer uses dlopen on `libudev.so` at runtime
-    NIX_LDFLAGS = "-ludev";
-  };
-
-  prePatch = ''
-    # Since version 2.5.0 of nlopt we need to link to libnlopt, as libnlopt_cxx
-    # now seems to be integrated into the main lib.
-    sed -i 's|nlopt_cxx|nlopt|g' cmake/modules/FindNLopt.cmake
-
-    # Disable slic3r_jobs_tests.cpp as the test fails sometimes
-    sed -i 's|slic3r_jobs_tests.cpp||g' tests/slic3rutils/CMakeLists.txt
-
-    # prusa-slicer expects the OCCTWrapper shared library in the same folder as
-    # the executable when loading STEP files. We force the loader to find it in
-    # the usual locations (i.e. LD_LIBRARY_PATH) instead. See the manpage
-    # dlopen(3) for context.
-    if [ -f "src/libslic3r/Format/STEP.cpp" ]; then
-      substituteInPlace src/libslic3r/Format/STEP.cpp \
-        --replace-fail 'libpath /= "OCCTWrapper.so";' 'libpath = "OCCTWrapper.so";'
-    fi
-    # https://github.com/prusa3d/PrusaSlicer/issues/9581
-    if [ -f "cmake/modules/FindEXPAT.cmake" ]; then
-      rm cmake/modules/FindEXPAT.cmake
-    fi
-
-    # Fix resources folder location on macOS
-    substituteInPlace src/${
-      if finalAttrs.pname == "prusa-slicer" then "CLI/Setup.cpp" else "PrusaSlicer.cpp"
-    } \
-      --replace-fail "#ifdef __APPLE__" "#if 0"
-  '';
-
-  cmakeFlags = [
-    "-DSLIC3R_STATIC=0"
-    "-DSLIC3R_FHS=1"
-    "-DSLIC3R_GTK=3"
-    "-DCMAKE_CXX_FLAGS=-DBOOST_LOG_DYN_LINK"
-    # there is many different min versions set accross different
-    # Find*.cmake files, substituting them all is not viable
-    "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"
-  ];
-
-  postInstall = ''
-    ln -s "$out/bin/prusa-slicer" "$out/bin/prusa-gcodeviewer"
-
-    mkdir -p "$out/lib"
-    mv -v $out/bin/*.* $out/lib/
-
-    mkdir -p "$out/share/pixmaps/"
-    ln -s "$out/share/PrusaSlicer/icons/PrusaSlicer.png" "$out/share/pixmaps/PrusaSlicer.png"
-    ln -s "$out/share/PrusaSlicer/icons/PrusaSlicer-gcodeviewer_192px.png" "$out/share/pixmaps/PrusaSlicer-gcodeviewer.png"
-
-    mkdir -p "$out"/share/mime/packages
-    cat << EOF > "$out"/share/mime/packages/prusa-gcode-viewer.xml
-    <?xml version="1.0" encoding="UTF-8"?>
-    <mime-info xmlns="http://www.freedesktop.org/standards/shared-mime-info">
-      <mime-type type="application/x-bgcode">
-        <comment xml:lang="en">Binary G-code file</comment>
-        <glob pattern="*.bgcode"/>
-      </mime-type>
-    </mime-info>
-    EOF
-  '';
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix LD_LIBRARY_PATH : "$out/lib"
-    )
-  '';
-
-  doCheck = true;
-  nativeCheckInputs = [ ctestCheckHook ];
-  checkFlags = [
-    "--force-new-ctest-process"
-    "-E"
-    "libslic3r_tests|sla_print_tests"
-  ];
-
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "^version_(.+)$"
-    ];
-  };
-
-  meta = {
-    description = "G-code generator for 3D printer";
-    homepage = "https://github.com/prusa3d/PrusaSlicer";
-    changelog = "https://github.com/prusa3d/PrusaSlicer/releases/tag/version_${finalAttrs.version}";
-    license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [
-      tweber
-      tmarkus
-      fliegendewurst
-    ];
-    platforms = lib.platforms.unix;
-  }
-  // lib.optionalAttrs (stdenv.hostPlatform.isDarwin) {
-    mainProgram = "PrusaSlicer";
-  };
-})
diff --git a/pkgs/by-name/pr/prusa-slicer/allow_wayland.patch b/pkgs/by-name/pr/prusa-slicer/allow_wayland.patch
new file mode 100644
index 000000000000..e780335d00f0
--- /dev/null
+++ b/pkgs/by-name/pr/prusa-slicer/allow_wayland.patch
@@ -0,0 +1,54 @@
+commit c9282b73f3d09daff23a2603addd94605596ebe7
+Author: Robert Schiele <rschiele@gmail.com>
+Date:   Thu May 8 19:16:46 2025 +0200
+
+    remove forcing GDK_BACKEND to x11
+    
+    It seems the problems on Wayland from the past are removed meanwhile.
+
+diff --git a/src/CLI/GuiParams.cpp b/src/CLI/GuiParams.cpp
+index f44b91651f..41b42ff368 100644
+--- a/src/CLI/GuiParams.cpp
++++ b/src/CLI/GuiParams.cpp
+@@ -107,9 +107,8 @@ int start_gui_with_params(GUI::GUI_InitParams& params)
+ #if !defined(_WIN32) && !defined(__APPLE__)
+     // likely some linux / unix system
+     const char* display = boost::nowide::getenv("DISPLAY");
+-    // const char *wayland_display = boost::nowide::getenv("WAYLAND_DISPLAY");
+-    //if (! ((display && *display) || (wayland_display && *wayland_display))) {
+-    if (!(display && *display)) {
++    const char *wayland_display = boost::nowide::getenv("WAYLAND_DISPLAY");
++    if (! ((display && *display) || (wayland_display && *wayland_display))) {
+         // DISPLAY not set.
+         boost::nowide::cerr << "DISPLAY not set, GUI mode not available." << std::endl << std::endl;
+         print_help(false);
+@@ -141,4 +140,4 @@ int start_as_gcode_viewer(GUI::GUI_InitParams& gui_params)
+ }
+ #else // SLIC3R_GUI
+     // If there is no GUI, we shall ignore the parameters. Remove them from the list.
+-#endif // SLIC3R_GUI
+\ No newline at end of file
++#endif // SLIC3R_GUI
+diff --git a/src/CLI/Setup.cpp b/src/CLI/Setup.cpp
+index 82e03d466d..95acdf3477 100644
+--- a/src/CLI/Setup.cpp
++++ b/src/CLI/Setup.cpp
+@@ -212,11 +212,6 @@ static bool setup_common()
+     save_main_thread_id();
+ 
+ #ifdef __WXGTK__
+-    // On Linux, wxGTK has no support for Wayland, and the app crashes on
+-    // startup if gtk3 is used. This env var has to be set explicitly to
+-    // instruct the window manager to fall back to X server mode.
+-    ::setenv("GDK_BACKEND", "x11", /* replace */ true);
+-
+     // https://github.com/prusa3d/PrusaSlicer/issues/12969
+     ::setenv("WEBKIT_DISABLE_COMPOSITING_MODE", "1", /* replace */ false);
+     ::setenv("WEBKIT_DISABLE_DMABUF_RENDERER", "1", /* replace */ false);
+@@ -338,4 +333,4 @@ bool setup(Data& cli, int argc, char** argv)
+     return true;
+ }
+ 
+-}
+\ No newline at end of file
++}
diff --git a/pkgs/by-name/pr/prusa-slicer/package.nix b/pkgs/by-name/pr/prusa-slicer/package.nix
new file mode 100644
index 000000000000..7b3436da5be5
--- /dev/null
+++ b/pkgs/by-name/pr/prusa-slicer/package.nix
@@ -0,0 +1,258 @@
+{
+  clangStdenv,
+  lib,
+  binutils,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  wrapGAppsHook3,
+  boost186,
+  cereal,
+  cgal_5,
+  curl,
+  dbus,
+  eigen,
+  expat,
+  glew,
+  glib,
+  glib-networking,
+  gmp,
+  gtk3,
+  hicolor-icon-theme,
+  ilmbase,
+  libpng,
+  mpfr,
+  nanosvg,
+  nlopt,
+  nlohmann_json,
+  opencascade-occt_7_6_1,
+  openvdb,
+  qhull,
+  onetbb,
+  wxGTK32,
+  libx11,
+  libbgcode,
+  heatshrink,
+  catch2_3,
+  webkitgtk_4_1,
+  ctestCheckHook,
+  withSystemd ? lib.meta.availableOn clangStdenv.hostPlatform systemd,
+  systemd,
+  udevCheckHook,
+  z3,
+  nix-update-script,
+  wxGTK-override ? null,
+  opencascade-override ? null,
+}:
+let
+  nanosvg-fltk = nanosvg.overrideAttrs (old: {
+    pname = "nanosvg-fltk";
+    version = "unstable-2022-12-22";
+
+    src = fetchFromGitHub {
+      owner = "fltk";
+      repo = "nanosvg";
+      rev = "abcd277ea45e9098bed752cf9c6875b533c0892f";
+      hash = "sha256-WNdAYu66ggpSYJ8Kt57yEA4mSTv+Rvzj9Rm1q765HpY=";
+    };
+  });
+  wxGTK-override' = if wxGTK-override == null then wxGTK32 else wxGTK-override;
+  opencascade-override' =
+    if opencascade-override == null then opencascade-occt_7_6_1 else opencascade-override;
+in
+clangStdenv.mkDerivation (finalAttrs: {
+  pname = "prusa-slicer";
+  version = "2.9.4";
+  # Build with clang even on Linux, because GCC uses absolutely obscene amounts of memory
+  # on this particular code base (OOM with 32GB memory and --cores 16 on GCC, succeeds
+  # with --cores 32 on clang).
+  src = fetchFromGitHub {
+    owner = "prusa3d";
+    repo = "PrusaSlicer";
+    hash = "sha256-1ilgr9RaIoWvj0TDVc20XjjUUcNtnicR7KlE0ii3GQE=";
+    rev = "version_${finalAttrs.version}";
+  };
+
+  # only applies to prusa slicer because super-slicer overrides *all* patches
+  patches = [
+    # https://github.com/NixOS/nixpkgs/issues/415703
+    # https://gitlab.archlinux.org/archlinux/packaging/packages/prusa-slicer/-/merge_requests/5
+    ./allow_wayland.patch
+  ];
+
+  # (not applicable to super-slicer fork)
+  postPatch = lib.optionalString (finalAttrs.pname == "prusa-slicer") (
+    # Patch required for GCC 14, but breaks on clang
+    lib.optionalString clangStdenv.cc.isGNU ''
+      substituteInPlace src/slic3r-arrange/include/arrange/DataStoreTraits.hpp \
+        --replace-fail \
+        "WritableDataStoreTraits<ArrItem>::template set" \
+        "WritableDataStoreTraits<ArrItem>::set"
+    ''
+    # Make Gcode viewer open newer bgcode files.
+    + ''
+      substituteInPlace src/platform/unix/PrusaGcodeviewer.desktop \
+        --replace-fail 'MimeType=text/x.gcode;' 'MimeType=application/x-bgcode;text/x.gcode;'
+    ''
+  );
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wrapGAppsHook3
+    wxGTK-override'
+    udevCheckHook
+  ];
+
+  buildInputs = [
+    binutils
+    boost186 # does not build with 1.87, see https://github.com/prusa3d/PrusaSlicer/issues/13799
+    cereal
+    cgal_5
+    curl
+    dbus
+    eigen
+    expat
+    glew
+    glib
+    glib-networking
+    gmp
+    gtk3
+    hicolor-icon-theme
+    ilmbase
+    libpng
+    mpfr
+    nanosvg-fltk
+    nlopt
+    opencascade-override'
+    openvdb
+    qhull
+    onetbb
+    wxGTK-override'
+    libx11
+    libbgcode
+    heatshrink
+    catch2_3
+    webkitgtk_4_1
+    z3
+    nlohmann_json
+  ]
+  ++ lib.optionals withSystemd [
+    systemd
+  ];
+
+  strictDeps = true;
+
+  separateDebugInfo = true;
+
+  doInstallCheck = true;
+
+  env = {
+    # The build system uses custom logic - defined in
+    # cmake/modules/FindNLopt.cmake in the package source - for finding the nlopt
+    # library, which doesn't pick up the package in the nix store.  We
+    # additionally need to set the path via the NLOPT environment variable.
+    NLOPT = nlopt;
+  }
+  // lib.optionalAttrs withSystemd {
+    # prusa-slicer uses dlopen on `libudev.so` at runtime
+    NIX_LDFLAGS = "-ludev";
+  };
+
+  prePatch = ''
+    # Since version 2.5.0 of nlopt we need to link to libnlopt, as libnlopt_cxx
+    # now seems to be integrated into the main lib.
+    sed -i 's|nlopt_cxx|nlopt|g' cmake/modules/FindNLopt.cmake
+
+    # Disable slic3r_jobs_tests.cpp as the test fails sometimes
+    sed -i 's|slic3r_jobs_tests.cpp||g' tests/slic3rutils/CMakeLists.txt
+
+    # prusa-slicer expects the OCCTWrapper shared library in the same folder as
+    # the executable when loading STEP files. We force the loader to find it in
+    # the usual locations (i.e. LD_LIBRARY_PATH) instead. See the manpage
+    # dlopen(3) for context.
+    if [ -f "src/libslic3r/Format/STEP.cpp" ]; then
+      substituteInPlace src/libslic3r/Format/STEP.cpp \
+        --replace-fail 'libpath /= "OCCTWrapper.so";' 'libpath = "OCCTWrapper.so";'
+    fi
+    # https://github.com/prusa3d/PrusaSlicer/issues/9581
+    if [ -f "cmake/modules/FindEXPAT.cmake" ]; then
+      rm cmake/modules/FindEXPAT.cmake
+    fi
+
+    # Fix resources folder location on macOS
+    substituteInPlace src/${
+      if finalAttrs.pname == "prusa-slicer" then "CLI/Setup.cpp" else "PrusaSlicer.cpp"
+    } \
+      --replace-fail "#ifdef __APPLE__" "#if 0"
+  '';
+
+  cmakeFlags = [
+    "-DSLIC3R_STATIC=0"
+    "-DSLIC3R_FHS=1"
+    "-DSLIC3R_GTK=3"
+    "-DCMAKE_CXX_FLAGS=-DBOOST_LOG_DYN_LINK"
+    # there is many different min versions set accross different
+    # Find*.cmake files, substituting them all is not viable
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"
+  ];
+
+  postInstall = ''
+    ln -s "$out/bin/prusa-slicer" "$out/bin/prusa-gcodeviewer"
+
+    mkdir -p "$out/lib"
+    mv -v $out/bin/*.* $out/lib/
+
+    mkdir -p "$out/share/pixmaps/"
+    ln -s "$out/share/PrusaSlicer/icons/PrusaSlicer.png" "$out/share/pixmaps/PrusaSlicer.png"
+    ln -s "$out/share/PrusaSlicer/icons/PrusaSlicer-gcodeviewer_192px.png" "$out/share/pixmaps/PrusaSlicer-gcodeviewer.png"
+
+    mkdir -p "$out"/share/mime/packages
+    cat << EOF > "$out"/share/mime/packages/prusa-gcode-viewer.xml
+    <?xml version="1.0" encoding="UTF-8"?>
+    <mime-info xmlns="http://www.freedesktop.org/standards/shared-mime-info">
+      <mime-type type="application/x-bgcode">
+        <comment xml:lang="en">Binary G-code file</comment>
+        <glob pattern="*.bgcode"/>
+      </mime-type>
+    </mime-info>
+    EOF
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : "$out/lib"
+    )
+  '';
+
+  doCheck = true;
+  nativeCheckInputs = [ ctestCheckHook ];
+  checkFlags = [
+    "--force-new-ctest-process"
+    "-E"
+    "libslic3r_tests|sla_print_tests"
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^version_(.+)$"
+    ];
+  };
+
+  meta = {
+    description = "G-code generator for 3D printer";
+    homepage = "https://github.com/prusa3d/PrusaSlicer";
+    changelog = "https://github.com/prusa3d/PrusaSlicer/releases/tag/version_${finalAttrs.version}";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [
+      tweber
+      tmarkus
+      fliegendewurst
+    ];
+    platforms = lib.platforms.unix;
+  }
+  // lib.optionalAttrs (clangStdenv.hostPlatform.isDarwin) {
+    mainProgram = "PrusaSlicer";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d91d01daf643..cac51d6b6cac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10978,13 +10978,6 @@ with pkgs;
 
   curaPlugins = recurseIntoAttrs (callPackage ../applications/misc/cura/plugins.nix { });
 
-  prusa-slicer = callPackage ../applications/misc/prusa-slicer {
-    # Build with clang even on Linux, because GCC uses absolutely obscene amounts of memory
-    # on this particular code base (OOM with 32GB memory and --cores 16 on GCC, succeeds
-    # with --cores 32 on clang).
-    stdenv = clangStdenv;
-  };
-
   super-slicer-beta = super-slicer.beta;
 
   super-slicer-latest = super-slicer.latest;
