From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cutter, rizin: migrate to by-name
Date: Sat, 09 May 2026 14:43:35 +0000
Message-ID: <518409.patch.ca4d3165a5e6@nixpkgs.nixlore.dev>
In-Reply-To: <518409@nixpkgs.nixlore.dev>
References: <518409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518409/commits/ca4d3165a5e652dd8409e9891616facbebb35541
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cutter/package.nix            | 103 +++++++++++
 pkgs/by-name/cu/cutter/wrapper.nix            |  43 +++++
 pkgs/by-name/ri/rizin/jsdec.nix               |  62 +++++++
 .../ri/rizin/librz-wrapper-support.patch      |  13 ++
 pkgs/by-name/ri/rizin/package.nix             | 162 ++++++++++++++++++
 pkgs/by-name/ri/rizin/rz-ghidra.nix           |  61 +++++++
 pkgs/by-name/ri/rizin/sigdb.nix               |  37 ++++
 pkgs/by-name/ri/rizin/wrapper.nix             |  43 +++++
 .../tools/analysis/rizin/cutter.nix           | 109 ------------
 .../tools/analysis/rizin/default.nix          | 162 ------------------
 .../tools/analysis/rizin/jsdec.nix            |  62 -------
 .../rizin/librz-wrapper-support.patch         |  13 --
 .../tools/analysis/rizin/rz-ghidra.nix        |  63 -------
 .../tools/analysis/rizin/sigdb.nix            |  37 ----
 .../tools/analysis/rizin/wrapper.nix          |  43 -----
 pkgs/top-level/all-packages.nix               |   4 -
 16 files changed, 524 insertions(+), 493 deletions(-)
 create mode 100644 pkgs/by-name/cu/cutter/package.nix
 create mode 100644 pkgs/by-name/cu/cutter/wrapper.nix
 create mode 100644 pkgs/by-name/ri/rizin/jsdec.nix
 create mode 100644 pkgs/by-name/ri/rizin/librz-wrapper-support.patch
 create mode 100644 pkgs/by-name/ri/rizin/package.nix
 create mode 100644 pkgs/by-name/ri/rizin/rz-ghidra.nix
 create mode 100644 pkgs/by-name/ri/rizin/sigdb.nix
 create mode 100644 pkgs/by-name/ri/rizin/wrapper.nix
 delete mode 100644 pkgs/development/tools/analysis/rizin/cutter.nix
 delete mode 100644 pkgs/development/tools/analysis/rizin/default.nix
 delete mode 100644 pkgs/development/tools/analysis/rizin/jsdec.nix
 delete mode 100644 pkgs/development/tools/analysis/rizin/librz-wrapper-support.patch
 delete mode 100644 pkgs/development/tools/analysis/rizin/rz-ghidra.nix
 delete mode 100644 pkgs/development/tools/analysis/rizin/sigdb.nix
 delete mode 100644 pkgs/development/tools/analysis/rizin/wrapper.nix

diff --git a/pkgs/by-name/cu/cutter/package.nix b/pkgs/by-name/cu/cutter/package.nix
new file mode 100644
index 000000000000..3da5d1f86b02
--- /dev/null
+++ b/pkgs/by-name/cu/cutter/package.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchpatch2,
+  stdenv,
+  # for passthru.plugins
+  pkgs,
+  # nativeBuildInputs
+  cmake,
+  pkg-config,
+  # Qt
+  qt6,
+  # buildInputs
+  graphviz,
+  python3,
+  rizin,
+}:
+
+let
+  cutter = stdenv.mkDerivation rec {
+    pname = "cutter";
+    version = "2.4.1";
+
+    src = fetchFromGitHub {
+      owner = "rizinorg";
+      repo = "cutter";
+      rev = "v${version}";
+      hash = "sha256-fNOznaFzWJ4Dve9U1+E4xPaznnyxae2jHNaBCdJzDyQ=";
+      fetchSubmodules = true;
+    };
+
+    patches = [
+      (fetchpatch2 {
+        name = "fix-shiboken6-type-index-case.patch";
+        url = "https://github.com/rizinorg/cutter/commit/07fea9c772dc573588dc2e5771f0740ee1883738.patch?full_index=1";
+        hash = "sha256-/C/s+Ui5F7MCxbzbChQ5Tv/oUHUQxXmk9xOnNI80xwQ=";
+      })
+    ];
+
+    nativeBuildInputs = [
+      cmake
+      pkg-config
+      python3
+      qt6.wrapQtAppsHook
+    ];
+
+    propagatedBuildInputs = [
+      python3.pkgs.pyside6
+    ];
+
+    buildInputs = [
+      graphviz
+      python3
+      qt6.qt5compat
+      qt6.qtbase
+      qt6.qtsvg
+      qt6.qttools
+      qt6.qtwebengine
+      rizin
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      qt6.qtwayland
+    ];
+
+    cmakeFlags = [
+      "-DCUTTER_USE_BUNDLED_RIZIN=OFF"
+      "-DCUTTER_ENABLE_PYTHON=ON"
+      "-DCUTTER_ENABLE_PYTHON_BINDINGS=ON"
+      "-DCUTTER_ENABLE_GRAPHVIZ=ON"
+      "-DCUTTER_QT6=ON"
+    ];
+
+    preBuild = ''
+      qtWrapperArgs+=(--prefix PYTHONPATH : "$PYTHONPATH")
+    '';
+
+    passthru = rec {
+      plugins = rizin.plugins // {
+        rz-ghidra = rizin.plugins.rz-ghidra.override {
+          inherit cutter qt6;
+          enableCutterPlugin = true;
+        };
+      };
+      withPlugins =
+        filter:
+        pkgs.callPackage ./wrapper.nix {
+          inherit rizin cutter;
+          isCutter = true;
+          plugins = filter plugins;
+        };
+    };
+
+    meta = {
+      description = "Free and Open Source Reverse Engineering Platform powered by rizin";
+      homepage = src.meta.homepage;
+      license = lib.licenses.gpl3;
+      mainProgram = "cutter";
+      maintainers = with lib.maintainers; [ mic92 ];
+      inherit (rizin.meta) platforms;
+    };
+  };
+in
+cutter
diff --git a/pkgs/by-name/cu/cutter/wrapper.nix b/pkgs/by-name/cu/cutter/wrapper.nix
new file mode 100644
index 000000000000..17a910cb9152
--- /dev/null
+++ b/pkgs/by-name/cu/cutter/wrapper.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  makeWrapper,
+  symlinkJoin,
+  plugins,
+  rizin,
+  isCutter ? false,
+  cutter,
+}:
+
+let
+  unwrapped = if isCutter then cutter else rizin;
+in
+symlinkJoin {
+  name = "${unwrapped.pname}-with-plugins-${unwrapped.version}";
+
+  # NIX_RZ_PREFIX only changes where *Rizin* locates files (plugins,
+  # themes, etc). But we must change it even for wrapping Cutter, because
+  # Cutter plugins often have associated Rizin plugins. This means that
+  # $out (which NIX_RZ_PREFIX will be set to) must always contain Rizin
+  # files, even if we only wrap Cutter - so for Cutter, include Rizin to
+  # symlinkJoin paths.
+  paths = [ unwrapped ] ++ lib.optional isCutter rizin ++ plugins;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  passthru = {
+    inherit unwrapped;
+  };
+
+  postBuild = ''
+    rm $out/bin/*
+    wrapperArgs=(--set NIX_RZ_PREFIX $out${lib.optionalString isCutter " --prefix XDG_DATA_DIRS : $out/share"})
+    for binary in $(ls ${unwrapped}/bin); do
+      makeWrapper ${unwrapped}/bin/$binary $out/bin/$binary "''${wrapperArgs[@]}"
+    done
+  '';
+
+  meta = unwrapped.meta // {
+    # prefer wrapped over unwrapped
+    priority = (unwrapped.meta.priority or lib.meta.defaultPriority) - 1;
+  };
+}
diff --git a/pkgs/by-name/ri/rizin/jsdec.nix b/pkgs/by-name/ri/rizin/jsdec.nix
new file mode 100644
index 000000000000..728d0b2a36a5
--- /dev/null
+++ b/pkgs/by-name/ri/rizin/jsdec.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  pkg-config,
+  ninja,
+  rizin,
+  openssl,
+}:
+
+let
+  version = "0.8.0";
+
+  libquickjs = fetchFromGitHub {
+    owner = "quickjs-ng";
+    repo = "quickjs";
+    tag = "v${version}";
+    hash = "sha256-o0Cpy+20EqNdNENaYlasJcKIGU7W4RYBcTMsQwFTUNc=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jsdec";
+  version = version;
+
+  src = fetchFromGitHub {
+    owner = "rizinorg";
+    repo = "jsdec";
+    rev = "v${version}";
+    hash = "sha256-Xc8FMKSGdjrp288u49R6YC0xiynwHeoZe2P/UqnfsFU=";
+  };
+
+  postUnpack = ''
+    cp -r --no-preserve=mode ${libquickjs} $sourceRoot/subprojects/libquickjs
+  '';
+
+  postPatch = ''
+    cp subprojects/packagefiles/libquickjs/* subprojects/libquickjs
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+  buildInputs = [
+    openssl
+    rizin
+  ];
+
+  meta = {
+    description = "Simple decompiler for Rizin";
+    homepage = finalAttrs.src.meta.homepage;
+    changelog = "${finalAttrs.src.meta.homepage}/releases/tag/${finalAttrs.src.rev}";
+    license = with lib.licenses; [
+      asl20
+      bsd3
+      mit
+    ];
+    maintainers = with lib.maintainers; [ chayleaf ];
+  };
+})
diff --git a/pkgs/by-name/ri/rizin/librz-wrapper-support.patch b/pkgs/by-name/ri/rizin/librz-wrapper-support.patch
new file mode 100644
index 000000000000..23df0d22c69a
--- /dev/null
+++ b/pkgs/by-name/ri/rizin/librz-wrapper-support.patch
@@ -0,0 +1,13 @@
+diff --git a/librz/util/path.c b/librz/util/path.c
+index 8ea3d67..f4a8918 100644
+--- a/librz/util/path.c
++++ b/librz/util/path.c
+@@ -35,6 +35,8 @@ static void fini_portable_prefix(void) {
+ }
+ 
+ static char *set_portable_prefix(void) {
++	return rz_sys_getenv("NIX_RZ_PREFIX");
++
+ 	char *pid_to_path = rz_sys_pid_to_path(rz_sys_getpid());
+ 	if (!pid_to_path) {
+ 		return NULL;
diff --git a/pkgs/by-name/ri/rizin/package.nix b/pkgs/by-name/ri/rizin/package.nix
new file mode 100644
index 000000000000..d53e1b5870ac
--- /dev/null
+++ b/pkgs/by-name/ri/rizin/package.nix
@@ -0,0 +1,162 @@
+{
+  lib,
+  pkgs, # for passthru.plugins
+  stdenv,
+  fetchurl,
+  pkg-config,
+  libusb-compat-0_1,
+  readline,
+  libewf,
+  perl,
+  pcre2,
+  zlib,
+  openssl,
+  file,
+  libmspack,
+  libzip,
+  lz4,
+  xxhash,
+  xz,
+  meson,
+  python3,
+  cmake,
+  ninja,
+  capstone,
+  tree-sitter,
+  zstd,
+  binutils,
+}:
+
+let
+  rizin = stdenv.mkDerivation rec {
+    pname = "rizin";
+    version = "0.8.2";
+
+    src = fetchurl {
+      url = "https://github.com/rizinorg/rizin/releases/download/v${version}/rizin-src-v${version}.tar.xz";
+      hash = "sha256-FjDKUrroby/zfrIgaZ/IL5UbWxgIDt+j9Q3TalJsLZU=";
+    };
+
+    mesonFlags = [
+      "-Duse_sys_capstone=enabled"
+      "-Duse_sys_magic=enabled"
+      "-Duse_sys_libzip=enabled"
+      "-Duse_sys_zlib=enabled"
+      "-Duse_sys_lz4=enabled"
+      "-Duse_sys_libzstd=enabled"
+      "-Duse_sys_lzma=enabled"
+      "-Duse_sys_xxhash=enabled"
+      "-Duse_sys_openssl=enabled"
+      "-Duse_sys_libmspack=enabled"
+      "-Duse_sys_tree_sitter=enabled"
+      "-Duse_sys_pcre2=enabled"
+      # this is needed for wrapping (adding plugins) to work
+      "-Dportable=true"
+    ];
+
+    patches = [
+      # Normally, Rizin only looks for files in the install prefix. With
+      # portable=true, it instead looks for files in relation to the parent
+      # of the directory of the binary file specified in /proc/self/exe,
+      # caching it. This patch replaces the entire logic to only look at
+      # the env var NIX_RZ_PREFIX
+      ./librz-wrapper-support.patch
+    ];
+
+    nativeBuildInputs = [
+      pkg-config
+      meson
+      (python3.withPackages (
+        pp: with pp; [
+          pyyaml
+        ]
+      ))
+      ninja
+      cmake
+    ];
+
+    # meson's find_library seems to not use our compiler wrapper if static parameter
+    # is either true/false... We work around by also providing LIBRARY_PATH
+    preConfigure = ''
+      LIBRARY_PATH=""
+      for b in ${toString (map lib.getLib buildInputs)}; do
+        if [[ -d "$b/lib" ]]; then
+          LIBRARY_PATH="$b/lib''${LIBRARY_PATH:+:}$LIBRARY_PATH"
+        fi
+      done
+      export LIBRARY_PATH
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace binrz/rizin/macos_sign.sh \
+        --replace 'codesign' '# codesign'
+    '';
+
+    buildInputs = [
+      file
+      libzip
+      capstone
+      readline
+      libusb-compat-0_1
+      libewf
+      pcre2
+      perl
+      zlib
+      lz4
+      openssl
+      libmspack
+      tree-sitter
+      xxhash
+      xz
+      zstd
+      binutils
+    ];
+
+    postPatch = ''
+      # find_installation without arguments uses Meson’s Python interpreter,
+      # which does not have any extra modules.
+      # https://github.com/mesonbuild/meson/pull/9904
+      substituteInPlace meson.build \
+        --replace "import('python').find_installation()" "find_program('python3')"
+
+      substituteInPlace \
+        librz/arch/p/asm/asm_x86_as.c \
+        librz/arch/p/asm/asm_ppc_as.c \
+        --replace '"as"' '"${binutils}/bin/as"'
+    '';
+
+    passthru = rec {
+      plugins = {
+        jsdec = pkgs.callPackage ./jsdec.nix {
+          inherit rizin openssl;
+        };
+        rz-ghidra = pkgs.callPackage ./rz-ghidra.nix {
+          inherit rizin openssl;
+          enableCutterPlugin = false;
+        };
+        # sigdb isn't a real plugin, but it's separated from the main rizin
+        # derivation so that only those who need it will download it
+        sigdb = pkgs.callPackage ./sigdb.nix { };
+      };
+      withPlugins =
+        filter:
+        pkgs.callPackage ./wrapper.nix {
+          inherit rizin;
+          plugins = filter plugins;
+        };
+    };
+
+    meta = {
+      description = "UNIX-like reverse engineering framework and command-line toolset";
+      homepage = "https://rizin.re/";
+      license = lib.licenses.gpl3Plus;
+      mainProgram = "rizin";
+      maintainers = with lib.maintainers; [
+        raskin
+        makefu
+        mic92
+      ];
+      platforms = with lib.platforms; unix;
+    };
+  };
+in
+rizin
diff --git a/pkgs/by-name/ri/rizin/rz-ghidra.nix b/pkgs/by-name/ri/rizin/rz-ghidra.nix
new file mode 100644
index 000000000000..b37b81838643
--- /dev/null
+++ b/pkgs/by-name/ri/rizin/rz-ghidra.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  # buildInputs
+  rizin,
+  openssl,
+  pugixml,
+  # optional buildInputs
+  enableCutterPlugin ? true,
+  cutter,
+  qt6,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rz-ghidra";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "rizinorg";
+    repo = "rz-ghidra";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-uI0EnuHAuyrXYKDijh5Tg/WcQ/5yyZnW3d5MMHZxnqA=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    openssl
+    pugixml
+    rizin
+  ]
+  ++ lib.optionals enableCutterPlugin [
+    cutter
+    qt6.qt5compat
+    qt6.qtbase
+    qt6.qtsvg
+  ];
+
+  dontWrapQtApps = true;
+
+  cmakeFlags = [
+    "-DUSE_SYSTEM_PUGIXML=ON"
+  ]
+  ++ lib.optionals enableCutterPlugin [
+    "-DBUILD_CUTTER_PLUGIN=ON"
+    "-DCUTTER_INSTALL_PLUGDIR=share/rizin/cutter/plugins/native"
+  ];
+
+  meta = {
+    # errors out with undefined symbols from Cutter
+    broken = enableCutterPlugin && stdenv.hostPlatform.isDarwin;
+    description = "Deep ghidra decompiler and sleigh disassembler integration for rizin";
+    homepage = finalAttrs.src.meta.homepage;
+    changelog = "${finalAttrs.src.meta.homepage}/releases/tag/${finalAttrs.src.rev}";
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ chayleaf ];
+    inherit (rizin.meta) platforms;
+  };
+})
diff --git a/pkgs/by-name/ri/rizin/sigdb.nix b/pkgs/by-name/ri/rizin/sigdb.nix
new file mode 100644
index 000000000000..5bbe6685ca8b
--- /dev/null
+++ b/pkgs/by-name/ri/rizin/sigdb.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "rizin-sigdb";
+  version = "unstable-2023-08-23";
+
+  src = fetchFromGitHub {
+    owner = "rizinorg";
+    # sigdb-source: source files (.pat and etc), around 2.5gb total
+    # sigdb: built and deflated .sig files, around 50mb total
+    repo = "sigdb";
+    rev = "4addbed50cd3b50eeef5a41d72533d079ebbfbf8";
+    hash = "sha256-Fy92MTuLswEgQ/XEUExqdU1Z4a5MP2Ahzi/gGxd5BtA=";
+  };
+
+  buildPhase = ''
+    mkdir installdir
+    cp -r elf pe installdir
+    .scripts/verify-sigs-install.sh
+  '';
+
+  installPhase = ''
+    mkdir -p $out/share/rizin
+    mv installdir $out/share/rizin/sigdb
+  '';
+
+  meta = {
+    description = "Rizin FLIRT Signature Database";
+    homepage = src.meta.homepage;
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ chayleaf ];
+  };
+}
diff --git a/pkgs/by-name/ri/rizin/wrapper.nix b/pkgs/by-name/ri/rizin/wrapper.nix
new file mode 100644
index 000000000000..17a910cb9152
--- /dev/null
+++ b/pkgs/by-name/ri/rizin/wrapper.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  makeWrapper,
+  symlinkJoin,
+  plugins,
+  rizin,
+  isCutter ? false,
+  cutter,
+}:
+
+let
+  unwrapped = if isCutter then cutter else rizin;
+in
+symlinkJoin {
+  name = "${unwrapped.pname}-with-plugins-${unwrapped.version}";
+
+  # NIX_RZ_PREFIX only changes where *Rizin* locates files (plugins,
+  # themes, etc). But we must change it even for wrapping Cutter, because
+  # Cutter plugins often have associated Rizin plugins. This means that
+  # $out (which NIX_RZ_PREFIX will be set to) must always contain Rizin
+  # files, even if we only wrap Cutter - so for Cutter, include Rizin to
+  # symlinkJoin paths.
+  paths = [ unwrapped ] ++ lib.optional isCutter rizin ++ plugins;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  passthru = {
+    inherit unwrapped;
+  };
+
+  postBuild = ''
+    rm $out/bin/*
+    wrapperArgs=(--set NIX_RZ_PREFIX $out${lib.optionalString isCutter " --prefix XDG_DATA_DIRS : $out/share"})
+    for binary in $(ls ${unwrapped}/bin); do
+      makeWrapper ${unwrapped}/bin/$binary $out/bin/$binary "''${wrapperArgs[@]}"
+    done
+  '';
+
+  meta = unwrapped.meta // {
+    # prefer wrapped over unwrapped
+    priority = (unwrapped.meta.priority or lib.meta.defaultPriority) - 1;
+  };
+}
diff --git a/pkgs/development/tools/analysis/rizin/cutter.nix b/pkgs/development/tools/analysis/rizin/cutter.nix
deleted file mode 100644
index 448ff92f6288..000000000000
--- a/pkgs/development/tools/analysis/rizin/cutter.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  fetchpatch2,
-  stdenv,
-  # for passthru.plugins
-  pkgs,
-  # nativeBuildInputs
-  cmake,
-  pkg-config,
-  wrapQtAppsHook,
-  # Qt
-  qt5compat,
-  qtbase,
-  qtwayland,
-  qtsvg,
-  qttools,
-  qtwebengine,
-  # buildInputs
-  graphviz,
-  python3,
-  rizin,
-}:
-
-let
-  cutter = stdenv.mkDerivation rec {
-    pname = "cutter";
-    version = "2.4.1";
-
-    src = fetchFromGitHub {
-      owner = "rizinorg";
-      repo = "cutter";
-      rev = "v${version}";
-      hash = "sha256-fNOznaFzWJ4Dve9U1+E4xPaznnyxae2jHNaBCdJzDyQ=";
-      fetchSubmodules = true;
-    };
-
-    patches = [
-      (fetchpatch2 {
-        name = "fix-shiboken6-type-index-case.patch";
-        url = "https://github.com/rizinorg/cutter/commit/07fea9c772dc573588dc2e5771f0740ee1883738.patch?full_index=1";
-        hash = "sha256-/C/s+Ui5F7MCxbzbChQ5Tv/oUHUQxXmk9xOnNI80xwQ=";
-      })
-    ];
-
-    nativeBuildInputs = [
-      cmake
-      pkg-config
-      python3
-      wrapQtAppsHook
-    ];
-
-    propagatedBuildInputs = [
-      python3.pkgs.pyside6
-    ];
-
-    buildInputs = [
-      graphviz
-      python3
-      qt5compat
-      qtbase
-      qtsvg
-      qttools
-      qtwebengine
-      rizin
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      qtwayland
-    ];
-
-    cmakeFlags = [
-      "-DCUTTER_USE_BUNDLED_RIZIN=OFF"
-      "-DCUTTER_ENABLE_PYTHON=ON"
-      "-DCUTTER_ENABLE_PYTHON_BINDINGS=ON"
-      "-DCUTTER_ENABLE_GRAPHVIZ=ON"
-      "-DCUTTER_QT6=ON"
-    ];
-
-    preBuild = ''
-      qtWrapperArgs+=(--prefix PYTHONPATH : "$PYTHONPATH")
-    '';
-
-    passthru = rec {
-      plugins = rizin.plugins // {
-        rz-ghidra = rizin.plugins.rz-ghidra.override {
-          inherit cutter qtbase qtsvg;
-          enableCutterPlugin = true;
-        };
-      };
-      withPlugins =
-        filter:
-        pkgs.callPackage ./wrapper.nix {
-          inherit rizin cutter;
-          isCutter = true;
-          plugins = filter plugins;
-        };
-    };
-
-    meta = {
-      description = "Free and Open Source Reverse Engineering Platform powered by rizin";
-      homepage = src.meta.homepage;
-      license = lib.licenses.gpl3;
-      mainProgram = "cutter";
-      maintainers = with lib.maintainers; [ mic92 ];
-      inherit (rizin.meta) platforms;
-    };
-  };
-in
-cutter
diff --git a/pkgs/development/tools/analysis/rizin/default.nix b/pkgs/development/tools/analysis/rizin/default.nix
deleted file mode 100644
index 40b564e4dd68..000000000000
--- a/pkgs/development/tools/analysis/rizin/default.nix
+++ /dev/null
@@ -1,162 +0,0 @@
-{
-  lib,
-  pkgs, # for passthru.plugins
-  stdenv,
-  fetchurl,
-  pkg-config,
-  libusb-compat-0_1,
-  readline,
-  libewf,
-  perl,
-  pcre2,
-  zlib,
-  openssl,
-  file,
-  libmspack,
-  libzip,
-  lz4,
-  xxhash,
-  xz,
-  meson,
-  python3,
-  cmake,
-  ninja,
-  capstone,
-  tree-sitter,
-  zstd,
-  binutils,
-}:
-
-let
-  rizin = stdenv.mkDerivation rec {
-    pname = "rizin";
-    version = "0.8.2";
-
-    src = fetchurl {
-      url = "https://github.com/rizinorg/rizin/releases/download/v${version}/rizin-src-v${version}.tar.xz";
-      hash = "sha256-FjDKUrroby/zfrIgaZ/IL5UbWxgIDt+j9Q3TalJsLZU=";
-    };
-
-    mesonFlags = [
-      "-Duse_sys_capstone=enabled"
-      "-Duse_sys_magic=enabled"
-      "-Duse_sys_libzip=enabled"
-      "-Duse_sys_zlib=enabled"
-      "-Duse_sys_lz4=enabled"
-      "-Duse_sys_libzstd=enabled"
-      "-Duse_sys_lzma=enabled"
-      "-Duse_sys_xxhash=enabled"
-      "-Duse_sys_openssl=enabled"
-      "-Duse_sys_libmspack=enabled"
-      "-Duse_sys_tree_sitter=enabled"
-      "-Duse_sys_pcre2=enabled"
-      # this is needed for wrapping (adding plugins) to work
-      "-Dportable=true"
-    ];
-
-    patches = [
-      # Normally, Rizin only looks for files in the install prefix. With
-      # portable=true, it instead looks for files in relation to the parent
-      # of the directory of the binary file specified in /proc/self/exe,
-      # caching it. This patch replaces the entire logic to only look at
-      # the env var NIX_RZ_PREFIX
-      ./librz-wrapper-support.patch
-    ];
-
-    nativeBuildInputs = [
-      pkg-config
-      meson
-      (python3.withPackages (
-        pp: with pp; [
-          pyyaml
-        ]
-      ))
-      ninja
-      cmake
-    ];
-
-    # meson's find_library seems to not use our compiler wrapper if static parameter
-    # is either true/false... We work around by also providing LIBRARY_PATH
-    preConfigure = ''
-      LIBRARY_PATH=""
-      for b in ${toString (map lib.getLib buildInputs)}; do
-        if [[ -d "$b/lib" ]]; then
-          LIBRARY_PATH="$b/lib''${LIBRARY_PATH:+:}$LIBRARY_PATH"
-        fi
-      done
-      export LIBRARY_PATH
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      substituteInPlace binrz/rizin/macos_sign.sh \
-        --replace 'codesign' '# codesign'
-    '';
-
-    buildInputs = [
-      file
-      libzip
-      capstone
-      readline
-      libusb-compat-0_1
-      libewf
-      pcre2
-      perl
-      zlib
-      lz4
-      openssl
-      libmspack
-      tree-sitter
-      xxhash
-      xz
-      zstd
-      binutils
-    ];
-
-    postPatch = ''
-      # find_installation without arguments uses Meson’s Python interpreter,
-      # which does not have any extra modules.
-      # https://github.com/mesonbuild/meson/pull/9904
-      substituteInPlace meson.build \
-        --replace "import('python').find_installation()" "find_program('python3')"
-
-      substituteInPlace \
-        librz/arch/p/asm/asm_x86_as.c \
-        librz/arch/p/asm/asm_ppc_as.c \
-        --replace '"as"' '"${binutils}/bin/as"'
-    '';
-
-    passthru = rec {
-      plugins = {
-        jsdec = pkgs.callPackage ./jsdec.nix {
-          inherit rizin openssl;
-        };
-        rz-ghidra = pkgs.qt6.callPackage ./rz-ghidra.nix {
-          inherit rizin openssl;
-          enableCutterPlugin = false;
-        };
-        # sigdb isn't a real plugin, but it's separated from the main rizin
-        # derivation so that only those who need it will download it
-        sigdb = pkgs.callPackage ./sigdb.nix { };
-      };
-      withPlugins =
-        filter:
-        pkgs.callPackage ./wrapper.nix {
-          inherit rizin;
-          plugins = filter plugins;
-        };
-    };
-
-    meta = {
-      description = "UNIX-like reverse engineering framework and command-line toolset";
-      homepage = "https://rizin.re/";
-      license = lib.licenses.gpl3Plus;
-      mainProgram = "rizin";
-      maintainers = with lib.maintainers; [
-        raskin
-        makefu
-        mic92
-      ];
-      platforms = with lib.platforms; unix;
-    };
-  };
-in
-rizin
diff --git a/pkgs/development/tools/analysis/rizin/jsdec.nix b/pkgs/development/tools/analysis/rizin/jsdec.nix
deleted file mode 100644
index 728d0b2a36a5..000000000000
--- a/pkgs/development/tools/analysis/rizin/jsdec.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  pkg-config,
-  ninja,
-  rizin,
-  openssl,
-}:
-
-let
-  version = "0.8.0";
-
-  libquickjs = fetchFromGitHub {
-    owner = "quickjs-ng";
-    repo = "quickjs";
-    tag = "v${version}";
-    hash = "sha256-o0Cpy+20EqNdNENaYlasJcKIGU7W4RYBcTMsQwFTUNc=";
-  };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "jsdec";
-  version = version;
-
-  src = fetchFromGitHub {
-    owner = "rizinorg";
-    repo = "jsdec";
-    rev = "v${version}";
-    hash = "sha256-Xc8FMKSGdjrp288u49R6YC0xiynwHeoZe2P/UqnfsFU=";
-  };
-
-  postUnpack = ''
-    cp -r --no-preserve=mode ${libquickjs} $sourceRoot/subprojects/libquickjs
-  '';
-
-  postPatch = ''
-    cp subprojects/packagefiles/libquickjs/* subprojects/libquickjs
-  '';
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ];
-  buildInputs = [
-    openssl
-    rizin
-  ];
-
-  meta = {
-    description = "Simple decompiler for Rizin";
-    homepage = finalAttrs.src.meta.homepage;
-    changelog = "${finalAttrs.src.meta.homepage}/releases/tag/${finalAttrs.src.rev}";
-    license = with lib.licenses; [
-      asl20
-      bsd3
-      mit
-    ];
-    maintainers = with lib.maintainers; [ chayleaf ];
-  };
-})
diff --git a/pkgs/development/tools/analysis/rizin/librz-wrapper-support.patch b/pkgs/development/tools/analysis/rizin/librz-wrapper-support.patch
deleted file mode 100644
index 23df0d22c69a..000000000000
--- a/pkgs/development/tools/analysis/rizin/librz-wrapper-support.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/librz/util/path.c b/librz/util/path.c
-index 8ea3d67..f4a8918 100644
---- a/librz/util/path.c
-+++ b/librz/util/path.c
-@@ -35,6 +35,8 @@ static void fini_portable_prefix(void) {
- }
- 
- static char *set_portable_prefix(void) {
-+	return rz_sys_getenv("NIX_RZ_PREFIX");
-+
- 	char *pid_to_path = rz_sys_pid_to_path(rz_sys_getpid());
- 	if (!pid_to_path) {
- 		return NULL;
diff --git a/pkgs/development/tools/analysis/rizin/rz-ghidra.nix b/pkgs/development/tools/analysis/rizin/rz-ghidra.nix
deleted file mode 100644
index 4518f1e36c30..000000000000
--- a/pkgs/development/tools/analysis/rizin/rz-ghidra.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  # buildInputs
-  rizin,
-  openssl,
-  pugixml,
-  # optional buildInputs
-  enableCutterPlugin ? true,
-  cutter,
-  qt5compat,
-  qtbase,
-  qtsvg,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "rz-ghidra";
-  version = "0.8.0";
-
-  src = fetchFromGitHub {
-    owner = "rizinorg";
-    repo = "rz-ghidra";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-uI0EnuHAuyrXYKDijh5Tg/WcQ/5yyZnW3d5MMHZxnqA=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    openssl
-    pugixml
-    rizin
-  ]
-  ++ lib.optionals enableCutterPlugin [
-    cutter
-    qt5compat
-    qtbase
-    qtsvg
-  ];
-
-  dontWrapQtApps = true;
-
-  cmakeFlags = [
-    "-DUSE_SYSTEM_PUGIXML=ON"
-  ]
-  ++ lib.optionals enableCutterPlugin [
-    "-DBUILD_CUTTER_PLUGIN=ON"
-    "-DCUTTER_INSTALL_PLUGDIR=share/rizin/cutter/plugins/native"
-  ];
-
-  meta = {
-    # errors out with undefined symbols from Cutter
-    broken = enableCutterPlugin && stdenv.hostPlatform.isDarwin;
-    description = "Deep ghidra decompiler and sleigh disassembler integration for rizin";
-    homepage = finalAttrs.src.meta.homepage;
-    changelog = "${finalAttrs.src.meta.homepage}/releases/tag/${finalAttrs.src.rev}";
-    license = lib.licenses.lgpl3;
-    maintainers = with lib.maintainers; [ chayleaf ];
-    inherit (rizin.meta) platforms;
-  };
-})
diff --git a/pkgs/development/tools/analysis/rizin/sigdb.nix b/pkgs/development/tools/analysis/rizin/sigdb.nix
deleted file mode 100644
index 5bbe6685ca8b..000000000000
--- a/pkgs/development/tools/analysis/rizin/sigdb.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  stdenvNoCC,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "rizin-sigdb";
-  version = "unstable-2023-08-23";
-
-  src = fetchFromGitHub {
-    owner = "rizinorg";
-    # sigdb-source: source files (.pat and etc), around 2.5gb total
-    # sigdb: built and deflated .sig files, around 50mb total
-    repo = "sigdb";
-    rev = "4addbed50cd3b50eeef5a41d72533d079ebbfbf8";
-    hash = "sha256-Fy92MTuLswEgQ/XEUExqdU1Z4a5MP2Ahzi/gGxd5BtA=";
-  };
-
-  buildPhase = ''
-    mkdir installdir
-    cp -r elf pe installdir
-    .scripts/verify-sigs-install.sh
-  '';
-
-  installPhase = ''
-    mkdir -p $out/share/rizin
-    mv installdir $out/share/rizin/sigdb
-  '';
-
-  meta = {
-    description = "Rizin FLIRT Signature Database";
-    homepage = src.meta.homepage;
-    license = lib.licenses.lgpl3;
-    maintainers = with lib.maintainers; [ chayleaf ];
-  };
-}
diff --git a/pkgs/development/tools/analysis/rizin/wrapper.nix b/pkgs/development/tools/analysis/rizin/wrapper.nix
deleted file mode 100644
index 17a910cb9152..000000000000
--- a/pkgs/development/tools/analysis/rizin/wrapper.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  makeWrapper,
-  symlinkJoin,
-  plugins,
-  rizin,
-  isCutter ? false,
-  cutter,
-}:
-
-let
-  unwrapped = if isCutter then cutter else rizin;
-in
-symlinkJoin {
-  name = "${unwrapped.pname}-with-plugins-${unwrapped.version}";
-
-  # NIX_RZ_PREFIX only changes where *Rizin* locates files (plugins,
-  # themes, etc). But we must change it even for wrapping Cutter, because
-  # Cutter plugins often have associated Rizin plugins. This means that
-  # $out (which NIX_RZ_PREFIX will be set to) must always contain Rizin
-  # files, even if we only wrap Cutter - so for Cutter, include Rizin to
-  # symlinkJoin paths.
-  paths = [ unwrapped ] ++ lib.optional isCutter rizin ++ plugins;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  passthru = {
-    inherit unwrapped;
-  };
-
-  postBuild = ''
-    rm $out/bin/*
-    wrapperArgs=(--set NIX_RZ_PREFIX $out${lib.optionalString isCutter " --prefix XDG_DATA_DIRS : $out/share"})
-    for binary in $(ls ${unwrapped}/bin); do
-      makeWrapper ${unwrapped}/bin/$binary $out/bin/$binary "''${wrapperArgs[@]}"
-    done
-  '';
-
-  meta = unwrapped.meta // {
-    # prefer wrapped over unwrapped
-    priority = (unwrapped.meta.priority or lib.meta.defaultPriority) - 1;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 69b5292102aa..3982ff6cdb16 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5756,12 +5756,8 @@ with pkgs;
     // (config.radare or { })
   );
 
-  rizin = pkgs.callPackage ../development/tools/analysis/rizin { };
-
   rizinPlugins = recurseIntoAttrs rizin.plugins;
 
-  cutter = qt6.callPackage ../development/tools/analysis/rizin/cutter.nix { };
-
   cutterPlugins = recurseIntoAttrs cutter.plugins;
 
   ragel = ragelStable;
