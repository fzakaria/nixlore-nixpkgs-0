From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webkitgtk_6_0: move to pkgs/by-name
Date: Thu, 20 Aug 2026 16:59:07 +0000
Message-ID: <554742.patch.24fb4da2e6fd@nixpkgs.nixlore.dev>
In-Reply-To: <554742@nixpkgs.nixlore.dev>
References: <554742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554742/commits/24fb4da2e6fd935c8b5ce5c83de772832e295be3
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../webkitgtk_6_0/fix-bubblewrap-paths.patch  |  17 ++
 pkgs/by-name/we/webkitgtk_6_0/package.nix     | 281 +++++++++++++++++
 .../libraries/webkitgtk/default.nix           | 282 ------------------
 .../webkitgtk/fix-bubblewrap-paths.patch      |  17 --
 pkgs/top-level/all-packages.nix               |   5 -
 5 files changed, 298 insertions(+), 304 deletions(-)
 create mode 100644 pkgs/by-name/we/webkitgtk_6_0/fix-bubblewrap-paths.patch
 create mode 100644 pkgs/by-name/we/webkitgtk_6_0/package.nix
 delete mode 100644 pkgs/development/libraries/webkitgtk/default.nix
 delete mode 100644 pkgs/development/libraries/webkitgtk/fix-bubblewrap-paths.patch

diff --git a/pkgs/by-name/we/webkitgtk_6_0/fix-bubblewrap-paths.patch b/pkgs/by-name/we/webkitgtk_6_0/fix-bubblewrap-paths.patch
new file mode 100644
index 000000000000..9be2d74af1bd
--- /dev/null
+++ b/pkgs/by-name/we/webkitgtk_6_0/fix-bubblewrap-paths.patch
@@ -0,0 +1,17 @@
+diff --git a/Source/WebKit/UIProcess/Launcher/glib/BubblewrapLauncher.cpp b/Source/WebKit/UIProcess/Launcher/glib/BubblewrapLauncher.cpp
+index 0a201fe176..fa3690c12a 100644
+--- a/Source/WebKit/UIProcess/Launcher/glib/BubblewrapLauncher.cpp
++++ b/Source/WebKit/UIProcess/Launcher/glib/BubblewrapLauncher.cpp
+@@ -819,6 +819,12 @@ GRefPtr<GSubprocess> bubblewrapSpawn(GSubprocessLauncher* launcher, const Proces
+         sandboxArgs.append("--unshare-ipc");
+     }
+ 
++    // Nix Directories
++    sandboxArgs.appendVector(Vector<CString>({ "--ro-bind", "@storeDir@", "@storeDir@" }));
++    sandboxArgs.appendVector(Vector<CString>({ "--ro-bind-try", "/run/current-system", "/run/current-system" }));
++    sandboxArgs.appendVector(Vector<CString>({ "--ro-bind-try", "@driverLink@/lib", "@driverLink@/lib" }));
++    sandboxArgs.appendVector(Vector<CString>({ "--ro-bind-try", "@driverLink@/share", "@driverLink@/share" }));
++
+ #if ENABLE(DEVELOPER_MODE)
+     const char* execDirectory = g_getenv("WEBKIT_EXEC_PATH");
+     if (execDirectory) {
diff --git a/pkgs/by-name/we/webkitgtk_6_0/package.nix b/pkgs/by-name/we/webkitgtk_6_0/package.nix
new file mode 100644
index 000000000000..f42a5b9d32c3
--- /dev/null
+++ b/pkgs/by-name/we/webkitgtk_6_0/package.nix
@@ -0,0 +1,281 @@
+{
+  lib,
+  clangStdenv,
+  fetchurl,
+  perl,
+  python3,
+  ruby,
+  gi-docgen,
+  bison,
+  gperf,
+  cmake,
+  ninja,
+  pkg-config,
+  gettext,
+  gobject-introspection,
+  gnutls,
+  libgcrypt,
+  libgpg-error,
+  gtk4,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  libwebp,
+  enchant,
+  libx11,
+  libxkbcommon,
+  libavif,
+  libepoxy,
+  libjxl,
+  at-spi2-core,
+  cairo,
+  expat,
+  libxml2,
+  libsoup_3,
+  libsecret,
+  libxslt,
+  harfbuzzFull,
+  hyphen,
+  icu,
+  libsysprof-capture,
+  libpthread-stubs,
+  nettle,
+  libtasn1,
+  p11-kit,
+  libedit,
+  readline,
+  libGL,
+  libGLU,
+  libgbm,
+  libintl,
+  lcms2,
+  libmanette,
+  librice,
+  geoclue2,
+  flite,
+  fontconfig,
+  freetype,
+  openssl,
+  openxr-loader,
+  sqlite,
+  gst_all_1,
+  bubblewrap,
+  libseccomp,
+  libbacktrace,
+  systemdLibs,
+  xdg-dbus-proxy,
+  replaceVars,
+  glib,
+  unifdef,
+  addDriverRunpath,
+  enableGeoLocation ? true,
+  enableExperimental ? false,
+  withLibsecret ? true,
+  systemdSupport ? lib.meta.availableOn clangStdenv.hostPlatform systemdLibs,
+  testers,
+  fetchpatch,
+}:
+
+let
+  abiVersion = if lib.versionAtLeast gtk4.version "4.0" then "6.0" else "4.1";
+in
+
+# https://webkitgtk.org/2024/10/04/webkitgtk-2.46.html recommends building with clang.
+clangStdenv.mkDerivation (finalAttrs: {
+  pname = "webkitgtk";
+  version = "2.52.6";
+  name = "webkitgtk-${finalAttrs.version}+abi=${abiVersion}";
+
+  outputs = [
+    "out"
+    "dev"
+    "devdoc"
+  ];
+
+  # https://github.com/NixOS/nixpkgs/issues/153528
+  # Can't be linked within a 4GB address space.
+  separateDebugInfo = clangStdenv.hostPlatform.isLinux && !clangStdenv.hostPlatform.is32bit;
+
+  src = fetchurl {
+    url = "https://webkitgtk.org/releases/webkitgtk-${finalAttrs.version}.tar.xz";
+    hash = "sha256-F5ouo/j27dS+fzH9xVr8V70HKfH7pkjGHUGBU5rBFvw=";
+  };
+
+  patches = lib.optionals clangStdenv.hostPlatform.isLinux [
+    (replaceVars ./fix-bubblewrap-paths.patch {
+      inherit (builtins) storeDir;
+      inherit (addDriverRunpath) driverLink;
+    })
+
+    # Workaround to fix cross-compilation for RiscV
+    # error: ‘toB3Type’ was not declared in this scope
+    # See: https://bugs.webkit.org/show_bug.cgi?id=271371
+    (fetchpatch {
+      url = "https://salsa.debian.org/webkit-team/webkit/-/raw/debian/2.44.1-1/debian/patches/fix-ftbfs-riscv64.patch";
+      hash = "sha256-MgaSpXq9l6KCLQdQyel6bQFHG53l3GY277WePpYXdjA=";
+      name = "fix_ftbfs_riscv64.patch";
+    })
+  ];
+
+  nativeBuildInputs = [
+    bison
+    cmake
+    gettext
+    gobject-introspection
+    gperf
+    ninja
+    perl
+    perl.pkgs.FileCopyRecursive # used by copy-user-interface-resources.pl
+    pkg-config
+    python3
+    ruby
+    gi-docgen
+    glib # for gdbus-codegen
+    unifdef
+  ]
+  ++ lib.optionals clangStdenv.hostPlatform.isLinux [
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    at-spi2-core
+    cairo # required even when using skia
+    enchant
+    expat
+    flite
+    freetype
+    libavif
+    libepoxy
+    libjxl
+    gnutls
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-base
+    harfbuzzFull
+    hyphen
+    icu
+    libGL
+    libGLU
+    libgbm
+    libgcrypt
+    libgpg-error
+    libintl
+    lcms2
+    libpthread-stubs
+    libsysprof-capture
+    libtasn1
+    libwebp
+    libxkbcommon
+    libxml2
+    libxslt
+    libbacktrace
+    nettle
+    p11-kit
+    sqlite
+  ]
+  ++ lib.optionals clangStdenv.hostPlatform.isBigEndian [
+    # https://bugs.webkit.org/show_bug.cgi?id=274032
+    fontconfig
+  ]
+  ++ lib.optionals clangStdenv.hostPlatform.isDarwin [
+    libedit
+    readline
+  ]
+  ++ lib.optionals clangStdenv.hostPlatform.isLinux [
+    libseccomp
+    libmanette
+    wayland
+    libx11
+  ]
+  ++ lib.optionals systemdSupport [
+    systemdLibs
+  ]
+  ++ lib.optionals enableGeoLocation [
+    geoclue2
+  ]
+  ++ lib.optionals enableExperimental [
+    # For ENABLE_WEB_RTC
+    openssl
+    librice
+    # For ENABLE_WEBXR
+    openxr-loader
+  ]
+  ++ lib.optionals withLibsecret [
+    libsecret
+  ]
+  ++ lib.optionals (lib.versionAtLeast gtk4.version "4.0") [
+    wayland-protocols
+  ];
+
+  propagatedBuildInputs = [
+    gtk4
+    libsoup_3
+  ];
+
+  cmakeFlags =
+    let
+      cmakeBool = x: if x then "ON" else "OFF";
+    in
+    [
+      "-DENABLE_INTROSPECTION=ON"
+      "-DPORT=GTK"
+      "-DUSE_LIBSECRET=${cmakeBool withLibsecret}"
+      "-DENABLE_EXPERIMENTAL_FEATURES=${cmakeBool enableExperimental}"
+    ]
+    ++ lib.optionals clangStdenv.hostPlatform.isLinux [
+      # Have to be explicitly specified when cross.
+      # https://github.com/WebKit/WebKit/commit/a84036c6d1d66d723f217a4c29eee76f2039a353
+      "-DBWRAP_EXECUTABLE=${lib.getExe bubblewrap}"
+      "-DDBUS_PROXY_EXECUTABLE=${lib.getExe xdg-dbus-proxy}"
+    ]
+    ++ lib.optionals clangStdenv.hostPlatform.isDarwin [
+      "-DENABLE_GAMEPAD=OFF"
+      "-DENABLE_GTKDOC=OFF"
+      "-DENABLE_MINIBROWSER=OFF"
+      "-DENABLE_QUARTZ_TARGET=ON"
+      "-DENABLE_X11_TARGET=OFF"
+      "-DUSE_APPLE_ICU=OFF"
+      "-DUSE_OPENGL_OR_ES=OFF"
+    ]
+    ++ lib.optionals (lib.versionOlder gtk4.version "4.0") [
+      "-DUSE_GTK4=OFF"
+    ]
+    ++ lib.optionals (!systemdSupport) [
+      "-DENABLE_JOURNALD_LOG=OFF"
+    ];
+
+  postPatch = ''
+    patchShebangs .
+  '';
+
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
+  requiredSystemFeatures = [ "big-parallel" ];
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  meta = {
+    description = "Web content rendering engine, GTK port";
+    mainProgram = "WebKitWebDriver";
+    homepage = "https://webkitgtk.org/";
+    license = lib.licenses.bsd2;
+    pkgConfigModules =
+      if lib.versionAtLeast abiVersion "6.0" then
+        [
+          "javascriptcoregtk-${abiVersion}"
+          "webkitgtk-${abiVersion}"
+          "webkitgtk-web-process-extension-${abiVersion}"
+        ]
+      else
+        [
+          "javascriptcoregtk-${abiVersion}"
+          "webkit2gtk-${abiVersion}"
+          "webkit2gtk-web-extension-${abiVersion}"
+        ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    teams = [ lib.teams.gnome ];
+    broken = clangStdenv.hostPlatform.isDarwin;
+  };
+})
diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
deleted file mode 100644
index f4d3e8074044..000000000000
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ /dev/null
@@ -1,282 +0,0 @@
-{
-  lib,
-  clangStdenv,
-  fetchurl,
-  perl,
-  python3,
-  ruby,
-  gi-docgen,
-  bison,
-  gperf,
-  cmake,
-  ninja,
-  pkg-config,
-  gettext,
-  gobject-introspection,
-  gnutls,
-  libgcrypt,
-  libgpg-error,
-  gtk4,
-  wayland,
-  wayland-protocols,
-  wayland-scanner,
-  libwebp,
-  enchant,
-  libx11,
-  libxkbcommon,
-  libavif,
-  libepoxy,
-  libjxl,
-  at-spi2-core,
-  cairo,
-  expat,
-  libxml2,
-  libsoup_3,
-  libsecret,
-  libxslt,
-  harfbuzz,
-  hyphen,
-  icu,
-  libsysprof-capture,
-  libpthread-stubs,
-  nettle,
-  libtasn1,
-  p11-kit,
-  libedit,
-  readline,
-  libGL,
-  libGLU,
-  libgbm,
-  libintl,
-  lcms2,
-  libmanette,
-  librice,
-  geoclue2,
-  flite,
-  fontconfig,
-  freetype,
-  openssl,
-  openxr-loader,
-  sqlite,
-  gst-plugins-base,
-  gst-plugins-bad,
-  bubblewrap,
-  libseccomp,
-  libbacktrace,
-  systemdLibs,
-  xdg-dbus-proxy,
-  replaceVars,
-  glib,
-  unifdef,
-  addDriverRunpath,
-  enableGeoLocation ? true,
-  enableExperimental ? false,
-  withLibsecret ? true,
-  systemdSupport ? lib.meta.availableOn clangStdenv.hostPlatform systemdLibs,
-  testers,
-  fetchpatch,
-}:
-
-let
-  abiVersion = if lib.versionAtLeast gtk4.version "4.0" then "6.0" else "4.1";
-in
-
-# https://webkitgtk.org/2024/10/04/webkitgtk-2.46.html recommends building with clang.
-clangStdenv.mkDerivation (finalAttrs: {
-  pname = "webkitgtk";
-  version = "2.52.6";
-  name = "webkitgtk-${finalAttrs.version}+abi=${abiVersion}";
-
-  outputs = [
-    "out"
-    "dev"
-    "devdoc"
-  ];
-
-  # https://github.com/NixOS/nixpkgs/issues/153528
-  # Can't be linked within a 4GB address space.
-  separateDebugInfo = clangStdenv.hostPlatform.isLinux && !clangStdenv.hostPlatform.is32bit;
-
-  src = fetchurl {
-    url = "https://webkitgtk.org/releases/webkitgtk-${finalAttrs.version}.tar.xz";
-    hash = "sha256-F5ouo/j27dS+fzH9xVr8V70HKfH7pkjGHUGBU5rBFvw=";
-  };
-
-  patches = lib.optionals clangStdenv.hostPlatform.isLinux [
-    (replaceVars ./fix-bubblewrap-paths.patch {
-      inherit (builtins) storeDir;
-      inherit (addDriverRunpath) driverLink;
-    })
-
-    # Workaround to fix cross-compilation for RiscV
-    # error: ‘toB3Type’ was not declared in this scope
-    # See: https://bugs.webkit.org/show_bug.cgi?id=271371
-    (fetchpatch {
-      url = "https://salsa.debian.org/webkit-team/webkit/-/raw/debian/2.44.1-1/debian/patches/fix-ftbfs-riscv64.patch";
-      hash = "sha256-MgaSpXq9l6KCLQdQyel6bQFHG53l3GY277WePpYXdjA=";
-      name = "fix_ftbfs_riscv64.patch";
-    })
-  ];
-
-  nativeBuildInputs = [
-    bison
-    cmake
-    gettext
-    gobject-introspection
-    gperf
-    ninja
-    perl
-    perl.pkgs.FileCopyRecursive # used by copy-user-interface-resources.pl
-    pkg-config
-    python3
-    ruby
-    gi-docgen
-    glib # for gdbus-codegen
-    unifdef
-  ]
-  ++ lib.optionals clangStdenv.hostPlatform.isLinux [
-    wayland-scanner
-  ];
-
-  buildInputs = [
-    at-spi2-core
-    cairo # required even when using skia
-    enchant
-    expat
-    flite
-    freetype
-    libavif
-    libepoxy
-    libjxl
-    gnutls
-    gst-plugins-bad
-    gst-plugins-base
-    harfbuzz
-    hyphen
-    icu
-    libGL
-    libGLU
-    libgbm
-    libgcrypt
-    libgpg-error
-    libintl
-    lcms2
-    libpthread-stubs
-    libsysprof-capture
-    libtasn1
-    libwebp
-    libxkbcommon
-    libxml2
-    libxslt
-    libbacktrace
-    nettle
-    p11-kit
-    sqlite
-  ]
-  ++ lib.optionals clangStdenv.hostPlatform.isBigEndian [
-    # https://bugs.webkit.org/show_bug.cgi?id=274032
-    fontconfig
-  ]
-  ++ lib.optionals clangStdenv.hostPlatform.isDarwin [
-    libedit
-    readline
-  ]
-  ++ lib.optionals clangStdenv.hostPlatform.isLinux [
-    libseccomp
-    libmanette
-    wayland
-    libx11
-  ]
-  ++ lib.optionals systemdSupport [
-    systemdLibs
-  ]
-  ++ lib.optionals enableGeoLocation [
-    geoclue2
-  ]
-  ++ lib.optionals enableExperimental [
-    # For ENABLE_WEB_RTC
-    openssl
-    librice
-    # For ENABLE_WEBXR
-    openxr-loader
-  ]
-  ++ lib.optionals withLibsecret [
-    libsecret
-  ]
-  ++ lib.optionals (lib.versionAtLeast gtk4.version "4.0") [
-    wayland-protocols
-  ];
-
-  propagatedBuildInputs = [
-    gtk4
-    libsoup_3
-  ];
-
-  cmakeFlags =
-    let
-      cmakeBool = x: if x then "ON" else "OFF";
-    in
-    [
-      "-DENABLE_INTROSPECTION=ON"
-      "-DPORT=GTK"
-      "-DUSE_LIBSECRET=${cmakeBool withLibsecret}"
-      "-DENABLE_EXPERIMENTAL_FEATURES=${cmakeBool enableExperimental}"
-    ]
-    ++ lib.optionals clangStdenv.hostPlatform.isLinux [
-      # Have to be explicitly specified when cross.
-      # https://github.com/WebKit/WebKit/commit/a84036c6d1d66d723f217a4c29eee76f2039a353
-      "-DBWRAP_EXECUTABLE=${lib.getExe bubblewrap}"
-      "-DDBUS_PROXY_EXECUTABLE=${lib.getExe xdg-dbus-proxy}"
-    ]
-    ++ lib.optionals clangStdenv.hostPlatform.isDarwin [
-      "-DENABLE_GAMEPAD=OFF"
-      "-DENABLE_GTKDOC=OFF"
-      "-DENABLE_MINIBROWSER=OFF"
-      "-DENABLE_QUARTZ_TARGET=ON"
-      "-DENABLE_X11_TARGET=OFF"
-      "-DUSE_APPLE_ICU=OFF"
-      "-DUSE_OPENGL_OR_ES=OFF"
-    ]
-    ++ lib.optionals (lib.versionOlder gtk4.version "4.0") [
-      "-DUSE_GTK4=OFF"
-    ]
-    ++ lib.optionals (!systemdSupport) [
-      "-DENABLE_JOURNALD_LOG=OFF"
-    ];
-
-  postPatch = ''
-    patchShebangs .
-  '';
-
-  postFixup = ''
-    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
-    moveToOutput "share/doc" "$devdoc"
-  '';
-
-  requiredSystemFeatures = [ "big-parallel" ];
-
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-
-  meta = {
-    description = "Web content rendering engine, GTK port";
-    mainProgram = "WebKitWebDriver";
-    homepage = "https://webkitgtk.org/";
-    license = lib.licenses.bsd2;
-    pkgConfigModules =
-      if lib.versionAtLeast abiVersion "6.0" then
-        [
-          "javascriptcoregtk-${abiVersion}"
-          "webkitgtk-${abiVersion}"
-          "webkitgtk-web-process-extension-${abiVersion}"
-        ]
-      else
-        [
-          "javascriptcoregtk-${abiVersion}"
-          "webkit2gtk-${abiVersion}"
-          "webkit2gtk-web-extension-${abiVersion}"
-        ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    teams = [ lib.teams.gnome ];
-    broken = clangStdenv.hostPlatform.isDarwin;
-  };
-})
diff --git a/pkgs/development/libraries/webkitgtk/fix-bubblewrap-paths.patch b/pkgs/development/libraries/webkitgtk/fix-bubblewrap-paths.patch
deleted file mode 100644
index 9be2d74af1bd..000000000000
--- a/pkgs/development/libraries/webkitgtk/fix-bubblewrap-paths.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/Source/WebKit/UIProcess/Launcher/glib/BubblewrapLauncher.cpp b/Source/WebKit/UIProcess/Launcher/glib/BubblewrapLauncher.cpp
-index 0a201fe176..fa3690c12a 100644
---- a/Source/WebKit/UIProcess/Launcher/glib/BubblewrapLauncher.cpp
-+++ b/Source/WebKit/UIProcess/Launcher/glib/BubblewrapLauncher.cpp
-@@ -819,6 +819,12 @@ GRefPtr<GSubprocess> bubblewrapSpawn(GSubprocessLauncher* launcher, const Proces
-         sandboxArgs.append("--unshare-ipc");
-     }
- 
-+    // Nix Directories
-+    sandboxArgs.appendVector(Vector<CString>({ "--ro-bind", "@storeDir@", "@storeDir@" }));
-+    sandboxArgs.appendVector(Vector<CString>({ "--ro-bind-try", "/run/current-system", "/run/current-system" }));
-+    sandboxArgs.appendVector(Vector<CString>({ "--ro-bind-try", "@driverLink@/lib", "@driverLink@/lib" }));
-+    sandboxArgs.appendVector(Vector<CString>({ "--ro-bind-try", "@driverLink@/share", "@driverLink@/share" }));
-+
- #if ENABLE(DEVELOPER_MODE)
-     const char* execDirectory = g_getenv("WEBKIT_EXEC_PATH");
-     if (execDirectory) {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8511450f7d1d..ce62bd84f8e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6717,11 +6717,6 @@ with pkgs;
     graphviz = graphviz-nox;
   };
 
-  webkitgtk_6_0 = callPackage ../development/libraries/webkitgtk {
-    harfbuzz = harfbuzzFull;
-    inherit (gst_all_1) gst-plugins-base gst-plugins-bad;
-  };
-
   webkitgtk_4_1 = webkitgtk_6_0.override {
     gtk4 = gtk3;
   };
