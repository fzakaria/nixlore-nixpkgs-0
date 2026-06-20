From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuradio: move to by-name
Date: Sat, 20 Jun 2026 23:29:14 +0000
Message-ID: <533764.patch.6a939db87678@nixpkgs.nixlore.dev>
In-Reply-To: <533764@nixpkgs.nixlore.dev>
References: <533764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533764/commits/6a939db87678c6d35434bda6cb26d21230535e87
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/default.nix  | 349 -----------------
 .../gnuradio/modtool-newmod-permissions.patch |  15 -
 pkgs/applications/radio/gnuradio/shared.nix   | 167 ---------
 pkgs/applications/radio/gnuradio/wrapper.nix  | 261 -------------
 .../gnuradio/modtool-newmod-permissions.patch |  15 +
 pkgs/by-name/gn/gnuradio/package.nix          | 262 +++++++++++++
 pkgs/by-name/gn/gnuradio/shared.nix           | 167 +++++++++
 pkgs/by-name/gn/gnuradio/unwrapped.nix        | 350 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   5 -
 9 files changed, 794 insertions(+), 797 deletions(-)
 delete mode 100644 pkgs/applications/radio/gnuradio/default.nix
 delete mode 100644 pkgs/applications/radio/gnuradio/modtool-newmod-permissions.patch
 delete mode 100644 pkgs/applications/radio/gnuradio/shared.nix
 delete mode 100644 pkgs/applications/radio/gnuradio/wrapper.nix
 create mode 100644 pkgs/by-name/gn/gnuradio/modtool-newmod-permissions.patch
 create mode 100644 pkgs/by-name/gn/gnuradio/package.nix
 create mode 100644 pkgs/by-name/gn/gnuradio/shared.nix
 create mode 100644 pkgs/by-name/gn/gnuradio/unwrapped.nix

diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
deleted file mode 100644
index f08bca6a1e64..000000000000
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ /dev/null
@@ -1,349 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  # Remove gcc and python references
-  removeReferencesTo,
-  pkg-config,
-  volk,
-  cppunit,
-  orc,
-  boost,
-  spdlog,
-  mpir,
-  doxygen,
-  python,
-  codec2,
-  gsm,
-  fftwFloat,
-  alsa-lib,
-  libjack2,
-  libiio,
-  libad9361,
-  uhd,
-  SDL,
-  gsl,
-  soapysdr,
-  libsodium,
-  libsndfile,
-  libunwind,
-  thrift,
-  cppzmq,
-  # Needed only if qt-gui is disabled, from some reason
-  icu,
-  # GUI related
-  gtk3,
-  pango,
-  gobject-introspection,
-  cairo,
-  qt5,
-  libsForQt5,
-  # Features available to override, the list of them is in featuresInfo. They
-  # are all turned on by default.
-  features ? { },
-  # If one wishes to use a different src or name for a very custom build
-  overrideSrc ? { },
-  pname ? "gnuradio",
-  version ? "3.10.12.0",
-}:
-
-let
-  sourceSha256 = "sha256-489Pc6z6Ha7jkTzZSEArDQJGkWdWRDIn1uhfFyLLiCo=";
-  featuresInfo = {
-    # Needed always
-    basic = {
-      native = [
-        cmake
-        pkg-config
-        orc
-      ];
-      runtime = [
-        volk
-        boost
-        spdlog
-        mpir
-      ]
-      # when gr-qtgui is disabled, icu needs to be included, otherwise
-      # building with boost 1.7x fails
-      ++ lib.optionals (!(hasFeature "gr-qtgui")) [ icu ];
-      pythonNative = with python.pythonOnBuildForHost.pkgs; [
-        mako
-        six
-      ];
-    };
-    doxygen = {
-      native = [ doxygen ];
-      cmakeEnableFlag = "DOXYGEN";
-    };
-    man-pages = {
-      cmakeEnableFlag = "MANPAGES";
-    };
-    python-support = {
-      pythonRuntime = [ python.pkgs.six ];
-      native = [
-        python
-      ];
-      cmakeEnableFlag = "PYTHON";
-    };
-    testing-support = {
-      native = [ cppunit ];
-      cmakeEnableFlag = "TESTING";
-    };
-    post-install = {
-      cmakeEnableFlag = "POSTINSTALL";
-    };
-    gnuradio-runtime = {
-      cmakeEnableFlag = "GNURADIO_RUNTIME";
-      pythonRuntime = [
-        python.pkgs.pybind11
-      ];
-    };
-    gr-ctrlport = {
-      runtime = [
-        libunwind
-        thrift
-      ];
-      pythonRuntime = [
-        python.pkgs.thrift
-        # For gr-perf-monitorx
-        python.pkgs.matplotlib
-        python.pkgs.networkx
-      ];
-      cmakeEnableFlag = "GR_CTRLPORT";
-    };
-    gnuradio-companion = {
-      pythonRuntime = with python.pkgs; [
-        pyyaml
-        mako
-        numpy
-        pygobject3
-      ];
-      native = [
-        python.pkgs.pytest
-      ];
-      runtime = [
-        gtk3
-        pango
-        gobject-introspection
-        cairo
-        libsndfile
-      ];
-      cmakeEnableFlag = "GRC";
-    };
-    jsonyaml_blocks = {
-      pythonRuntime = [
-        python.pkgs.jsonschema
-      ];
-      cmakeEnableFlag = "JSONYAML_BLOCKS";
-    };
-    gr-blocks = {
-      cmakeEnableFlag = "GR_BLOCKS";
-      runtime = [
-        # Required to compile wavfile blocks.
-        libsndfile
-      ];
-    };
-    gr-fec = {
-      cmakeEnableFlag = "GR_FEC";
-    };
-    gr-fft = {
-      runtime = [ fftwFloat ];
-      cmakeEnableFlag = "GR_FFT";
-    };
-    gr-filter = {
-      runtime = [ fftwFloat ];
-      cmakeEnableFlag = "GR_FILTER";
-      pythonRuntime = with python.pkgs; [
-        scipy
-        pyqtgraph
-        pyqt5
-      ];
-    };
-    gr-analog = {
-      cmakeEnableFlag = "GR_ANALOG";
-    };
-    gr-digital = {
-      cmakeEnableFlag = "GR_DIGITAL";
-    };
-    gr-dtv = {
-      cmakeEnableFlag = "GR_DTV";
-    };
-    gr-audio = {
-      runtime =
-        [ ]
-        ++ lib.optionals stdenv.hostPlatform.isLinux [
-          alsa-lib
-          libjack2
-        ];
-      cmakeEnableFlag = "GR_AUDIO";
-    };
-    gr-channels = {
-      cmakeEnableFlag = "GR_CHANNELS";
-    };
-    gr-pdu = {
-      cmakeEnableFlag = "GR_PDU";
-      runtime = [
-        libiio
-        libad9361
-      ];
-    };
-    gr-iio = {
-      cmakeEnableFlag = "GR_IIO";
-      runtime = [
-        libiio
-      ];
-    };
-    common-precompiled-headers = {
-      cmakeEnableFlag = "COMMON_PCH";
-    };
-    gr-qtgui = {
-      runtime = [
-        qt5.qtbase
-        libsForQt5.qwt
-      ];
-      pythonRuntime = [ python.pkgs.pyqt5 ];
-      cmakeEnableFlag = "GR_QTGUI";
-    };
-    gr-trellis = {
-      cmakeEnableFlag = "GR_TRELLIS";
-    };
-    gr-uhd = {
-      runtime = [
-        uhd
-      ];
-      cmakeEnableFlag = "GR_UHD";
-    };
-    gr-uhd-rfnoc = {
-      runtime = [
-        uhd
-      ];
-      cmakeEnableFlag = "UHD_RFNOC";
-    };
-    gr-utils = {
-      cmakeEnableFlag = "GR_UTILS";
-      pythonRuntime = with python.pkgs; [
-        # For gr_plot
-        matplotlib
-      ];
-    };
-    gr-modtool = {
-      pythonRuntime = with python.pkgs; [
-        setuptools
-        click
-        click-plugins
-        pygccxml
-      ];
-      cmakeEnableFlag = "GR_MODTOOL";
-    };
-    gr-blocktool = {
-      cmakeEnableFlag = "GR_BLOCKTOOL";
-    };
-    gr-video-sdl = {
-      runtime = [ SDL ];
-      cmakeEnableFlag = "GR_VIDEO_SDL";
-    };
-    gr-vocoder = {
-      runtime = [
-        codec2
-        gsm
-      ];
-      cmakeEnableFlag = "GR_VOCODER";
-    };
-    gr-wavelet = {
-      cmakeEnableFlag = "GR_WAVELET";
-      runtime = [
-        gsl
-        libsodium
-      ];
-    };
-    gr-zeromq = {
-      runtime = [ cppzmq ];
-      cmakeEnableFlag = "GR_ZEROMQ";
-      pythonRuntime = [
-        # Will compile without this, but it is required by tests, and by some
-        # gr blocks.
-        python.pkgs.pyzmq
-      ];
-    };
-    gr-network = {
-      cmakeEnableFlag = "GR_NETWORK";
-    };
-    gr-soapy = {
-      cmakeEnableFlag = "GR_SOAPY";
-      runtime = [
-        soapysdr
-      ];
-    };
-  };
-  shared = (
-    import ./shared.nix {
-      inherit
-        stdenv
-        lib
-        python
-        removeReferencesTo
-        featuresInfo
-        features
-        version
-        sourceSha256
-        overrideSrc
-        fetchFromGitHub
-        ;
-      qt = qt5;
-      gtk = gtk3;
-    }
-  );
-  inherit (shared.passthru) hasFeature; # function
-in
-
-stdenv.mkDerivation (
-  finalAttrs:
-  (
-    shared
-    // {
-      inherit pname version;
-      # Will still evaluate correctly if not used here. It only helps nix-update
-      # find the right file in which version is defined.
-      inherit (shared) src;
-      patches = [
-        # Not accepted upstream, see https://github.com/gnuradio/gnuradio/pull/5227
-        ./modtool-newmod-permissions.patch
-
-        # Finding `boost_system` fails because the stub compiled library of
-        # Boost.System, which has been a header-only library since 1.69, was
-        # removed in 1.89.
-        (fetchpatch {
-          url = "https://github.com/gnuradio/gnuradio/commit/d8814e0c3ef68372e5a1093603ef602e2119cd8a.patch";
-          hash = "sha256-TQxqsce1AhSjdwaG2IP11QTeOgdJHN6cAAnznBl8eM8=";
-        })
-      ];
-      passthru = shared.passthru // {
-        # Deps that are potentially overridden and are used inside GR plugins - the same version must
-        inherit
-          uhd
-          boost
-          volk
-          libiio
-          libad9361
-          ;
-        # Used by many gnuradio modules, the same attribute is present in
-        # previous gnuradio versions where there it's log4cpp.
-        logLib = spdlog;
-        inherit (libsForQt5) qwt;
-      };
-
-      postInstall =
-        shared.postInstall
-        # This is the only python reference worth removing, if needed.
-        + lib.optionalString (!hasFeature "python-support") ''
-          remove-references-to -t ${python} $out/lib/cmake/gnuradio/GnuradioConfig.cmake
-        ''
-        + lib.optionalString (!hasFeature "python-support" && hasFeature "gnuradio-runtime") ''
-          remove-references-to -t ${python} $(readlink -f $out/lib/libgnuradio-runtime${stdenv.hostPlatform.extensions.sharedLibrary})
-          remove-references-to -t ${python.pkgs.pybind11} $out/lib/cmake/gnuradio/gnuradio-runtimeTargets.cmake
-        '';
-    }
-  )
-)
diff --git a/pkgs/applications/radio/gnuradio/modtool-newmod-permissions.patch b/pkgs/applications/radio/gnuradio/modtool-newmod-permissions.patch
deleted file mode 100644
index 671a7559f4e4..000000000000
--- a/pkgs/applications/radio/gnuradio/modtool-newmod-permissions.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git i/gr-utils/modtool/core/newmod.py w/gr-utils/modtool/core/newmod.py
-index 8b222473f..c82fcd538 100644
---- i/gr-utils/modtool/core/newmod.py
-+++ w/gr-utils/modtool/core/newmod.py
-@@ -66,7 +66,9 @@ class ModToolNewModule(ModTool):
-         self._setup_scm(mode='new')
-         logger.info(f"Creating out-of-tree module in {self.dir}...")
-         try:
--            shutil.copytree(self.srcdir, self.dir)
-+            # https://stackoverflow.com/a/17022146/4935114
-+            shutil.copystat = lambda x, y: x
-+            shutil.copytree(self.srcdir, self.dir, copy_function=shutil.copyfile)
-             source_dir = os.path.join(gr.prefix(), "share", "gnuradio")
-             for source_name, target_name in (
-                     ("clang-format.conf", ".clang-format"),
diff --git a/pkgs/applications/radio/gnuradio/shared.nix b/pkgs/applications/radio/gnuradio/shared.nix
deleted file mode 100644
index 578748363ced..000000000000
--- a/pkgs/applications/radio/gnuradio/shared.nix
+++ /dev/null
@@ -1,167 +0,0 @@
-{
-  lib,
-  stdenv,
-  python,
-  qt,
-  gtk,
-  removeReferencesTo,
-  featuresInfo,
-  features,
-  version,
-  sourceSha256,
-  # If overridden. No need to set default values, as they are given defaults in
-  # the main expressions
-  overrideSrc,
-  fetchFromGitHub,
-}:
-
-let
-  # Check if a feature is enabled, while defaulting to true if feat is not
-  # specified.
-  hasFeature = feat: (if builtins.hasAttr feat features then features.${feat} else true);
-  versionAttr = {
-    major = builtins.concatStringsSep "." (lib.take 2 (lib.splitVersion version));
-    minor = builtins.elemAt (lib.splitVersion version) 2;
-    patch = builtins.elemAt (lib.splitVersion version) 3;
-  };
-  cross = stdenv.hostPlatform != stdenv.buildPlatform;
-in
-{
-  outputs = [
-    "out"
-  ]
-  ++ lib.optionals (hasFeature "man-pages") [
-    "man"
-  ];
-  src =
-    if overrideSrc != { } then
-      overrideSrc
-    else
-      fetchFromGitHub {
-        repo = "gnuradio";
-        owner = "gnuradio";
-        rev = "v${version}";
-        sha256 = sourceSha256;
-      };
-  nativeBuildInputs = [
-    removeReferencesTo
-  ]
-  ++ lib.flatten (
-    lib.mapAttrsToList (
-      feat: info:
-      (lib.optionals (hasFeature feat) (
-        (lib.optionals (builtins.hasAttr "native" info) info.native)
-        ++ (lib.optionals (builtins.hasAttr "pythonNative" info) info.pythonNative)
-      ))
-    ) featuresInfo
-  );
-  buildInputs = lib.flatten (
-    lib.mapAttrsToList (
-      feat: info:
-      (lib.optionals (hasFeature feat) (
-        (lib.optionals (builtins.hasAttr "runtime" info) info.runtime)
-        ++ (lib.optionals (
-          builtins.hasAttr "pythonRuntime" info && hasFeature "python-support"
-        ) info.pythonRuntime)
-      ))
-    ) featuresInfo
-  );
-  cmakeFlags = [
-    # https://pybind11.readthedocs.io/en/stable/changelog.html#version-2-13-0-june-25-2024
-    (lib.cmakeBool "CMAKE_CROSSCOMPILING" cross)
-    (lib.cmakeBool "PYBIND11_USE_CROSSCOMPILING" (cross && hasFeature "gnuradio-runtime"))
-  ]
-  ++ lib.mapAttrsToList (
-    feat: info:
-    (
-      if feat == "basic" then
-        # Abuse this unavoidable "iteration" to set this flag which we want as
-        # well - it means: Don't turn on features just because their deps are
-        # satisfied, let only our cmakeFlags decide.
-        (lib.cmakeBool "ENABLE_DEFAULT" false)
-      else
-        (lib.cmakeBool "ENABLE_${info.cmakeEnableFlag}" (hasFeature feat))
-    )
-  ) featuresInfo;
-  disallowedReferences = [
-    stdenv.cc
-    stdenv.cc.cc
-  ]
-  # If python-support is disabled, we probably don't want it referenced
-  ++ lib.optionals (!hasFeature "python-support") [ python ];
-  # Gcc references from examples
-  stripDebugList = [
-    "lib"
-    "bin"
-  ]
-  ++ lib.optionals (hasFeature "gr-audio") [ "share/gnuradio/examples/audio" ]
-  ++ lib.optionals (hasFeature "gr-uhd") [ "share/gnuradio/examples/uhd" ]
-  ++ lib.optionals (hasFeature "gr-qtgui") [ "share/gnuradio/examples/qt-gui" ];
-  postInstall =
-    ""
-    # Gcc references
-    + lib.optionalString (hasFeature "gnuradio-runtime") ''
-      remove-references-to -t ${stdenv.cc} $(readlink -f $out/lib/libgnuradio-runtime${stdenv.hostPlatform.extensions.sharedLibrary})
-    ''
-    # Clang references in InstalledDir
-    + lib.optionalString (hasFeature "gnuradio-runtime" && stdenv.hostPlatform.isDarwin) ''
-      remove-references-to -t ${stdenv.cc.cc} $(readlink -f $out/lib/libgnuradio-runtime${stdenv.hostPlatform.extensions.sharedLibrary})
-    '';
-  # NOTE: Outputs are disabled due to upstream not using GNU InstallDIrs cmake
-  # module. It's not that bad since it's a development package for most
-  # purposes. If closure size needs to be reduced, features should be disabled
-  # via an override.
-  passthru = {
-    inherit
-      hasFeature
-      versionAttr
-      features
-      featuresInfo
-      python
-      ;
-    gnuradioOlder = lib.versionOlder versionAttr.major;
-    gnuradioAtLeast = lib.versionAtLeast versionAttr.major;
-  }
-  // lib.optionalAttrs (hasFeature "gr-qtgui") {
-    inherit qt;
-  }
-  // lib.optionalAttrs (hasFeature "gnuradio-companion") {
-    inherit gtk;
-  };
-  # Wrapping is done with an external wrapper
-  dontWrapPythonPrograms = true;
-  dontWrapQtApps = true;
-  # On darwin, it requires playing with DYLD_FALLBACK_LIBRARY_PATH to make if
-  # find libgnuradio-runtim.3.*.dylib .
-  doCheck = !stdenv.hostPlatform.isDarwin;
-  preCheck = ''
-    export HOME=$(mktemp -d)
-    export QT_QPA_PLATFORM=offscreen
-  ''
-  + lib.optionalString (hasFeature "gr-qtgui") ''
-    export QT_PLUGIN_PATH="${qt.qtbase.bin}/${qt.qtbase.qtPluginPrefix}"
-  '';
-
-  meta = {
-    description = "Software Defined Radio (SDR) software";
-    mainProgram = "gnuradio-config-info";
-    longDescription = ''
-      GNU Radio is a free & open-source software development toolkit that
-      provides signal processing blocks to implement software radios. It can be
-      used with readily-available low-cost external RF hardware to create
-      software-defined radios, or without hardware in a simulation-like
-      environment. It is widely used in hobbyist, academic and commercial
-      environments to support both wireless communications research and
-      real-world radio systems.
-    '';
-    homepage = "https://www.gnuradio.org";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      doronbehar
-      bjornfor
-      fpletz
-      jiegec
-    ];
-  };
-}
diff --git a/pkgs/applications/radio/gnuradio/wrapper.nix b/pkgs/applications/radio/gnuradio/wrapper.nix
deleted file mode 100644
index 4afa3cca6afc..000000000000
--- a/pkgs/applications/radio/gnuradio/wrapper.nix
+++ /dev/null
@@ -1,261 +0,0 @@
-{
-  lib,
-  stdenv,
-  # The unwrapped gnuradio derivation
-  unwrapped,
-  # If it's a minimal build, we don't want to wrap it with lndir and
-  # wrapProgram..
-  doWrap ? true,
-  # For the wrapper
-  makeWrapper,
-  # For lndir
-  lndir,
-  # To define a the gnuradio.pkgs scope
-  newScope,
-  # For Emulating wrapGAppsHook3
-  gsettings-desktop-schemas,
-  glib,
-  hicolor-icon-theme,
-  pango,
-  json-glib,
-  dconf,
-  gobject-introspection,
-  librsvg,
-  gdk-pixbuf,
-  harfbuzz,
-  at-spi2-core,
-  atk,
-  # For Adding additional GRC blocks
-  extraPackages ? [ ],
-  # For Adding additional python packaages
-  extraPythonPackages ? [ ],
-  soapysdr, # For it's passthru.searchPath
-  # soapysdr plugins we add by default. Ideally, we should have a
-  # soapysdrPackages = soapysdr.pkgs attribute set, but until now this wasn't
-  # crucial.
-  soapyairspy,
-  soapyaudio,
-  soapybladerf,
-  soapyhackrf,
-  soapyplutosdr,
-  soapyremote,
-  soapyrtlsdr,
-  soapyuhd,
-  # For adding / changing soapysdr packages, like soapsdr-with-plugins does
-  extraSoapySdrPackages ? [
-    soapyairspy
-    soapyaudio
-    soapybladerf
-    soapyhackrf
-    soapyplutosdr
-    soapyremote
-    soapyrtlsdr
-  ]
-  ++ lib.optionals (unwrapped.hasFeature "gr-uhd") [
-    soapyuhd
-  ],
-  # Allow to add whatever you want to the wrapper
-  extraMakeWrapperArgs ? [ ],
-  packageOverrides ? (self: super: { }),
-}:
-
-let
-  # We don't check if `python-support` feature is on, as it's unlikely someone
-  # may wish to wrap GR without python support.
-  pythonPkgs =
-    extraPythonPackages
-    ++ [ (unwrapped.python.pkgs.toPythonModule unwrapped) ]
-    ++ lib.optionals (unwrapped.hasFeature "gr-uhd") (
-      unwrapped.passthru.uhd.pythonPath
-      # Check if uhd was built with python support, which means it should
-      # be added as a python module too.
-      ++ lib.optionals (unwrapped.passthru.uhd.pythonPath != [ ]) [
-        (unwrapped.python.pkgs.toPythonModule unwrapped.passthru.uhd)
-      ]
-    )
-    # Add the extraPackages as python modules as well
-    ++ (map unwrapped.python.pkgs.toPythonModule extraPackages)
-    ++ lib.flatten (
-      lib.mapAttrsToList (
-        feat: info:
-        (lib.optionals (
-          (unwrapped.hasFeature feat) && (builtins.hasAttr "pythonRuntime" info)
-        ) info.pythonRuntime)
-      ) unwrapped.featuresInfo
-    );
-  pythonEnv = unwrapped.python.withPackages (ps: pythonPkgs);
-
-  pname = unwrapped.pname + "-wrapped";
-  inherit (unwrapped) outputs version;
-  makeWrapperArgs = builtins.concatStringsSep " " (
-    # Emulating wrapGAppsHook3 & wrapQtAppsHook working together
-    lib.optionals ((unwrapped.hasFeature "gnuradio-companion") || (unwrapped.hasFeature "gr-qtgui")) [
-      "--prefix"
-      "XDG_DATA_DIRS"
-      ":"
-      "$out/share"
-      "--prefix"
-      "XDG_DATA_DIRS"
-      ":"
-      "$out/share/gsettings-schemas/${pname}"
-      "--prefix"
-      "XDG_DATA_DIRS"
-      ":"
-      "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}"
-      "--prefix"
-      "XDG_DATA_DIRS"
-      ":"
-      "${hicolor-icon-theme}/share"
-      # Needs to run `gsettings` on startup, see:
-      # https://www.mail-archive.com/debian-bugs-dist@lists.debian.org/msg1764890.html
-      "--prefix"
-      "PATH"
-      ":"
-      "${lib.getBin glib}/bin"
-    ]
-    ++ lib.optionals (unwrapped.hasFeature "gnuradio-companion") [
-      "--set"
-      "GDK_PIXBUF_MODULE_FILE"
-      "${librsvg}/${gdk-pixbuf.moduleDir}.cache"
-      "--prefix"
-      "GIO_EXTRA_MODULES"
-      ":"
-      "${lib.getLib dconf}/lib/gio/modules"
-      "--prefix"
-      "XDG_DATA_DIRS"
-      ":"
-      "${unwrapped.gtk}/share"
-      "--prefix"
-      "XDG_DATA_DIRS"
-      ":"
-      "${unwrapped.gtk}/share/gsettings-schemas/${unwrapped.gtk.name}"
-      "--prefix"
-      "GI_TYPELIB_PATH"
-      ":"
-      "${lib.makeSearchPath "lib/girepository-1.0" [
-        (lib.getLib glib)
-        unwrapped.gtk
-        gsettings-desktop-schemas
-        atk
-        # From some reason, if .out is not used, .bin is used, and we want
-        # what's in `.out`.
-        pango.out
-        gdk-pixbuf
-        json-glib
-        harfbuzz
-        librsvg
-        gobject-introspection
-        at-spi2-core
-      ]}"
-    ]
-    ++ lib.optionals (extraPackages != [ ]) [
-      "--prefix"
-      "GRC_BLOCKS_PATH"
-      ":"
-      "${lib.makeSearchPath "share/gnuradio/grc/blocks" extraPackages}"
-    ]
-    ++ lib.optionals (extraSoapySdrPackages != [ ]) [
-      "--prefix"
-      "SOAPY_SDR_PLUGIN_PATH"
-      ":"
-      "${lib.makeSearchPath soapysdr.passthru.searchPath extraSoapySdrPackages}"
-    ]
-    ++ lib.optionals (unwrapped.hasFeature "gr-qtgui") [
-      "--prefix"
-      "QT_PLUGIN_PATH"
-      ":"
-      "${lib.makeSearchPath unwrapped.qt.qtbase.qtPluginPrefix (
-        map lib.getBin (
-          [
-            unwrapped.qt.qtbase
-          ]
-          ++ lib.optionals stdenv.hostPlatform.isLinux [
-            unwrapped.qt.qtwayland
-          ]
-        )
-      )}"
-      "--prefix"
-      "QML2_IMPORT_PATH"
-      ":"
-      "${lib.makeSearchPath unwrapped.qt.qtbase.qtQmlPrefix (
-        map lib.getBin (
-          [
-            unwrapped.qt.qtbase
-          ]
-          ++ lib.optionals stdenv.hostPlatform.isLinux [
-            unwrapped.qt.qtwayland
-          ]
-        )
-      )}"
-    ]
-    ++ extraMakeWrapperArgs
-  );
-
-  packages = import ../../../top-level/gnuradio-packages.nix {
-    inherit
-      lib
-      stdenv
-      newScope
-      packageOverrides
-      ;
-    gnuradio = unwrapped;
-  };
-  passthru = unwrapped.passthru // {
-    inherit
-      pythonEnv
-      pythonPkgs
-      unwrapped
-      ;
-    pkgs = packages;
-  };
-  self =
-    if doWrap then
-      stdenv.mkDerivation {
-        inherit
-          pname
-          outputs
-          version
-          passthru
-          ;
-        nativeBuildInputs = [
-          makeWrapper
-          lndir
-        ];
-        buildCommand = ''
-          ${builtins.concatStringsSep "\n" (
-            map (output: ''
-              mkdir ''$${output}
-              lndir -silent ${unwrapped.${output}} ''$${output}
-            '') outputs
-          )}
-          cd $out
-          ${lib.optionalString (extraPackages != [ ]) (
-            builtins.concatStringsSep "\n" (
-              map (pkg: ''
-                if [[ -d ${lib.getBin pkg}/bin/ ]]; then
-                  lndir -silent ${pkg}/bin ./bin
-                fi
-              '') extraPackages
-            )
-          )}
-          for i in $out/bin/*; do
-            if [[ ! -x "$i" ]]; then
-              continue
-            fi
-            cp -L "$i" "$i".tmp
-            mv -f "$i".tmp "$i"
-            if head -1 "$i" | grep -q ${unwrapped.python}; then
-              substituteInPlace "$i" \
-                --replace-fail ${unwrapped.python} ${pythonEnv}
-            fi
-            wrapProgram "$i" ${makeWrapperArgs}
-          done
-        '';
-        inherit (unwrapped) meta;
-      }
-    else
-      unwrapped.overrideAttrs (_: {
-        inherit passthru;
-      });
-in
-self
diff --git a/pkgs/by-name/gn/gnuradio/modtool-newmod-permissions.patch b/pkgs/by-name/gn/gnuradio/modtool-newmod-permissions.patch
new file mode 100644
index 000000000000..671a7559f4e4
--- /dev/null
+++ b/pkgs/by-name/gn/gnuradio/modtool-newmod-permissions.patch
@@ -0,0 +1,15 @@
+diff --git i/gr-utils/modtool/core/newmod.py w/gr-utils/modtool/core/newmod.py
+index 8b222473f..c82fcd538 100644
+--- i/gr-utils/modtool/core/newmod.py
++++ w/gr-utils/modtool/core/newmod.py
+@@ -66,7 +66,9 @@ class ModToolNewModule(ModTool):
+         self._setup_scm(mode='new')
+         logger.info(f"Creating out-of-tree module in {self.dir}...")
+         try:
+-            shutil.copytree(self.srcdir, self.dir)
++            # https://stackoverflow.com/a/17022146/4935114
++            shutil.copystat = lambda x, y: x
++            shutil.copytree(self.srcdir, self.dir, copy_function=shutil.copyfile)
+             source_dir = os.path.join(gr.prefix(), "share", "gnuradio")
+             for source_name, target_name in (
+                     ("clang-format.conf", ".clang-format"),
diff --git a/pkgs/by-name/gn/gnuradio/package.nix b/pkgs/by-name/gn/gnuradio/package.nix
new file mode 100644
index 000000000000..529a735ecc23
--- /dev/null
+++ b/pkgs/by-name/gn/gnuradio/package.nix
@@ -0,0 +1,262 @@
+{
+  lib,
+  stdenv,
+  # The unwrapped gnuradio derivation
+  callPackage,
+  unwrapped ? callPackage ./unwrapped.nix { },
+  # If it's a minimal build, we don't want to wrap it with lndir and
+  # wrapProgram..
+  doWrap ? true,
+  # For the wrapper
+  makeWrapper,
+  # For lndir
+  lndir,
+  # To define a the gnuradio.pkgs scope
+  newScope,
+  # For Emulating wrapGAppsHook3
+  gsettings-desktop-schemas,
+  glib,
+  hicolor-icon-theme,
+  pango,
+  json-glib,
+  dconf,
+  gobject-introspection,
+  librsvg,
+  gdk-pixbuf,
+  harfbuzz,
+  at-spi2-core,
+  atk,
+  # For Adding additional GRC blocks
+  extraPackages ? [ ],
+  # For Adding additional python packaages
+  extraPythonPackages ? [ ],
+  soapysdr, # For it's passthru.searchPath
+  # soapysdr plugins we add by default. Ideally, we should have a
+  # soapysdrPackages = soapysdr.pkgs attribute set, but until now this wasn't
+  # crucial.
+  soapyairspy,
+  soapyaudio,
+  soapybladerf,
+  soapyhackrf,
+  soapyplutosdr,
+  soapyremote,
+  soapyrtlsdr,
+  soapyuhd,
+  # For adding / changing soapysdr packages, like soapsdr-with-plugins does
+  extraSoapySdrPackages ? [
+    soapyairspy
+    soapyaudio
+    soapybladerf
+    soapyhackrf
+    soapyplutosdr
+    soapyremote
+    soapyrtlsdr
+  ]
+  ++ lib.optionals (unwrapped.hasFeature "gr-uhd") [
+    soapyuhd
+  ],
+  # Allow to add whatever you want to the wrapper
+  extraMakeWrapperArgs ? [ ],
+  packageOverrides ? (self: super: { }),
+}:
+
+let
+  # We don't check if `python-support` feature is on, as it's unlikely someone
+  # may wish to wrap GR without python support.
+  pythonPkgs =
+    extraPythonPackages
+    ++ [ (unwrapped.python.pkgs.toPythonModule unwrapped) ]
+    ++ lib.optionals (unwrapped.hasFeature "gr-uhd") (
+      unwrapped.passthru.uhd.pythonPath
+      # Check if uhd was built with python support, which means it should
+      # be added as a python module too.
+      ++ lib.optionals (unwrapped.passthru.uhd.pythonPath != [ ]) [
+        (unwrapped.python.pkgs.toPythonModule unwrapped.passthru.uhd)
+      ]
+    )
+    # Add the extraPackages as python modules as well
+    ++ (map unwrapped.python.pkgs.toPythonModule extraPackages)
+    ++ lib.flatten (
+      lib.mapAttrsToList (
+        feat: info:
+        (lib.optionals (
+          (unwrapped.hasFeature feat) && (builtins.hasAttr "pythonRuntime" info)
+        ) info.pythonRuntime)
+      ) unwrapped.featuresInfo
+    );
+  pythonEnv = unwrapped.python.withPackages (ps: pythonPkgs);
+
+  pname = unwrapped.pname + "-wrapped";
+  inherit (unwrapped) outputs version;
+  makeWrapperArgs = builtins.concatStringsSep " " (
+    # Emulating wrapGAppsHook3 & wrapQtAppsHook working together
+    lib.optionals ((unwrapped.hasFeature "gnuradio-companion") || (unwrapped.hasFeature "gr-qtgui")) [
+      "--prefix"
+      "XDG_DATA_DIRS"
+      ":"
+      "$out/share"
+      "--prefix"
+      "XDG_DATA_DIRS"
+      ":"
+      "$out/share/gsettings-schemas/${pname}"
+      "--prefix"
+      "XDG_DATA_DIRS"
+      ":"
+      "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}"
+      "--prefix"
+      "XDG_DATA_DIRS"
+      ":"
+      "${hicolor-icon-theme}/share"
+      # Needs to run `gsettings` on startup, see:
+      # https://www.mail-archive.com/debian-bugs-dist@lists.debian.org/msg1764890.html
+      "--prefix"
+      "PATH"
+      ":"
+      "${lib.getBin glib}/bin"
+    ]
+    ++ lib.optionals (unwrapped.hasFeature "gnuradio-companion") [
+      "--set"
+      "GDK_PIXBUF_MODULE_FILE"
+      "${librsvg}/${gdk-pixbuf.moduleDir}.cache"
+      "--prefix"
+      "GIO_EXTRA_MODULES"
+      ":"
+      "${lib.getLib dconf}/lib/gio/modules"
+      "--prefix"
+      "XDG_DATA_DIRS"
+      ":"
+      "${unwrapped.gtk}/share"
+      "--prefix"
+      "XDG_DATA_DIRS"
+      ":"
+      "${unwrapped.gtk}/share/gsettings-schemas/${unwrapped.gtk.name}"
+      "--prefix"
+      "GI_TYPELIB_PATH"
+      ":"
+      "${lib.makeSearchPath "lib/girepository-1.0" [
+        (lib.getLib glib)
+        unwrapped.gtk
+        gsettings-desktop-schemas
+        atk
+        # From some reason, if .out is not used, .bin is used, and we want
+        # what's in `.out`.
+        pango.out
+        gdk-pixbuf
+        json-glib
+        harfbuzz
+        librsvg
+        gobject-introspection
+        at-spi2-core
+      ]}"
+    ]
+    ++ lib.optionals (extraPackages != [ ]) [
+      "--prefix"
+      "GRC_BLOCKS_PATH"
+      ":"
+      "${lib.makeSearchPath "share/gnuradio/grc/blocks" extraPackages}"
+    ]
+    ++ lib.optionals (extraSoapySdrPackages != [ ]) [
+      "--prefix"
+      "SOAPY_SDR_PLUGIN_PATH"
+      ":"
+      "${lib.makeSearchPath soapysdr.passthru.searchPath extraSoapySdrPackages}"
+    ]
+    ++ lib.optionals (unwrapped.hasFeature "gr-qtgui") [
+      "--prefix"
+      "QT_PLUGIN_PATH"
+      ":"
+      "${lib.makeSearchPath unwrapped.qt.qtbase.qtPluginPrefix (
+        map lib.getBin (
+          [
+            unwrapped.qt.qtbase
+          ]
+          ++ lib.optionals stdenv.hostPlatform.isLinux [
+            unwrapped.qt.qtwayland
+          ]
+        )
+      )}"
+      "--prefix"
+      "QML2_IMPORT_PATH"
+      ":"
+      "${lib.makeSearchPath unwrapped.qt.qtbase.qtQmlPrefix (
+        map lib.getBin (
+          [
+            unwrapped.qt.qtbase
+          ]
+          ++ lib.optionals stdenv.hostPlatform.isLinux [
+            unwrapped.qt.qtwayland
+          ]
+        )
+      )}"
+    ]
+    ++ extraMakeWrapperArgs
+  );
+
+  packages = import ../../../top-level/gnuradio-packages.nix {
+    inherit
+      lib
+      stdenv
+      newScope
+      packageOverrides
+      ;
+    gnuradio = unwrapped;
+  };
+  passthru = unwrapped.passthru // {
+    inherit
+      pythonEnv
+      pythonPkgs
+      unwrapped
+      ;
+    pkgs = packages;
+  };
+  self =
+    if doWrap then
+      stdenv.mkDerivation {
+        inherit
+          pname
+          outputs
+          version
+          passthru
+          ;
+        nativeBuildInputs = [
+          makeWrapper
+          lndir
+        ];
+        buildCommand = ''
+          ${builtins.concatStringsSep "\n" (
+            map (output: ''
+              mkdir ''$${output}
+              lndir -silent ${unwrapped.${output}} ''$${output}
+            '') outputs
+          )}
+          cd $out
+          ${lib.optionalString (extraPackages != [ ]) (
+            builtins.concatStringsSep "\n" (
+              map (pkg: ''
+                if [[ -d ${lib.getBin pkg}/bin/ ]]; then
+                  lndir -silent ${pkg}/bin ./bin
+                fi
+              '') extraPackages
+            )
+          )}
+          for i in $out/bin/*; do
+            if [[ ! -x "$i" ]]; then
+              continue
+            fi
+            cp -L "$i" "$i".tmp
+            mv -f "$i".tmp "$i"
+            if head -1 "$i" | grep -q ${unwrapped.python}; then
+              substituteInPlace "$i" \
+                --replace-fail ${unwrapped.python} ${pythonEnv}
+            fi
+            wrapProgram "$i" ${makeWrapperArgs}
+          done
+        '';
+        inherit (unwrapped) meta;
+      }
+    else
+      unwrapped.overrideAttrs (_: {
+        inherit passthru;
+      });
+in
+self
diff --git a/pkgs/by-name/gn/gnuradio/shared.nix b/pkgs/by-name/gn/gnuradio/shared.nix
new file mode 100644
index 000000000000..578748363ced
--- /dev/null
+++ b/pkgs/by-name/gn/gnuradio/shared.nix
@@ -0,0 +1,167 @@
+{
+  lib,
+  stdenv,
+  python,
+  qt,
+  gtk,
+  removeReferencesTo,
+  featuresInfo,
+  features,
+  version,
+  sourceSha256,
+  # If overridden. No need to set default values, as they are given defaults in
+  # the main expressions
+  overrideSrc,
+  fetchFromGitHub,
+}:
+
+let
+  # Check if a feature is enabled, while defaulting to true if feat is not
+  # specified.
+  hasFeature = feat: (if builtins.hasAttr feat features then features.${feat} else true);
+  versionAttr = {
+    major = builtins.concatStringsSep "." (lib.take 2 (lib.splitVersion version));
+    minor = builtins.elemAt (lib.splitVersion version) 2;
+    patch = builtins.elemAt (lib.splitVersion version) 3;
+  };
+  cross = stdenv.hostPlatform != stdenv.buildPlatform;
+in
+{
+  outputs = [
+    "out"
+  ]
+  ++ lib.optionals (hasFeature "man-pages") [
+    "man"
+  ];
+  src =
+    if overrideSrc != { } then
+      overrideSrc
+    else
+      fetchFromGitHub {
+        repo = "gnuradio";
+        owner = "gnuradio";
+        rev = "v${version}";
+        sha256 = sourceSha256;
+      };
+  nativeBuildInputs = [
+    removeReferencesTo
+  ]
+  ++ lib.flatten (
+    lib.mapAttrsToList (
+      feat: info:
+      (lib.optionals (hasFeature feat) (
+        (lib.optionals (builtins.hasAttr "native" info) info.native)
+        ++ (lib.optionals (builtins.hasAttr "pythonNative" info) info.pythonNative)
+      ))
+    ) featuresInfo
+  );
+  buildInputs = lib.flatten (
+    lib.mapAttrsToList (
+      feat: info:
+      (lib.optionals (hasFeature feat) (
+        (lib.optionals (builtins.hasAttr "runtime" info) info.runtime)
+        ++ (lib.optionals (
+          builtins.hasAttr "pythonRuntime" info && hasFeature "python-support"
+        ) info.pythonRuntime)
+      ))
+    ) featuresInfo
+  );
+  cmakeFlags = [
+    # https://pybind11.readthedocs.io/en/stable/changelog.html#version-2-13-0-june-25-2024
+    (lib.cmakeBool "CMAKE_CROSSCOMPILING" cross)
+    (lib.cmakeBool "PYBIND11_USE_CROSSCOMPILING" (cross && hasFeature "gnuradio-runtime"))
+  ]
+  ++ lib.mapAttrsToList (
+    feat: info:
+    (
+      if feat == "basic" then
+        # Abuse this unavoidable "iteration" to set this flag which we want as
+        # well - it means: Don't turn on features just because their deps are
+        # satisfied, let only our cmakeFlags decide.
+        (lib.cmakeBool "ENABLE_DEFAULT" false)
+      else
+        (lib.cmakeBool "ENABLE_${info.cmakeEnableFlag}" (hasFeature feat))
+    )
+  ) featuresInfo;
+  disallowedReferences = [
+    stdenv.cc
+    stdenv.cc.cc
+  ]
+  # If python-support is disabled, we probably don't want it referenced
+  ++ lib.optionals (!hasFeature "python-support") [ python ];
+  # Gcc references from examples
+  stripDebugList = [
+    "lib"
+    "bin"
+  ]
+  ++ lib.optionals (hasFeature "gr-audio") [ "share/gnuradio/examples/audio" ]
+  ++ lib.optionals (hasFeature "gr-uhd") [ "share/gnuradio/examples/uhd" ]
+  ++ lib.optionals (hasFeature "gr-qtgui") [ "share/gnuradio/examples/qt-gui" ];
+  postInstall =
+    ""
+    # Gcc references
+    + lib.optionalString (hasFeature "gnuradio-runtime") ''
+      remove-references-to -t ${stdenv.cc} $(readlink -f $out/lib/libgnuradio-runtime${stdenv.hostPlatform.extensions.sharedLibrary})
+    ''
+    # Clang references in InstalledDir
+    + lib.optionalString (hasFeature "gnuradio-runtime" && stdenv.hostPlatform.isDarwin) ''
+      remove-references-to -t ${stdenv.cc.cc} $(readlink -f $out/lib/libgnuradio-runtime${stdenv.hostPlatform.extensions.sharedLibrary})
+    '';
+  # NOTE: Outputs are disabled due to upstream not using GNU InstallDIrs cmake
+  # module. It's not that bad since it's a development package for most
+  # purposes. If closure size needs to be reduced, features should be disabled
+  # via an override.
+  passthru = {
+    inherit
+      hasFeature
+      versionAttr
+      features
+      featuresInfo
+      python
+      ;
+    gnuradioOlder = lib.versionOlder versionAttr.major;
+    gnuradioAtLeast = lib.versionAtLeast versionAttr.major;
+  }
+  // lib.optionalAttrs (hasFeature "gr-qtgui") {
+    inherit qt;
+  }
+  // lib.optionalAttrs (hasFeature "gnuradio-companion") {
+    inherit gtk;
+  };
+  # Wrapping is done with an external wrapper
+  dontWrapPythonPrograms = true;
+  dontWrapQtApps = true;
+  # On darwin, it requires playing with DYLD_FALLBACK_LIBRARY_PATH to make if
+  # find libgnuradio-runtim.3.*.dylib .
+  doCheck = !stdenv.hostPlatform.isDarwin;
+  preCheck = ''
+    export HOME=$(mktemp -d)
+    export QT_QPA_PLATFORM=offscreen
+  ''
+  + lib.optionalString (hasFeature "gr-qtgui") ''
+    export QT_PLUGIN_PATH="${qt.qtbase.bin}/${qt.qtbase.qtPluginPrefix}"
+  '';
+
+  meta = {
+    description = "Software Defined Radio (SDR) software";
+    mainProgram = "gnuradio-config-info";
+    longDescription = ''
+      GNU Radio is a free & open-source software development toolkit that
+      provides signal processing blocks to implement software radios. It can be
+      used with readily-available low-cost external RF hardware to create
+      software-defined radios, or without hardware in a simulation-like
+      environment. It is widely used in hobbyist, academic and commercial
+      environments to support both wireless communications research and
+      real-world radio systems.
+    '';
+    homepage = "https://www.gnuradio.org";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      doronbehar
+      bjornfor
+      fpletz
+      jiegec
+    ];
+  };
+}
diff --git a/pkgs/by-name/gn/gnuradio/unwrapped.nix b/pkgs/by-name/gn/gnuradio/unwrapped.nix
new file mode 100644
index 000000000000..ada535c53c16
--- /dev/null
+++ b/pkgs/by-name/gn/gnuradio/unwrapped.nix
@@ -0,0 +1,350 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  # Remove gcc and python references
+  removeReferencesTo,
+  pkg-config,
+  volk,
+  cppunit,
+  orc,
+  boost,
+  spdlog,
+  mpir,
+  doxygen,
+  python3,
+  codec2,
+  gsm,
+  fftwFloat,
+  alsa-lib,
+  libjack2,
+  libiio,
+  libad9361,
+  uhd,
+  SDL,
+  gsl,
+  soapysdr,
+  libsodium,
+  libsndfile,
+  libunwind,
+  thrift,
+  cppzmq,
+  # Needed only if qt-gui is disabled, from some reason
+  icu,
+  # GUI related
+  gtk3,
+  pango,
+  gobject-introspection,
+  cairo,
+  qt5,
+  libsForQt5,
+  # Features available to override, the list of them is in featuresInfo. They
+  # are all turned on by default.
+  features ? { },
+  # If one wishes to use a different src or name for a very custom build
+  overrideSrc ? { },
+  pname ? "gnuradio",
+  version ? "3.10.12.0",
+}:
+
+let
+  python = python3;
+  sourceSha256 = "sha256-489Pc6z6Ha7jkTzZSEArDQJGkWdWRDIn1uhfFyLLiCo=";
+  featuresInfo = {
+    # Needed always
+    basic = {
+      native = [
+        cmake
+        pkg-config
+        orc
+      ];
+      runtime = [
+        volk
+        boost
+        spdlog
+        mpir
+      ]
+      # when gr-qtgui is disabled, icu needs to be included, otherwise
+      # building with boost 1.7x fails
+      ++ lib.optionals (!(hasFeature "gr-qtgui")) [ icu ];
+      pythonNative = with python.pythonOnBuildForHost.pkgs; [
+        mako
+        six
+      ];
+    };
+    doxygen = {
+      native = [ doxygen ];
+      cmakeEnableFlag = "DOXYGEN";
+    };
+    man-pages = {
+      cmakeEnableFlag = "MANPAGES";
+    };
+    python-support = {
+      pythonRuntime = [ python.pkgs.six ];
+      native = [
+        python
+      ];
+      cmakeEnableFlag = "PYTHON";
+    };
+    testing-support = {
+      native = [ cppunit ];
+      cmakeEnableFlag = "TESTING";
+    };
+    post-install = {
+      cmakeEnableFlag = "POSTINSTALL";
+    };
+    gnuradio-runtime = {
+      cmakeEnableFlag = "GNURADIO_RUNTIME";
+      pythonRuntime = [
+        python.pkgs.pybind11
+      ];
+    };
+    gr-ctrlport = {
+      runtime = [
+        libunwind
+        thrift
+      ];
+      pythonRuntime = [
+        python.pkgs.thrift
+        # For gr-perf-monitorx
+        python.pkgs.matplotlib
+        python.pkgs.networkx
+      ];
+      cmakeEnableFlag = "GR_CTRLPORT";
+    };
+    gnuradio-companion = {
+      pythonRuntime = with python.pkgs; [
+        pyyaml
+        mako
+        numpy
+        pygobject3
+      ];
+      native = [
+        python.pkgs.pytest
+      ];
+      runtime = [
+        gtk3
+        pango
+        gobject-introspection
+        cairo
+        libsndfile
+      ];
+      cmakeEnableFlag = "GRC";
+    };
+    jsonyaml_blocks = {
+      pythonRuntime = [
+        python.pkgs.jsonschema
+      ];
+      cmakeEnableFlag = "JSONYAML_BLOCKS";
+    };
+    gr-blocks = {
+      cmakeEnableFlag = "GR_BLOCKS";
+      runtime = [
+        # Required to compile wavfile blocks.
+        libsndfile
+      ];
+    };
+    gr-fec = {
+      cmakeEnableFlag = "GR_FEC";
+    };
+    gr-fft = {
+      runtime = [ fftwFloat ];
+      cmakeEnableFlag = "GR_FFT";
+    };
+    gr-filter = {
+      runtime = [ fftwFloat ];
+      cmakeEnableFlag = "GR_FILTER";
+      pythonRuntime = with python.pkgs; [
+        scipy
+        pyqtgraph
+        pyqt5
+      ];
+    };
+    gr-analog = {
+      cmakeEnableFlag = "GR_ANALOG";
+    };
+    gr-digital = {
+      cmakeEnableFlag = "GR_DIGITAL";
+    };
+    gr-dtv = {
+      cmakeEnableFlag = "GR_DTV";
+    };
+    gr-audio = {
+      runtime =
+        [ ]
+        ++ lib.optionals stdenv.hostPlatform.isLinux [
+          alsa-lib
+          libjack2
+        ];
+      cmakeEnableFlag = "GR_AUDIO";
+    };
+    gr-channels = {
+      cmakeEnableFlag = "GR_CHANNELS";
+    };
+    gr-pdu = {
+      cmakeEnableFlag = "GR_PDU";
+      runtime = [
+        libiio
+        libad9361
+      ];
+    };
+    gr-iio = {
+      cmakeEnableFlag = "GR_IIO";
+      runtime = [
+        libiio
+      ];
+    };
+    common-precompiled-headers = {
+      cmakeEnableFlag = "COMMON_PCH";
+    };
+    gr-qtgui = {
+      runtime = [
+        qt5.qtbase
+        libsForQt5.qwt
+      ];
+      pythonRuntime = [ python.pkgs.pyqt5 ];
+      cmakeEnableFlag = "GR_QTGUI";
+    };
+    gr-trellis = {
+      cmakeEnableFlag = "GR_TRELLIS";
+    };
+    gr-uhd = {
+      runtime = [
+        uhd
+      ];
+      cmakeEnableFlag = "GR_UHD";
+    };
+    gr-uhd-rfnoc = {
+      runtime = [
+        uhd
+      ];
+      cmakeEnableFlag = "UHD_RFNOC";
+    };
+    gr-utils = {
+      cmakeEnableFlag = "GR_UTILS";
+      pythonRuntime = with python.pkgs; [
+        # For gr_plot
+        matplotlib
+      ];
+    };
+    gr-modtool = {
+      pythonRuntime = with python.pkgs; [
+        setuptools
+        click
+        click-plugins
+        pygccxml
+      ];
+      cmakeEnableFlag = "GR_MODTOOL";
+    };
+    gr-blocktool = {
+      cmakeEnableFlag = "GR_BLOCKTOOL";
+    };
+    gr-video-sdl = {
+      runtime = [ SDL ];
+      cmakeEnableFlag = "GR_VIDEO_SDL";
+    };
+    gr-vocoder = {
+      runtime = [
+        codec2
+        gsm
+      ];
+      cmakeEnableFlag = "GR_VOCODER";
+    };
+    gr-wavelet = {
+      cmakeEnableFlag = "GR_WAVELET";
+      runtime = [
+        gsl
+        libsodium
+      ];
+    };
+    gr-zeromq = {
+      runtime = [ cppzmq ];
+      cmakeEnableFlag = "GR_ZEROMQ";
+      pythonRuntime = [
+        # Will compile without this, but it is required by tests, and by some
+        # gr blocks.
+        python.pkgs.pyzmq
+      ];
+    };
+    gr-network = {
+      cmakeEnableFlag = "GR_NETWORK";
+    };
+    gr-soapy = {
+      cmakeEnableFlag = "GR_SOAPY";
+      runtime = [
+        soapysdr
+      ];
+    };
+  };
+  shared = (
+    import ./shared.nix {
+      inherit
+        stdenv
+        lib
+        python
+        removeReferencesTo
+        featuresInfo
+        features
+        version
+        sourceSha256
+        overrideSrc
+        fetchFromGitHub
+        ;
+      qt = qt5;
+      gtk = gtk3;
+    }
+  );
+  inherit (shared.passthru) hasFeature; # function
+in
+
+stdenv.mkDerivation (
+  finalAttrs:
+  (
+    shared
+    // {
+      inherit pname version;
+      # Will still evaluate correctly if not used here. It only helps nix-update
+      # find the right file in which version is defined.
+      inherit (shared) src;
+      patches = [
+        # Not accepted upstream, see https://github.com/gnuradio/gnuradio/pull/5227
+        ./modtool-newmod-permissions.patch
+
+        # Finding `boost_system` fails because the stub compiled library of
+        # Boost.System, which has been a header-only library since 1.69, was
+        # removed in 1.89.
+        (fetchpatch {
+          url = "https://github.com/gnuradio/gnuradio/commit/d8814e0c3ef68372e5a1093603ef602e2119cd8a.patch";
+          hash = "sha256-TQxqsce1AhSjdwaG2IP11QTeOgdJHN6cAAnznBl8eM8=";
+        })
+      ];
+      passthru = shared.passthru // {
+        # Deps that are potentially overridden and are used inside GR plugins - the same version must
+        inherit
+          uhd
+          boost
+          volk
+          libiio
+          libad9361
+          ;
+        # Used by many gnuradio modules, the same attribute is present in
+        # previous gnuradio versions where there it's log4cpp.
+        logLib = spdlog;
+        inherit (libsForQt5) qwt;
+      };
+
+      postInstall =
+        shared.postInstall
+        # This is the only python reference worth removing, if needed.
+        + lib.optionalString (!hasFeature "python-support") ''
+          remove-references-to -t ${python} $out/lib/cmake/gnuradio/GnuradioConfig.cmake
+        ''
+        + lib.optionalString (!hasFeature "python-support" && hasFeature "gnuradio-runtime") ''
+          remove-references-to -t ${python} $(readlink -f $out/lib/libgnuradio-runtime${stdenv.hostPlatform.extensions.sharedLibrary})
+          remove-references-to -t ${python.pkgs.pybind11} $out/lib/cmake/gnuradio/gnuradio-runtimeTargets.cmake
+        '';
+    }
+  )
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc70e4476e16..d6e704b578f1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8714,11 +8714,6 @@ with pkgs;
     withQt6 = true;
   };
 
-  gnuradio = callPackage ../applications/radio/gnuradio/wrapper.nix {
-    unwrapped = callPackage ../applications/radio/gnuradio {
-      python = python3;
-    };
-  };
   gnuradioPackages = recurseIntoAttrs gnuradio.pkgs;
 
   inherit (ocamlPackages) google-drive-ocamlfuse;
