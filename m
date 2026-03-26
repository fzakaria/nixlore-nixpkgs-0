From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] wireshark: move to by-name, modernize
Date: Thu, 26 Mar 2026 13:38:00 +0000
Message-ID: <503745.patch.56f185c0c9e7@nixpkgs.nixlore.dev>
In-Reply-To: <503745@nixpkgs.nixlore.dev>
References: <503745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503745/commits/56f185c0c9e7214761e0f30802d4196c66e1eafe
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2c491b52f7f2ddf2a32b5225632af43efd272368)
---
 .../networking/sniffers/wireshark/default.nix | 238 ------------------
 .../patches/lookup-dumpcap-in-path.patch      |  59 -----
 pkgs/by-name/wi/wireshark/package.nix         | 238 ++++++++++++++++++
 .../patches/lookup-dumpcap-in-path.patch      |  59 +++++
 pkgs/top-level/all-packages.nix               |  15 +-
 5 files changed, 301 insertions(+), 308 deletions(-)
 delete mode 100644 pkgs/applications/networking/sniffers/wireshark/default.nix
 delete mode 100644 pkgs/applications/networking/sniffers/wireshark/patches/lookup-dumpcap-in-path.patch
 create mode 100644 pkgs/by-name/wi/wireshark/package.nix
 create mode 100644 pkgs/by-name/wi/wireshark/patches/lookup-dumpcap-in-path.patch

diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
deleted file mode 100644
index 9d5a98ac5f1a..000000000000
--- a/pkgs/applications/networking/sniffers/wireshark/default.nix
+++ /dev/null
@@ -1,238 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-
-  asciidoctor,
-  bcg729,
-  bison,
-  buildPackages,
-  c-ares,
-  cmake,
-  darwinMinVersionHook,
-  fixDarwinDylibNames,
-  flex,
-  gettext,
-  glib,
-  gmp,
-  gnutls,
-  libcap,
-  libgcrypt,
-  libgpg-error,
-  libkrb5,
-  libmaxminddb,
-  libnl,
-  libopus,
-  libpcap,
-  libsmi,
-  libssh,
-  libxml2,
-  lua5_4,
-  lz4,
-  makeWrapper,
-  minizip,
-  nghttp2,
-  nghttp3,
-  ninja,
-  opencore-amr,
-  openssl,
-  pcre2,
-  perl,
-  pkg-config,
-  python3,
-  sbc,
-  snappy,
-  spandsp3,
-  speexdsp,
-  wrapGAppsHook3,
-  zlib-ng,
-  zstd,
-  brotli,
-
-  withQt ? true,
-  qt6 ? null,
-}:
-let
-  isAppBundle = withQt && stdenv.hostPlatform.isDarwin;
-in
-assert withQt -> qt6 != null;
-
-stdenv.mkDerivation rec {
-  pname = "wireshark-${if withQt then "qt" else "cli"}";
-  version = "4.6.3";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchFromGitLab {
-    repo = "wireshark";
-    owner = "wireshark";
-    rev = "v${version}";
-    hash = "sha256-DthYkAW6UYnsDLQf2h3jgJB8RZoasjREWV1NTtZv7PQ=";
-  };
-
-  patches = [
-    ./patches/lookup-dumpcap-in-path.patch
-  ];
-
-  depsBuildBuild = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-    buildPackages.stdenv.cc
-  ];
-
-  nativeBuildInputs = [
-    asciidoctor
-    bison
-    cmake
-    flex
-    makeWrapper
-    ninja
-    perl
-    pkg-config
-    python3
-  ]
-  ++ lib.optionals withQt [
-    qt6.wrapQtAppsHook
-    wrapGAppsHook3
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    fixDarwinDylibNames
-  ];
-
-  buildInputs = [
-    bcg729
-    c-ares
-    gettext
-    glib
-    gnutls
-    libgcrypt
-    libgpg-error
-    libkrb5
-    libmaxminddb
-    libopus
-    libpcap
-    libsmi
-    libssh
-    libxml2
-    lua5_4
-    lz4
-    minizip
-    nghttp2
-    nghttp3
-    opencore-amr
-    openssl
-    pcre2
-    snappy
-    spandsp3
-    speexdsp
-    zlib-ng
-    zstd
-    brotli
-  ]
-  ++ lib.optionals withQt (
-    with qt6;
-    [
-      qt5compat
-      qtbase
-      qtmultimedia
-      qtsvg
-      qttools
-    ]
-  )
-  ++ lib.optionals (withQt && stdenv.hostPlatform.isLinux) [
-    qt6.qtwayland
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libcap
-    libnl
-    sbc
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    gmp
-    # Required by Qt 6
-    (darwinMinVersionHook "12.0")
-  ];
-
-  strictDeps = true;
-
-  cmakeFlags = [
-    "-DBUILD_wireshark=${if withQt then "ON" else "OFF"}"
-    # Fix `extcap` and `plugins` paths. See https://bugs.wireshark.org/bugzilla/show_bug.cgi?id=16444
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-    "-DENABLE_APPLICATION_BUNDLE=${if isAppBundle then "ON" else "OFF"}"
-    "-DLEMON_C_COMPILER=cc"
-  ]
-  ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-    "-DHAVE_C99_VSNPRINTF_EXITCODE__TRYRUN_OUTPUT="
-    "-DHAVE_C99_VSNPRINTF_EXITCODE=0"
-  ];
-
-  # Avoid referencing -dev paths because of debug assertions.
-  env.NIX_CFLAGS_COMPILE = toString [ "-DQT_NO_DEBUG" ];
-
-  dontWrapGApps = true;
-
-  shellHook = ''
-    # to be able to run the resulting binary
-    export WIRESHARK_RUN_FROM_BUILD_DIRECTORY=1
-  '';
-
-  postPatch = ''
-    sed -i -e '1i cmake_policy(SET CMP0025 NEW)' CMakeLists.txt
-  '';
-
-  postInstall = ''
-    cmake --install . --prefix "''${!outputDev}" --component Development
-  ''
-  + lib.optionalString isAppBundle ''
-    mkdir -p $out/Applications
-    mv $out/bin/Wireshark.app $out/Applications/Wireshark.app
-
-    ln -s $out/Applications/Wireshark.app/Contents/MacOS/Wireshark $out/bin/wireshark
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    local flags=()
-    for file in $out/lib/*.dylib; do
-      flags+=(-change @rpath/"$(basename "$file")" "$file")
-    done
-
-    for file in $out/libexec/wireshark/extcap/*; do
-      if [ -L "$file" ]; then continue; fi
-      echo "$file: fixing dylib references"
-      # note that -id does nothing on binaries
-      install_name_tool -id "$file" "''${flags[@]}" "$file"
-    done
-  '';
-
-  preFixup = ''
-    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
-  # This is done to remove some binary wrappers that wrapQtApps adds in *.app directories.
-  # Copying because unfortunately pointing Wireshark (when built as an appbundle) at $out/lib instead is nontrivial.
-  postFixup = lib.optionalString isAppBundle ''
-    rm -rf $out/Applications/Wireshark.app/Contents/MacOS/extcap $out/Applications/Wireshark.app/Contents/PlugIns
-    mkdir -p $out/Applications/Wireshark.app/Contents/PlugIns
-    cp -r $out/lib/wireshark/plugins $out/Applications/Wireshark.app/Contents/PlugIns/wireshark
-    cp -r $out/libexec/wireshark/extcap $out/Applications/Wireshark.app/Contents/MacOS/extcap
-  '';
-
-  meta = {
-    description = "Powerful network protocol analyzer";
-    longDescription = ''
-      Wireshark (formerly known as "Ethereal") is a powerful network
-      protocol analyzer developed by an international team of networking
-      experts. It runs on UNIX, macOS and Windows.
-    '';
-    homepage = "https://www.wireshark.org";
-    changelog = "https://www.wireshark.org/docs/relnotes/wireshark-${version}.html";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = with lib.maintainers; [
-      bjornfor
-      fpletz
-    ];
-    mainProgram = if withQt then "wireshark" else "tshark";
-  };
-}
diff --git a/pkgs/applications/networking/sniffers/wireshark/patches/lookup-dumpcap-in-path.patch b/pkgs/applications/networking/sniffers/wireshark/patches/lookup-dumpcap-in-path.patch
deleted file mode 100644
index 5670e9b29704..000000000000
--- a/pkgs/applications/networking/sniffers/wireshark/patches/lookup-dumpcap-in-path.patch
+++ /dev/null
@@ -1,59 +0,0 @@
-From 2f0cbc740a0fe050f4de082620296c5eea18eba3 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Bj=C3=B8rn=20Forsman?= <bjorn.forsman@gmail.com>
-Date: Thu, 27 Oct 2022 20:56:07 +0200
-Subject: [PATCH] Lookup dumpcap in PATH
-
-NixOS patch: Look for dumpcap in PATH first, because there may be a
-dumpcap wrapper that we want to use instead of the default
-non-setuid dumpcap binary.
-
-Also change execv() to execvp() because we've set argv[0] to "dumpcap"
-and have to enable PATH lookup. Wireshark is not a setuid program, so
-looking in PATH is not a security issue.
-
-ORIGINALLY by Björn Forsman
-
-EDITED by teto for wireshark 3.6
-
-EDITED by esclear for wireshark 4.0
-
-EDITED by paveloom for wireshark 4.2
-
-EDITED by pabloaul for wireshark 4.4
-
-Signed-off-by: Franz Pletz <fpletz@fnordicwalking.de>
----
- capture/capture_sync.c | 13 ++++++++++---
- 1 file changed, 10 insertions(+), 3 deletions(-)
-
-diff --git a/capture/capture_sync.c b/capture/capture_sync.c
-index 946dc810db..ef0b6e12cd 100644
---- a/capture/capture_sync.c
-+++ b/capture/capture_sync.c
-@@ -243,8 +243,15 @@ init_pipe_args(int *argc) {
-     char *exename;
-     char **argv;
- 
--    /* Find the absolute path of the dumpcap executable. */
--    exename = get_executable_path("dumpcap");
-+    /* NixOS patch: Look for dumpcap in PATH first, because there may be a
-+     * dumpcap wrapper that we want to use instead of the default
-+     * non-setuid dumpcap binary. */
-+    if (system("command -v dumpcap >/dev/null") == 0) {
-+        exename = ws_strdup_printf("dumpcap");
-+    } else {
-+        /* Use dumpcap from the package. */
-+        exename = get_executable_path("dumpcap");
-+    }
-     if (exename == NULL) {
-         return NULL;
-     }
-@@ -596,7 +603,7 @@ sync_pipe_open_command(char **argv, int *data_read_fd,
-         snprintf(sync_id, ARGV_NUMBER_LEN, "%d", sync_pipe[PIPE_WRITE]);
-         argv = sync_pipe_add_arg(argv, &argc, sync_id);
- #endif
--        execv(argv[0], argv);
-+        execvp(argv[0], argv);
-         sync_pipe_write_int_msg(sync_pipe[PIPE_WRITE], SP_EXEC_FAILED, errno);
- 
-         /* Exit with "_exit()", so that we don't close the connection
\ No newline at end of file
diff --git a/pkgs/by-name/wi/wireshark/package.nix b/pkgs/by-name/wi/wireshark/package.nix
new file mode 100644
index 000000000000..5293c378af7e
--- /dev/null
+++ b/pkgs/by-name/wi/wireshark/package.nix
@@ -0,0 +1,238 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+
+  asciidoctor,
+  bcg729,
+  bison,
+  buildPackages,
+  c-ares,
+  cmake,
+  darwinMinVersionHook,
+  fixDarwinDylibNames,
+  flex,
+  gettext,
+  glib,
+  gmp,
+  gnutls,
+  libcap,
+  libgcrypt,
+  libgpg-error,
+  libkrb5,
+  libmaxminddb,
+  libnl,
+  libopus,
+  libpcap,
+  libsmi,
+  libssh,
+  libxml2,
+  lua5_4,
+  lz4,
+  makeWrapper,
+  minizip,
+  nghttp2,
+  nghttp3,
+  ninja,
+  opencore-amr,
+  openssl,
+  pcre2,
+  perl,
+  pkg-config,
+  python3,
+  sbc,
+  snappy,
+  spandsp3,
+  speexdsp,
+  wrapGAppsHook3,
+  zlib-ng,
+  zstd,
+  brotli,
+
+  withQt ? true,
+  qt6,
+  libpcap' ? libpcap.override { withBluez = stdenv.hostPlatform.isLinux; },
+}:
+let
+  isAppBundle = withQt && stdenv.hostPlatform.isDarwin;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wireshark-${if withQt then "qt" else "cli"}";
+  version = "4.6.3";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitLab {
+    repo = "wireshark";
+    owner = "wireshark";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DthYkAW6UYnsDLQf2h3jgJB8RZoasjREWV1NTtZv7PQ=";
+  };
+
+  patches = [
+    ./patches/lookup-dumpcap-in-path.patch
+  ];
+
+  depsBuildBuild = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+    buildPackages.stdenv.cc
+  ];
+
+  nativeBuildInputs = [
+    asciidoctor
+    bison
+    cmake
+    flex
+    makeWrapper
+    ninja
+    perl
+    pkg-config
+    python3
+  ]
+  ++ lib.optionals withQt [
+    qt6.wrapQtAppsHook
+    wrapGAppsHook3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    fixDarwinDylibNames
+  ];
+
+  buildInputs = [
+    bcg729
+    c-ares
+    gettext
+    glib
+    gnutls
+    libgcrypt
+    libgpg-error
+    libkrb5
+    libmaxminddb
+    libopus
+    libpcap'
+    libsmi
+    libssh
+    libxml2
+    lua5_4
+    lz4
+    minizip
+    nghttp2
+    nghttp3
+    opencore-amr
+    openssl
+    pcre2
+    snappy
+    spandsp3
+    speexdsp
+    zlib-ng
+    zstd
+    brotli
+  ]
+  ++ lib.optionals withQt (
+    with qt6;
+    [
+      qt5compat
+      qtbase
+      qtmultimedia
+      qtsvg
+      qttools
+    ]
+  )
+  ++ lib.optionals (withQt && stdenv.hostPlatform.isLinux) [
+    qt6.qtwayland
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libcap
+    libnl
+    sbc
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    gmp
+    # Required by Qt 6
+    (darwinMinVersionHook "12.0")
+  ];
+
+  strictDeps = true;
+
+  cmakeFlags = [
+    "-DBUILD_wireshark=${if withQt then "ON" else "OFF"}"
+    # Fix `extcap` and `plugins` paths. See https://bugs.wireshark.org/bugzilla/show_bug.cgi?id=16444
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DENABLE_APPLICATION_BUNDLE=${if isAppBundle then "ON" else "OFF"}"
+    "-DLEMON_C_COMPILER=cc"
+  ]
+  ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+    "-DHAVE_C99_VSNPRINTF_EXITCODE__TRYRUN_OUTPUT="
+    "-DHAVE_C99_VSNPRINTF_EXITCODE=0"
+  ];
+
+  # Avoid referencing -dev paths because of debug assertions.
+  env.NIX_CFLAGS_COMPILE = toString [ "-DQT_NO_DEBUG" ];
+
+  dontWrapGApps = true;
+
+  shellHook = ''
+    # to be able to run the resulting binary
+    export WIRESHARK_RUN_FROM_BUILD_DIRECTORY=1
+  '';
+
+  postPatch = ''
+    sed -i -e '1i cmake_policy(SET CMP0025 NEW)' CMakeLists.txt
+  '';
+
+  postInstall = ''
+    cmake --install . --prefix "''${!outputDev}" --component Development
+  ''
+  + lib.optionalString isAppBundle ''
+    mkdir -p $out/Applications
+    mv $out/bin/Wireshark.app $out/Applications/Wireshark.app
+
+    ln -s $out/Applications/Wireshark.app/Contents/MacOS/Wireshark $out/bin/wireshark
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    local flags=()
+    for file in $out/lib/*.dylib; do
+      flags+=(-change @rpath/"$(basename "$file")" "$file")
+    done
+
+    for file in $out/libexec/wireshark/extcap/*; do
+      if [ -L "$file" ]; then continue; fi
+      echo "$file: fixing dylib references"
+      # note that -id does nothing on binaries
+      install_name_tool -id "$file" "''${flags[@]}" "$file"
+    done
+  '';
+
+  preFixup = ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  # This is done to remove some binary wrappers that wrapQtApps adds in *.app directories.
+  # Copying because unfortunately pointing Wireshark (when built as an appbundle) at $out/lib instead is nontrivial.
+  postFixup = lib.optionalString isAppBundle ''
+    rm -rf $out/Applications/Wireshark.app/Contents/MacOS/extcap $out/Applications/Wireshark.app/Contents/PlugIns
+    mkdir -p $out/Applications/Wireshark.app/Contents/PlugIns
+    cp -r $out/lib/wireshark/plugins $out/Applications/Wireshark.app/Contents/PlugIns/wireshark
+    cp -r $out/libexec/wireshark/extcap $out/Applications/Wireshark.app/Contents/MacOS/extcap
+  '';
+
+  meta = {
+    description = "Powerful network protocol analyzer";
+    longDescription = ''
+      Wireshark (formerly known as "Ethereal") is a powerful network
+      protocol analyzer developed by an international team of networking
+      experts. It runs on UNIX, macOS and Windows.
+    '';
+    homepage = "https://www.wireshark.org";
+    changelog = "https://www.wireshark.org/docs/relnotes/wireshark-${finalAttrs.src.tag}.html";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [
+      bjornfor
+      fpletz
+    ];
+    mainProgram = if withQt then "wireshark" else "tshark";
+  };
+})
diff --git a/pkgs/by-name/wi/wireshark/patches/lookup-dumpcap-in-path.patch b/pkgs/by-name/wi/wireshark/patches/lookup-dumpcap-in-path.patch
new file mode 100644
index 000000000000..5670e9b29704
--- /dev/null
+++ b/pkgs/by-name/wi/wireshark/patches/lookup-dumpcap-in-path.patch
@@ -0,0 +1,59 @@
+From 2f0cbc740a0fe050f4de082620296c5eea18eba3 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Bj=C3=B8rn=20Forsman?= <bjorn.forsman@gmail.com>
+Date: Thu, 27 Oct 2022 20:56:07 +0200
+Subject: [PATCH] Lookup dumpcap in PATH
+
+NixOS patch: Look for dumpcap in PATH first, because there may be a
+dumpcap wrapper that we want to use instead of the default
+non-setuid dumpcap binary.
+
+Also change execv() to execvp() because we've set argv[0] to "dumpcap"
+and have to enable PATH lookup. Wireshark is not a setuid program, so
+looking in PATH is not a security issue.
+
+ORIGINALLY by Björn Forsman
+
+EDITED by teto for wireshark 3.6
+
+EDITED by esclear for wireshark 4.0
+
+EDITED by paveloom for wireshark 4.2
+
+EDITED by pabloaul for wireshark 4.4
+
+Signed-off-by: Franz Pletz <fpletz@fnordicwalking.de>
+---
+ capture/capture_sync.c | 13 ++++++++++---
+ 1 file changed, 10 insertions(+), 3 deletions(-)
+
+diff --git a/capture/capture_sync.c b/capture/capture_sync.c
+index 946dc810db..ef0b6e12cd 100644
+--- a/capture/capture_sync.c
++++ b/capture/capture_sync.c
+@@ -243,8 +243,15 @@ init_pipe_args(int *argc) {
+     char *exename;
+     char **argv;
+ 
+-    /* Find the absolute path of the dumpcap executable. */
+-    exename = get_executable_path("dumpcap");
++    /* NixOS patch: Look for dumpcap in PATH first, because there may be a
++     * dumpcap wrapper that we want to use instead of the default
++     * non-setuid dumpcap binary. */
++    if (system("command -v dumpcap >/dev/null") == 0) {
++        exename = ws_strdup_printf("dumpcap");
++    } else {
++        /* Use dumpcap from the package. */
++        exename = get_executable_path("dumpcap");
++    }
+     if (exename == NULL) {
+         return NULL;
+     }
+@@ -596,7 +603,7 @@ sync_pipe_open_command(char **argv, int *data_read_fd,
+         snprintf(sync_id, ARGV_NUMBER_LEN, "%d", sync_pipe[PIPE_WRITE]);
+         argv = sync_pipe_add_arg(argv, &argc, sync_id);
+ #endif
+-        execv(argv[0], argv);
++        execvp(argv[0], argv);
+         sync_pipe_write_int_msg(sync_pipe[PIPE_WRITE], SP_EXEC_FAILED, errno);
+ 
+         /* Exit with "_exit()", so that we don't close the connection
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ccdb9b0ca7b..48f091c64f70 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10981,20 +10981,13 @@ with pkgs;
     fftw = fftwSinglePrec;
   };
 
-  welle-io = qt6Packages.callPackage ../applications/radio/welle-io { };
-
-  wireshark = qt6Packages.callPackage ../applications/networking/sniffers/wireshark {
-    libpcap = libpcap.override { withBluez = stdenv.hostPlatform.isLinux; };
-  };
-  wireshark-qt = wireshark;
-
   qtwirediff = qt6Packages.callPackage ../applications/networking/sniffers/qtwirediff { };
 
+  welle-io = qt6Packages.callPackage ../applications/radio/welle-io { };
+
   tshark = wireshark-cli;
-  wireshark-cli = wireshark.override {
-    withQt = false;
-    libpcap = libpcap.override { withBluez = stdenv.hostPlatform.isLinux; };
-  };
+  wireshark-cli = wireshark.override { withQt = false; };
+  wireshark-qt = wireshark;
 
   buildMozillaMach =
     opts: callPackage (import ../build-support/build-mozilla-mach/default.nix opts) { };
