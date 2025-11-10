From: "Boosted-Bonobo" <boostedbonobo1@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] boost: move to by-name
Date: Mon, 10 Nov 2025 10:24:10 +0000
Message-ID: <460301.patch.807a93e0d9a8@nixpkgs.nixlore.dev>
In-Reply-To: <460301@nixpkgs.nixlore.dev>
References: <460301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460301/commits/807a93e0d9a8112382c02395ae1686e06b430bad
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boost/cmake-paths-173.patch   |  22 +
 pkgs/by-name/bo/boost/cmake-paths-188.patch   |  21 +
 .../bo/boost/darwin-no-system-python.patch    |  45 ++
 pkgs/by-name/bo/boost/fix-clang-target.patch  |  14 +
 pkgs/by-name/bo/boost/package.nix             | 405 ++++++++++++++++++
 .../libraries/boost/cmake-paths-173.patch     |  22 -
 .../libraries/boost/cmake-paths-188.patch     |  21 -
 .../boost/darwin-no-system-python.patch       |  45 --
 .../libraries/boost/fix-clang-target.patch    |  14 -
 pkgs/development/libraries/boost/generic.nix  | 405 ------------------
 10 files changed, 507 insertions(+), 507 deletions(-)
 create mode 100644 pkgs/by-name/bo/boost/cmake-paths-173.patch
 create mode 100644 pkgs/by-name/bo/boost/cmake-paths-188.patch
 create mode 100644 pkgs/by-name/bo/boost/darwin-no-system-python.patch
 create mode 100644 pkgs/by-name/bo/boost/fix-clang-target.patch
 create mode 100644 pkgs/by-name/bo/boost/package.nix
 delete mode 100644 pkgs/development/libraries/boost/cmake-paths-173.patch
 delete mode 100644 pkgs/development/libraries/boost/cmake-paths-188.patch
 delete mode 100644 pkgs/development/libraries/boost/darwin-no-system-python.patch
 delete mode 100644 pkgs/development/libraries/boost/fix-clang-target.patch
 delete mode 100644 pkgs/development/libraries/boost/generic.nix

diff --git a/pkgs/by-name/bo/boost/cmake-paths-173.patch b/pkgs/by-name/bo/boost/cmake-paths-173.patch
new file mode 100644
index 000000000000..7b88da0e42a9
--- /dev/null
+++ b/pkgs/by-name/bo/boost/cmake-paths-173.patch
@@ -0,0 +1,22 @@
+diff --git a/tools/boost_install/boost-install.jam b/tools/boost_install/boost-install.jam
+index 4238f921e..8fc1ea269 100644
+--- a/tools/boost_install/boost-install.jam
++++ b/tools/boost_install/boost-install.jam
+@@ -649,7 +649,7 @@ rule generate-cmake-config- ( target : sources * : properties * )
+         ""
+         "# Compute the include and library directories relative to this file."
+         ""
+-        "get_filename_component(_BOOST_CMAKEDIR \"${CMAKE_CURRENT_LIST_DIR}/../\" REALPATH)"
++        "get_filename_component(_BOOST_REAL_CMAKEDIR \"${CMAKE_CURRENT_LIST_DIR}/../\" REALPATH)"
+         : true ;
+ 
+     if [ path.is-rooted $(cmakedir) ]
+@@ -668,6 +668,8 @@ rule generate-cmake-config- ( target : sources * : properties * )
+             "  unset(_BOOST_CMAKEDIR_ORIGINAL)"
+             "endif()"
+             ""
++	    "# Assume that the installer actually did know where the libs were to be installed"
++            "get_filename_component(_BOOST_CMAKEDIR \"$(cmakedir-native)\" REALPATH)"
+             : true ;
+     }
+ 
diff --git a/pkgs/by-name/bo/boost/cmake-paths-188.patch b/pkgs/by-name/bo/boost/cmake-paths-188.patch
new file mode 100644
index 000000000000..0abb97111dcf
--- /dev/null
+++ b/pkgs/by-name/bo/boost/cmake-paths-188.patch
@@ -0,0 +1,21 @@
+diff --color -ur boost_1_88_0-unpatched/tools/boost_install/boost-install.jam boost_1_88_0/tools/boost_install/boost-install.jam
+--- boost_1_88_0-unpatched/tools/boost_install/boost-install.jam	2025-07-29 21:46:33.010181683 +0800
++++ boost_1_88_0/tools/boost_install/boost-install.jam	2025-07-29 21:47:34.346642613 +0800
+@@ -794,7 +794,7 @@
+         ""
+         "# Compute the include and library directories relative to this file."
+         ""
+-        "get_filename_component(_BOOST_CMAKEDIR \"${CMAKE_CURRENT_LIST_DIR}/../\" REALPATH)"
++        "get_filename_component(_BOOST_REAL_CMAKEDIR \"${CMAKE_CURRENT_LIST_DIR}/../\" REALPATH)"
+         : true ;
+ 
+     if [ path.is-rooted $(cmakedir) ]
+@@ -813,6 +813,8 @@
+             "  unset(_BOOST_CMAKEDIR_ORIGINAL)"
+             "endif()"
+             ""
++	    "# Assume that the installer actually did know where the libs were to be installed"
++            "get_filename_component(_BOOST_CMAKEDIR \"$(cmakedir-native)\" REALPATH)"
+             : true ;
+     }
+ 
diff --git a/pkgs/by-name/bo/boost/darwin-no-system-python.patch b/pkgs/by-name/bo/boost/darwin-no-system-python.patch
new file mode 100644
index 000000000000..73e0910336a1
--- /dev/null
+++ b/pkgs/by-name/bo/boost/darwin-no-system-python.patch
@@ -0,0 +1,45 @@
+diff --git a/tools/build/src/tools/python.jam b/tools/build/src/tools/python.jam
+index 273b28a..2d2031e 100644
+--- a/tools/build/src/tools/python.jam
++++ b/tools/build/src/tools/python.jam
+@@ -428,13 +428,7 @@ local rule windows-installed-pythons ( version ? )
+ 
+ local rule darwin-installed-pythons ( version ? )
+ {
+-    version ?= $(.version-countdown) ;
+-
+-    local prefix
+-      = [ GLOB /System/Library/Frameworks /Library/Frameworks
+-          : Python.framework ] ;
+-
+-    return $(prefix)/Versions/$(version)/bin/python ;
++    return ;
+ }
+ 
+ 
+@@ -890,25 +884,6 @@ local rule configure ( version ? : cmd-or-prefix ? : includes * : libraries ? :
+ 
+     # See if we can find a framework directory on darwin.
+     local framework-directory ;
+-    if $(target-os) = darwin
+-    {
+-        # Search upward for the framework directory.
+-        local framework-directory = $(libraries[-1]) ;
+-        while $(framework-directory:D=) && $(framework-directory:D=) != Python.framework
+-        {
+-            framework-directory = $(framework-directory:D) ;
+-        }
+-
+-        if $(framework-directory:D=) = Python.framework
+-        {
+-            debug-message framework directory is \"$(framework-directory)\" ;
+-        }
+-        else
+-        {
+-            debug-message "no framework directory found; using library path" ;
+-            framework-directory = ;
+-        }
+-    }
+ 
+     local dll-path = $(libraries) ;
+ 
diff --git a/pkgs/by-name/bo/boost/fix-clang-target.patch b/pkgs/by-name/bo/boost/fix-clang-target.patch
new file mode 100644
index 000000000000..93bc4d099644
--- /dev/null
+++ b/pkgs/by-name/bo/boost/fix-clang-target.patch
@@ -0,0 +1,14 @@
+--- a/tools/build/src/tools/clang.jam	2024-07-25 10:38:16.278401900 -0700
++++ b/tools/build/src/tools/clang.jam	2024-07-25 10:38:52.659750666 -0700
+@@ -90,11 +90,6 @@
+                 case x86-64 : arch = x86_64 ;
+                 case x86-32 : arch = i386 ;
+             }
+-
+-            toolset.flags $(toolset)
+-                OPTIONS $(condition)/<target-os>$(target-os)/<architecture>$(_architecture_)/<address-model>$(_address-model_)
+-                : "--target=$(arch)-$(vendor-sys)"
+-                : unchecked ;
+         }
+     }
+ }
diff --git a/pkgs/by-name/bo/boost/package.nix b/pkgs/by-name/bo/boost/package.nix
new file mode 100644
index 000000000000..3f108b896400
--- /dev/null
+++ b/pkgs/by-name/bo/boost/package.nix
@@ -0,0 +1,405 @@
+{
+  lib,
+  stdenv,
+  icu,
+  zlib,
+  bzip2,
+  zstd,
+  xz,
+  python ? null,
+  fixDarwinDylibNames,
+  libiconv,
+  libxcrypt,
+  makePkgconfigItem,
+  copyPkgconfigItems,
+  boost-build,
+  fetchpatch,
+  which,
+  toolset ?
+    if stdenv.cc.isClang then
+      "clang"
+    else if stdenv.cc.isGNU then
+      "gcc"
+    else
+      null,
+  enableRelease ? true,
+  enableDebug ? false,
+  enableSingleThreaded ? false,
+  enableMultiThreaded ? true,
+  enableShared ? !(with stdenv.hostPlatform; isStatic || isMinGW), # problems for now
+  enableStatic ? !enableShared,
+  enablePython ? false,
+  enableNumpy ? false,
+  enableIcu ? stdenv.hostPlatform == stdenv.buildPlatform,
+  taggedLayout ? (
+    (enableRelease && enableDebug)
+    || (enableSingleThreaded && enableMultiThreaded)
+    || (enableShared && enableStatic)
+  ),
+  patches ? [ ],
+  boostBuildPatches ? [ ],
+  useMpi ? false,
+  mpi,
+  extraB2Args ? [ ],
+
+  # Attributes inherit from specific versions
+  version,
+  src,
+  ...
+}:
+
+# We must build at least one type of libraries
+assert enableShared || enableStatic;
+
+assert enableNumpy -> enablePython;
+
+let
+
+  variant = lib.concatStringsSep "," (
+    lib.optional enableRelease "release" ++ lib.optional enableDebug "debug"
+  );
+
+  threading = lib.concatStringsSep "," (
+    lib.optional enableSingleThreaded "single" ++ lib.optional enableMultiThreaded "multi"
+  );
+
+  link = lib.concatStringsSep "," (
+    lib.optional enableShared "shared" ++ lib.optional enableStatic "static"
+  );
+
+  runtime-link = if enableShared then "shared" else "static";
+
+  # To avoid library name collisions
+  layout = if taggedLayout then "tagged" else "system";
+
+  needUserConfig =
+    stdenv.hostPlatform != stdenv.buildPlatform
+    || useMpi
+    || (stdenv.hostPlatform.isDarwin && enableShared);
+
+  b2Args = lib.concatStringsSep " " (
+    [
+      "--includedir=$dev/include"
+      "--libdir=$out/lib"
+      "-j$NIX_BUILD_CORES"
+      "--layout=${layout}"
+      "variant=${variant}"
+      "threading=${threading}"
+      "link=${link}"
+    ]
+    ++ lib.optionals (lib.versionAtLeast version "1.85") [
+      (
+        # The stacktrace from exception feature causes memory leaks when built
+        # with libc++. For all other standard library implementations, i.e.
+        # libstdc++, we must acknowledge this or stacktrace refuses to compile.
+        # Issue upstream: https://github.com/boostorg/stacktrace/issues/163
+        if (stdenv.cc.libcxx != null) then
+          "boost.stacktrace.from_exception=off"
+        else
+          "define=BOOST_STACKTRACE_LIBCXX_RUNTIME_MAY_CAUSE_MEMORY_LEAK"
+      )
+    ]
+    # TODO: make this unconditional
+    ++
+      lib.optionals
+        (
+          stdenv.hostPlatform != stdenv.buildPlatform
+          ||
+            # required on mips; see 61d9f201baeef4c4bb91ad8a8f5f89b747e0dfe4
+            (stdenv.hostPlatform.isMips && lib.versionAtLeast version "1.79")
+        )
+        [
+          "address-model=${toString stdenv.hostPlatform.parsed.cpu.bits}"
+          "architecture=${
+            if stdenv.hostPlatform.isMips64 then
+              if lib.versionOlder version "1.78" then "mips1" else "mips"
+            else if stdenv.hostPlatform.isS390 then
+              "s390x"
+            else
+              toString stdenv.hostPlatform.parsed.cpu.family
+          }"
+          # env in host triplet for Mach-O is "macho", but boost binary format for Mach-O is "mach-o"
+          "binary-format=${
+            if stdenv.hostPlatform.isMacho then
+              "mach-o"
+            else
+              toString stdenv.hostPlatform.parsed.kernel.execFormat.name
+          }"
+          "target-os=${toString stdenv.hostPlatform.parsed.kernel.name}"
+
+          # adapted from table in boost manual
+          # https://www.boost.org/doc/libs/1_66_0/libs/context/doc/html/context/architectures.html
+          "abi=${
+            if stdenv.hostPlatform.parsed.cpu.family == "arm" then
+              "aapcs"
+            else if stdenv.hostPlatform.isWindows then
+              "ms"
+            else if stdenv.hostPlatform.isMips32 then
+              "o32"
+            else if stdenv.hostPlatform.isMips64n64 then
+              "n64"
+            else
+              "sysv"
+          }"
+        ]
+    ++ lib.optional (link != "static") "runtime-link=${runtime-link}"
+    ++ lib.optional (variant == "release") "debug-symbols=off"
+    ++ lib.optional (toolset != null) "toolset=${toolset}"
+    ++ lib.optional (!enablePython) "--without-python"
+    ++ lib.optional needUserConfig "--user-config=user-config.jam"
+    ++ lib.optional (stdenv.buildPlatform.isDarwin && stdenv.hostPlatform.isLinux) "pch=off"
+    ++ lib.optionals stdenv.hostPlatform.isMinGW [
+      "threadapi=win32"
+    ]
+    ++ extraB2Args
+  );
+
+in
+
+stdenv.mkDerivation {
+  pname = "boost";
+
+  inherit src version;
+
+  patchFlags = [ ];
+
+  patches =
+    patches
+    ++ lib.optional (
+      lib.versionOlder version "1.88" && stdenv.hostPlatform.isDarwin
+    ) ./darwin-no-system-python.patch
+    ++ lib.optional (lib.versionOlder version "1.88") ./cmake-paths-173.patch
+    ++ lib.optional (lib.versionAtLeast version "1.88") ./cmake-paths-188.patch
+    ++ lib.optional (version == "1.77.0") (fetchpatch {
+      url = "https://github.com/boostorg/math/commit/7d482f6ebc356e6ec455ccb5f51a23971bf6ce5b.patch";
+      relative = "include";
+      sha256 = "sha256-KlmIbixcds6GyKYt1fx5BxDIrU7msrgDdYo9Va/KJR4=";
+    })
+    # Fixes ABI detection
+    ++ lib.optional (version == "1.83.0") (fetchpatch {
+      url = "https://github.com/boostorg/context/commit/6fa6d5c50d120e69b2d8a1c0d2256ee933e94b3b.patch";
+      stripLen = 1;
+      extraPrefix = "libs/context/";
+      sha256 = "sha256-bCfLL7bD1Rn4Ie/P3X+nIcgTkbXdCX6FW7B9lHsmVW8=";
+    })
+    # This fixes another issue regarding ill-formed constant expressions, which is a default error
+    # in clang 16 and will be a hard error in clang 17.
+    ++ lib.optional (lib.versionOlder version "1.80") (fetchpatch {
+      url = "https://github.com/boostorg/log/commit/77f1e20bd69c2e7a9e25e6a9818ae6105f7d070c.patch";
+      relative = "include";
+      hash = "sha256-6qOiGJASm33XzwoxVZfKJd7sTlQ5yd+MMFQzegXm5RI=";
+    })
+    ++ lib.optionals (lib.versionOlder version "1.81") [
+      # libc++ 15 dropped support for `std::unary_function` and `std::binary_function` in C++17+.
+      # C++17 is the default for clang 16, but clang 15 is also affected in that language mode.
+      # This patch is for Boost 1.80, but it also applies to earlier versions.
+      (fetchpatch {
+        url = "https://www.boost.org/patches/1_80_0/0005-config-libcpp15.patch";
+        hash = "sha256-ULFMzKphv70unvPZ3o4vSP/01/xbSM9a2TlIV67eXDQ=";
+      })
+      # This fixes another ill-formed contant expressions issue flagged by clang 16.
+      (fetchpatch {
+        url = "https://github.com/boostorg/numeric_conversion/commit/50a1eae942effb0a9b90724323ef8f2a67e7984a.patch";
+        relative = "include";
+        hash = "sha256-dq4SVgxkPJSC7Fvr59VGnXkM4Lb09kYDaBksCHo9C0s=";
+      })
+      # This fixes an issue in Python 3.11 about Py_TPFLAGS_HAVE_GC
+      (fetchpatch {
+        name = "python311-compatibility.patch";
+        url = "https://github.com/boostorg/python/commit/a218babc8daee904a83f550fb66e5cb3f1cb3013.patch";
+        hash = "sha256-IHxLtJBx0xSy7QEr8FbCPofsjcPuSYzgtPwDlx1JM+4=";
+        stripLen = 1;
+        extraPrefix = "libs/python/";
+      })
+    ]
+
+    ++ lib.optional (
+      lib.versionAtLeast version "1.81" && lib.versionOlder version "1.88" && stdenv.cc.isClang
+    ) ./fix-clang-target.patch
+    ++ lib.optional (lib.versionAtLeast version "1.86" && lib.versionOlder version "1.87") [
+      # Backport fix for NumPy 2 support.
+      (fetchpatch {
+        name = "boost-numpy-2-compatibility.patch";
+        url = "https://github.com/boostorg/python/commit/0474de0f6cc9c6e7230aeb7164af2f7e4ccf74bf.patch";
+        stripLen = 1;
+        extraPrefix = "libs/python/";
+        hash = "sha256-0IHK55JSujYcwEVOuLkwOa/iPEkdAKQlwVWR42p/X2U=";
+      })
+    ]
+    ++ lib.optional (version == "1.87.0") [
+      # Fix operator<< for shared_ptr and intrusive_ptr
+      # https://github.com/boostorg/smart_ptr/issues/115
+      (fetchpatch {
+        url = "https://github.com/boostorg/smart_ptr/commit/e7433ba54596da97cb7859455cd37ca140305a9c.patch";
+        relative = "include";
+        hash = "sha256-9JvKQOAB19wQpWLNAhuB9eL8qKqXWTQHAJIXdLYMNG8=";
+      })
+      # Fixes ABI detection on some platforms (like loongarch64)
+      (fetchpatch {
+        url = "https://github.com/boostorg/context/commit/63996e427b4470c7b99b0f4cafb94839ea3670b6.patch";
+        stripLen = 1;
+        extraPrefix = "libs/context/";
+        hash = "sha256-Z8uw2+4IEybqVcU25i/0XJKS16hi/+3MXUxs53ghjL0=";
+      })
+    ];
+
+  meta = with lib; {
+    homepage = "http://boost.org/";
+    description = "Collection of C++ libraries";
+    license = licenses.boost;
+    platforms = platforms.unix ++ platforms.windows;
+    # boost-context lacks support for the N32 ABI on mips64.  The build
+    # will succeed, but packages depending on boost-context will fail with
+    # a very cryptic error message.
+    badPlatforms = [ lib.systems.inspect.patterns.isMips64n32 ];
+    broken =
+      enableNumpy && lib.versionOlder version "1.86" && lib.versionAtLeast python.pkgs.numpy.version "2";
+  };
+
+  passthru = {
+    inherit boostBuildPatches;
+  };
+
+  preConfigure =
+    lib.optionalString useMpi ''
+      cat << EOF >> user-config.jam
+      using mpi : ${lib.getDev mpi}/bin/mpiCC ;
+      EOF
+    ''
+    # On darwin we need to add the `$out/lib` to the libraries' rpath explicitly,
+    # otherwise the dynamic linker is unable to resolve the reference to @rpath
+    # when the boost libraries want to load each other at runtime.
+    + lib.optionalString (stdenv.hostPlatform.isDarwin && enableShared) ''
+      cat << EOF >> user-config.jam
+      using clang-darwin : : ${stdenv.cc.targetPrefix}c++
+        : <linkflags>"-rpath $out/lib/"
+          <archiver>$AR
+          <ranlib>$RANLIB
+        ;
+      EOF
+    ''
+    # b2 has trouble finding the correct compiler and tools for cross compilation
+    # since it apparently ignores $CC, $AR etc. Thus we need to set everything
+    # in user-config.jam. To keep things simple we just set everything in an
+    # uniform way for clang and gcc (which works thanks to our cc-wrapper).
+    # We pass toolset later which will make b2 invoke everything in the right
+    # way -- the other toolset in user-config.jam will be ignored.
+    + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
+      cat << EOF >> user-config.jam
+      using gcc : cross : ${stdenv.cc.targetPrefix}c++
+        : <archiver>$AR
+          <ranlib>$RANLIB
+        ;
+
+      using clang : cross : ${stdenv.cc.targetPrefix}c++
+        : <archiver>$AR
+          <ranlib>$RANLIB
+        ;
+      EOF
+    ''
+    # b2 needs to be explicitly told how to find Python when cross-compiling
+    + lib.optionalString enablePython ''
+      cat << EOF >> user-config.jam
+      using python : : ${python.pythonOnBuildForHost.interpreter}
+        : ${python}/include/python${python.pythonVersion}
+        : ${python}/lib
+        ;
+      EOF
+    '';
+
+  # Fix compilation to 32-bit ARM with clang in downstream packages
+  # https://github.com/ned14/outcome/pull/308
+  # https://github.com/boostorg/json/pull/1064
+  postPatch = lib.optionalString (version == "1.87.0") ''
+    substituteInPlace \
+      boost/outcome/outcome_gdb.h \
+      boost/outcome/experimental/status-code/status_code.hpp \
+      boost/json/detail/gdb_printers.hpp \
+      boost/unordered/unordered_printers.hpp \
+      boost/interprocess/interprocess_printers.hpp \
+      libs/json/pretty_printers/generate-gdb-header.py \
+      --replace-fail ",@progbits,1" ",%progbits,1"
+  '';
+
+  env = {
+    NIX_CFLAGS_LINK = lib.optionalString stdenv.hostPlatform.isDarwin "-headerpad_max_install_names";
+    # copyPkgconfigItems will substitute these in the pkg-config file
+    includedir = "${placeholder "dev"}/include";
+    libdir = "${placeholder "out"}/lib";
+  };
+
+  pkgconfigItems = [
+    (makePkgconfigItem {
+      name = "boost";
+      inherit version;
+      # Exclude other variables not needed by meson
+      variables = {
+        includedir = "@includedir@";
+        libdir = "@libdir@";
+      };
+    })
+  ];
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    which
+    boost-build
+    copyPkgconfigItems
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
+  buildInputs = [
+    zlib
+    bzip2
+    libiconv
+  ]
+  ++ lib.optional (lib.versionAtLeast version "1.69") zstd
+  ++ [ xz ]
+  ++ lib.optional enableIcu icu
+  ++ lib.optionals enablePython [
+    libxcrypt
+    python
+  ]
+  ++ lib.optional enableNumpy python.pkgs.numpy;
+
+  configureScript = "./bootstrap.sh";
+  configurePlatforms = [ ];
+  dontDisableStatic = true;
+  dontAddStaticConfigureFlags = true;
+  configureFlags = [
+    "--includedir=$(dev)/include"
+    "--libdir=$(out)/lib"
+    "--with-bjam=b2" # prevent bootstrapping b2 in configurePhase
+  ]
+  ++ lib.optional (toolset != null) "--with-toolset=${toolset}"
+  ++ [ (if enableIcu then "--with-icu=${icu.dev}" else "--without-icu") ];
+
+  buildPhase = ''
+    runHook preBuild
+    b2 ${b2Args}
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    # boostbook is needed by some applications
+    mkdir -p $dev/share/boostbook
+    cp -a tools/boostbook/{xsl,dtd} $dev/share/boostbook/
+
+    # Let boost install everything else
+    b2 ${b2Args} install
+
+    runHook postInstall
+  '';
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isMinGW ''
+    $RANLIB "$out/lib/"*.a
+  '';
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+  setOutputFlags = false;
+}
diff --git a/pkgs/development/libraries/boost/cmake-paths-173.patch b/pkgs/development/libraries/boost/cmake-paths-173.patch
deleted file mode 100644
index 7b88da0e42a9..000000000000
--- a/pkgs/development/libraries/boost/cmake-paths-173.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/tools/boost_install/boost-install.jam b/tools/boost_install/boost-install.jam
-index 4238f921e..8fc1ea269 100644
---- a/tools/boost_install/boost-install.jam
-+++ b/tools/boost_install/boost-install.jam
-@@ -649,7 +649,7 @@ rule generate-cmake-config- ( target : sources * : properties * )
-         ""
-         "# Compute the include and library directories relative to this file."
-         ""
--        "get_filename_component(_BOOST_CMAKEDIR \"${CMAKE_CURRENT_LIST_DIR}/../\" REALPATH)"
-+        "get_filename_component(_BOOST_REAL_CMAKEDIR \"${CMAKE_CURRENT_LIST_DIR}/../\" REALPATH)"
-         : true ;
- 
-     if [ path.is-rooted $(cmakedir) ]
-@@ -668,6 +668,8 @@ rule generate-cmake-config- ( target : sources * : properties * )
-             "  unset(_BOOST_CMAKEDIR_ORIGINAL)"
-             "endif()"
-             ""
-+	    "# Assume that the installer actually did know where the libs were to be installed"
-+            "get_filename_component(_BOOST_CMAKEDIR \"$(cmakedir-native)\" REALPATH)"
-             : true ;
-     }
- 
diff --git a/pkgs/development/libraries/boost/cmake-paths-188.patch b/pkgs/development/libraries/boost/cmake-paths-188.patch
deleted file mode 100644
index 0abb97111dcf..000000000000
--- a/pkgs/development/libraries/boost/cmake-paths-188.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --color -ur boost_1_88_0-unpatched/tools/boost_install/boost-install.jam boost_1_88_0/tools/boost_install/boost-install.jam
---- boost_1_88_0-unpatched/tools/boost_install/boost-install.jam	2025-07-29 21:46:33.010181683 +0800
-+++ boost_1_88_0/tools/boost_install/boost-install.jam	2025-07-29 21:47:34.346642613 +0800
-@@ -794,7 +794,7 @@
-         ""
-         "# Compute the include and library directories relative to this file."
-         ""
--        "get_filename_component(_BOOST_CMAKEDIR \"${CMAKE_CURRENT_LIST_DIR}/../\" REALPATH)"
-+        "get_filename_component(_BOOST_REAL_CMAKEDIR \"${CMAKE_CURRENT_LIST_DIR}/../\" REALPATH)"
-         : true ;
- 
-     if [ path.is-rooted $(cmakedir) ]
-@@ -813,6 +813,8 @@
-             "  unset(_BOOST_CMAKEDIR_ORIGINAL)"
-             "endif()"
-             ""
-+	    "# Assume that the installer actually did know where the libs were to be installed"
-+            "get_filename_component(_BOOST_CMAKEDIR \"$(cmakedir-native)\" REALPATH)"
-             : true ;
-     }
- 
diff --git a/pkgs/development/libraries/boost/darwin-no-system-python.patch b/pkgs/development/libraries/boost/darwin-no-system-python.patch
deleted file mode 100644
index 73e0910336a1..000000000000
--- a/pkgs/development/libraries/boost/darwin-no-system-python.patch
+++ /dev/null
@@ -1,45 +0,0 @@
-diff --git a/tools/build/src/tools/python.jam b/tools/build/src/tools/python.jam
-index 273b28a..2d2031e 100644
---- a/tools/build/src/tools/python.jam
-+++ b/tools/build/src/tools/python.jam
-@@ -428,13 +428,7 @@ local rule windows-installed-pythons ( version ? )
- 
- local rule darwin-installed-pythons ( version ? )
- {
--    version ?= $(.version-countdown) ;
--
--    local prefix
--      = [ GLOB /System/Library/Frameworks /Library/Frameworks
--          : Python.framework ] ;
--
--    return $(prefix)/Versions/$(version)/bin/python ;
-+    return ;
- }
- 
- 
-@@ -890,25 +884,6 @@ local rule configure ( version ? : cmd-or-prefix ? : includes * : libraries ? :
- 
-     # See if we can find a framework directory on darwin.
-     local framework-directory ;
--    if $(target-os) = darwin
--    {
--        # Search upward for the framework directory.
--        local framework-directory = $(libraries[-1]) ;
--        while $(framework-directory:D=) && $(framework-directory:D=) != Python.framework
--        {
--            framework-directory = $(framework-directory:D) ;
--        }
--
--        if $(framework-directory:D=) = Python.framework
--        {
--            debug-message framework directory is \"$(framework-directory)\" ;
--        }
--        else
--        {
--            debug-message "no framework directory found; using library path" ;
--            framework-directory = ;
--        }
--    }
- 
-     local dll-path = $(libraries) ;
- 
diff --git a/pkgs/development/libraries/boost/fix-clang-target.patch b/pkgs/development/libraries/boost/fix-clang-target.patch
deleted file mode 100644
index 93bc4d099644..000000000000
--- a/pkgs/development/libraries/boost/fix-clang-target.patch
+++ /dev/null
@@ -1,14 +0,0 @@
---- a/tools/build/src/tools/clang.jam	2024-07-25 10:38:16.278401900 -0700
-+++ b/tools/build/src/tools/clang.jam	2024-07-25 10:38:52.659750666 -0700
-@@ -90,11 +90,6 @@
-                 case x86-64 : arch = x86_64 ;
-                 case x86-32 : arch = i386 ;
-             }
--
--            toolset.flags $(toolset)
--                OPTIONS $(condition)/<target-os>$(target-os)/<architecture>$(_architecture_)/<address-model>$(_address-model_)
--                : "--target=$(arch)-$(vendor-sys)"
--                : unchecked ;
-         }
-     }
- }
diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
deleted file mode 100644
index 3f108b896400..000000000000
--- a/pkgs/development/libraries/boost/generic.nix
+++ /dev/null
@@ -1,405 +0,0 @@
-{
-  lib,
-  stdenv,
-  icu,
-  zlib,
-  bzip2,
-  zstd,
-  xz,
-  python ? null,
-  fixDarwinDylibNames,
-  libiconv,
-  libxcrypt,
-  makePkgconfigItem,
-  copyPkgconfigItems,
-  boost-build,
-  fetchpatch,
-  which,
-  toolset ?
-    if stdenv.cc.isClang then
-      "clang"
-    else if stdenv.cc.isGNU then
-      "gcc"
-    else
-      null,
-  enableRelease ? true,
-  enableDebug ? false,
-  enableSingleThreaded ? false,
-  enableMultiThreaded ? true,
-  enableShared ? !(with stdenv.hostPlatform; isStatic || isMinGW), # problems for now
-  enableStatic ? !enableShared,
-  enablePython ? false,
-  enableNumpy ? false,
-  enableIcu ? stdenv.hostPlatform == stdenv.buildPlatform,
-  taggedLayout ? (
-    (enableRelease && enableDebug)
-    || (enableSingleThreaded && enableMultiThreaded)
-    || (enableShared && enableStatic)
-  ),
-  patches ? [ ],
-  boostBuildPatches ? [ ],
-  useMpi ? false,
-  mpi,
-  extraB2Args ? [ ],
-
-  # Attributes inherit from specific versions
-  version,
-  src,
-  ...
-}:
-
-# We must build at least one type of libraries
-assert enableShared || enableStatic;
-
-assert enableNumpy -> enablePython;
-
-let
-
-  variant = lib.concatStringsSep "," (
-    lib.optional enableRelease "release" ++ lib.optional enableDebug "debug"
-  );
-
-  threading = lib.concatStringsSep "," (
-    lib.optional enableSingleThreaded "single" ++ lib.optional enableMultiThreaded "multi"
-  );
-
-  link = lib.concatStringsSep "," (
-    lib.optional enableShared "shared" ++ lib.optional enableStatic "static"
-  );
-
-  runtime-link = if enableShared then "shared" else "static";
-
-  # To avoid library name collisions
-  layout = if taggedLayout then "tagged" else "system";
-
-  needUserConfig =
-    stdenv.hostPlatform != stdenv.buildPlatform
-    || useMpi
-    || (stdenv.hostPlatform.isDarwin && enableShared);
-
-  b2Args = lib.concatStringsSep " " (
-    [
-      "--includedir=$dev/include"
-      "--libdir=$out/lib"
-      "-j$NIX_BUILD_CORES"
-      "--layout=${layout}"
-      "variant=${variant}"
-      "threading=${threading}"
-      "link=${link}"
-    ]
-    ++ lib.optionals (lib.versionAtLeast version "1.85") [
-      (
-        # The stacktrace from exception feature causes memory leaks when built
-        # with libc++. For all other standard library implementations, i.e.
-        # libstdc++, we must acknowledge this or stacktrace refuses to compile.
-        # Issue upstream: https://github.com/boostorg/stacktrace/issues/163
-        if (stdenv.cc.libcxx != null) then
-          "boost.stacktrace.from_exception=off"
-        else
-          "define=BOOST_STACKTRACE_LIBCXX_RUNTIME_MAY_CAUSE_MEMORY_LEAK"
-      )
-    ]
-    # TODO: make this unconditional
-    ++
-      lib.optionals
-        (
-          stdenv.hostPlatform != stdenv.buildPlatform
-          ||
-            # required on mips; see 61d9f201baeef4c4bb91ad8a8f5f89b747e0dfe4
-            (stdenv.hostPlatform.isMips && lib.versionAtLeast version "1.79")
-        )
-        [
-          "address-model=${toString stdenv.hostPlatform.parsed.cpu.bits}"
-          "architecture=${
-            if stdenv.hostPlatform.isMips64 then
-              if lib.versionOlder version "1.78" then "mips1" else "mips"
-            else if stdenv.hostPlatform.isS390 then
-              "s390x"
-            else
-              toString stdenv.hostPlatform.parsed.cpu.family
-          }"
-          # env in host triplet for Mach-O is "macho", but boost binary format for Mach-O is "mach-o"
-          "binary-format=${
-            if stdenv.hostPlatform.isMacho then
-              "mach-o"
-            else
-              toString stdenv.hostPlatform.parsed.kernel.execFormat.name
-          }"
-          "target-os=${toString stdenv.hostPlatform.parsed.kernel.name}"
-
-          # adapted from table in boost manual
-          # https://www.boost.org/doc/libs/1_66_0/libs/context/doc/html/context/architectures.html
-          "abi=${
-            if stdenv.hostPlatform.parsed.cpu.family == "arm" then
-              "aapcs"
-            else if stdenv.hostPlatform.isWindows then
-              "ms"
-            else if stdenv.hostPlatform.isMips32 then
-              "o32"
-            else if stdenv.hostPlatform.isMips64n64 then
-              "n64"
-            else
-              "sysv"
-          }"
-        ]
-    ++ lib.optional (link != "static") "runtime-link=${runtime-link}"
-    ++ lib.optional (variant == "release") "debug-symbols=off"
-    ++ lib.optional (toolset != null) "toolset=${toolset}"
-    ++ lib.optional (!enablePython) "--without-python"
-    ++ lib.optional needUserConfig "--user-config=user-config.jam"
-    ++ lib.optional (stdenv.buildPlatform.isDarwin && stdenv.hostPlatform.isLinux) "pch=off"
-    ++ lib.optionals stdenv.hostPlatform.isMinGW [
-      "threadapi=win32"
-    ]
-    ++ extraB2Args
-  );
-
-in
-
-stdenv.mkDerivation {
-  pname = "boost";
-
-  inherit src version;
-
-  patchFlags = [ ];
-
-  patches =
-    patches
-    ++ lib.optional (
-      lib.versionOlder version "1.88" && stdenv.hostPlatform.isDarwin
-    ) ./darwin-no-system-python.patch
-    ++ lib.optional (lib.versionOlder version "1.88") ./cmake-paths-173.patch
-    ++ lib.optional (lib.versionAtLeast version "1.88") ./cmake-paths-188.patch
-    ++ lib.optional (version == "1.77.0") (fetchpatch {
-      url = "https://github.com/boostorg/math/commit/7d482f6ebc356e6ec455ccb5f51a23971bf6ce5b.patch";
-      relative = "include";
-      sha256 = "sha256-KlmIbixcds6GyKYt1fx5BxDIrU7msrgDdYo9Va/KJR4=";
-    })
-    # Fixes ABI detection
-    ++ lib.optional (version == "1.83.0") (fetchpatch {
-      url = "https://github.com/boostorg/context/commit/6fa6d5c50d120e69b2d8a1c0d2256ee933e94b3b.patch";
-      stripLen = 1;
-      extraPrefix = "libs/context/";
-      sha256 = "sha256-bCfLL7bD1Rn4Ie/P3X+nIcgTkbXdCX6FW7B9lHsmVW8=";
-    })
-    # This fixes another issue regarding ill-formed constant expressions, which is a default error
-    # in clang 16 and will be a hard error in clang 17.
-    ++ lib.optional (lib.versionOlder version "1.80") (fetchpatch {
-      url = "https://github.com/boostorg/log/commit/77f1e20bd69c2e7a9e25e6a9818ae6105f7d070c.patch";
-      relative = "include";
-      hash = "sha256-6qOiGJASm33XzwoxVZfKJd7sTlQ5yd+MMFQzegXm5RI=";
-    })
-    ++ lib.optionals (lib.versionOlder version "1.81") [
-      # libc++ 15 dropped support for `std::unary_function` and `std::binary_function` in C++17+.
-      # C++17 is the default for clang 16, but clang 15 is also affected in that language mode.
-      # This patch is for Boost 1.80, but it also applies to earlier versions.
-      (fetchpatch {
-        url = "https://www.boost.org/patches/1_80_0/0005-config-libcpp15.patch";
-        hash = "sha256-ULFMzKphv70unvPZ3o4vSP/01/xbSM9a2TlIV67eXDQ=";
-      })
-      # This fixes another ill-formed contant expressions issue flagged by clang 16.
-      (fetchpatch {
-        url = "https://github.com/boostorg/numeric_conversion/commit/50a1eae942effb0a9b90724323ef8f2a67e7984a.patch";
-        relative = "include";
-        hash = "sha256-dq4SVgxkPJSC7Fvr59VGnXkM4Lb09kYDaBksCHo9C0s=";
-      })
-      # This fixes an issue in Python 3.11 about Py_TPFLAGS_HAVE_GC
-      (fetchpatch {
-        name = "python311-compatibility.patch";
-        url = "https://github.com/boostorg/python/commit/a218babc8daee904a83f550fb66e5cb3f1cb3013.patch";
-        hash = "sha256-IHxLtJBx0xSy7QEr8FbCPofsjcPuSYzgtPwDlx1JM+4=";
-        stripLen = 1;
-        extraPrefix = "libs/python/";
-      })
-    ]
-
-    ++ lib.optional (
-      lib.versionAtLeast version "1.81" && lib.versionOlder version "1.88" && stdenv.cc.isClang
-    ) ./fix-clang-target.patch
-    ++ lib.optional (lib.versionAtLeast version "1.86" && lib.versionOlder version "1.87") [
-      # Backport fix for NumPy 2 support.
-      (fetchpatch {
-        name = "boost-numpy-2-compatibility.patch";
-        url = "https://github.com/boostorg/python/commit/0474de0f6cc9c6e7230aeb7164af2f7e4ccf74bf.patch";
-        stripLen = 1;
-        extraPrefix = "libs/python/";
-        hash = "sha256-0IHK55JSujYcwEVOuLkwOa/iPEkdAKQlwVWR42p/X2U=";
-      })
-    ]
-    ++ lib.optional (version == "1.87.0") [
-      # Fix operator<< for shared_ptr and intrusive_ptr
-      # https://github.com/boostorg/smart_ptr/issues/115
-      (fetchpatch {
-        url = "https://github.com/boostorg/smart_ptr/commit/e7433ba54596da97cb7859455cd37ca140305a9c.patch";
-        relative = "include";
-        hash = "sha256-9JvKQOAB19wQpWLNAhuB9eL8qKqXWTQHAJIXdLYMNG8=";
-      })
-      # Fixes ABI detection on some platforms (like loongarch64)
-      (fetchpatch {
-        url = "https://github.com/boostorg/context/commit/63996e427b4470c7b99b0f4cafb94839ea3670b6.patch";
-        stripLen = 1;
-        extraPrefix = "libs/context/";
-        hash = "sha256-Z8uw2+4IEybqVcU25i/0XJKS16hi/+3MXUxs53ghjL0=";
-      })
-    ];
-
-  meta = with lib; {
-    homepage = "http://boost.org/";
-    description = "Collection of C++ libraries";
-    license = licenses.boost;
-    platforms = platforms.unix ++ platforms.windows;
-    # boost-context lacks support for the N32 ABI on mips64.  The build
-    # will succeed, but packages depending on boost-context will fail with
-    # a very cryptic error message.
-    badPlatforms = [ lib.systems.inspect.patterns.isMips64n32 ];
-    broken =
-      enableNumpy && lib.versionOlder version "1.86" && lib.versionAtLeast python.pkgs.numpy.version "2";
-  };
-
-  passthru = {
-    inherit boostBuildPatches;
-  };
-
-  preConfigure =
-    lib.optionalString useMpi ''
-      cat << EOF >> user-config.jam
-      using mpi : ${lib.getDev mpi}/bin/mpiCC ;
-      EOF
-    ''
-    # On darwin we need to add the `$out/lib` to the libraries' rpath explicitly,
-    # otherwise the dynamic linker is unable to resolve the reference to @rpath
-    # when the boost libraries want to load each other at runtime.
-    + lib.optionalString (stdenv.hostPlatform.isDarwin && enableShared) ''
-      cat << EOF >> user-config.jam
-      using clang-darwin : : ${stdenv.cc.targetPrefix}c++
-        : <linkflags>"-rpath $out/lib/"
-          <archiver>$AR
-          <ranlib>$RANLIB
-        ;
-      EOF
-    ''
-    # b2 has trouble finding the correct compiler and tools for cross compilation
-    # since it apparently ignores $CC, $AR etc. Thus we need to set everything
-    # in user-config.jam. To keep things simple we just set everything in an
-    # uniform way for clang and gcc (which works thanks to our cc-wrapper).
-    # We pass toolset later which will make b2 invoke everything in the right
-    # way -- the other toolset in user-config.jam will be ignored.
-    + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
-      cat << EOF >> user-config.jam
-      using gcc : cross : ${stdenv.cc.targetPrefix}c++
-        : <archiver>$AR
-          <ranlib>$RANLIB
-        ;
-
-      using clang : cross : ${stdenv.cc.targetPrefix}c++
-        : <archiver>$AR
-          <ranlib>$RANLIB
-        ;
-      EOF
-    ''
-    # b2 needs to be explicitly told how to find Python when cross-compiling
-    + lib.optionalString enablePython ''
-      cat << EOF >> user-config.jam
-      using python : : ${python.pythonOnBuildForHost.interpreter}
-        : ${python}/include/python${python.pythonVersion}
-        : ${python}/lib
-        ;
-      EOF
-    '';
-
-  # Fix compilation to 32-bit ARM with clang in downstream packages
-  # https://github.com/ned14/outcome/pull/308
-  # https://github.com/boostorg/json/pull/1064
-  postPatch = lib.optionalString (version == "1.87.0") ''
-    substituteInPlace \
-      boost/outcome/outcome_gdb.h \
-      boost/outcome/experimental/status-code/status_code.hpp \
-      boost/json/detail/gdb_printers.hpp \
-      boost/unordered/unordered_printers.hpp \
-      boost/interprocess/interprocess_printers.hpp \
-      libs/json/pretty_printers/generate-gdb-header.py \
-      --replace-fail ",@progbits,1" ",%progbits,1"
-  '';
-
-  env = {
-    NIX_CFLAGS_LINK = lib.optionalString stdenv.hostPlatform.isDarwin "-headerpad_max_install_names";
-    # copyPkgconfigItems will substitute these in the pkg-config file
-    includedir = "${placeholder "dev"}/include";
-    libdir = "${placeholder "out"}/lib";
-  };
-
-  pkgconfigItems = [
-    (makePkgconfigItem {
-      name = "boost";
-      inherit version;
-      # Exclude other variables not needed by meson
-      variables = {
-        includedir = "@includedir@";
-        libdir = "@libdir@";
-      };
-    })
-  ];
-
-  enableParallelBuilding = true;
-
-  nativeBuildInputs = [
-    which
-    boost-build
-    copyPkgconfigItems
-  ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
-  buildInputs = [
-    zlib
-    bzip2
-    libiconv
-  ]
-  ++ lib.optional (lib.versionAtLeast version "1.69") zstd
-  ++ [ xz ]
-  ++ lib.optional enableIcu icu
-  ++ lib.optionals enablePython [
-    libxcrypt
-    python
-  ]
-  ++ lib.optional enableNumpy python.pkgs.numpy;
-
-  configureScript = "./bootstrap.sh";
-  configurePlatforms = [ ];
-  dontDisableStatic = true;
-  dontAddStaticConfigureFlags = true;
-  configureFlags = [
-    "--includedir=$(dev)/include"
-    "--libdir=$(out)/lib"
-    "--with-bjam=b2" # prevent bootstrapping b2 in configurePhase
-  ]
-  ++ lib.optional (toolset != null) "--with-toolset=${toolset}"
-  ++ [ (if enableIcu then "--with-icu=${icu.dev}" else "--without-icu") ];
-
-  buildPhase = ''
-    runHook preBuild
-    b2 ${b2Args}
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    # boostbook is needed by some applications
-    mkdir -p $dev/share/boostbook
-    cp -a tools/boostbook/{xsl,dtd} $dev/share/boostbook/
-
-    # Let boost install everything else
-    b2 ${b2Args} install
-
-    runHook postInstall
-  '';
-
-  postFixup = lib.optionalString stdenv.hostPlatform.isMinGW ''
-    $RANLIB "$out/lib/"*.a
-  '';
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-  setOutputFlags = false;
-}
