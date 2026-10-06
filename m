From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnuradio: remove shared.nix
Date: Tue, 06 Oct 2026 16:39:55 +0000
Message-ID: <570936.patch.0d756d04fd50@nixpkgs.nixlore.dev>
In-Reply-To: <570936@nixpkgs.nixlore.dev>
References: <570936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570936/commits/0d756d04fd50672a899f975ab1db2af44078ee34
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a few years now, there's no need to maintain two separate
gnuradio attributes, so remove the shared.nix hassle.
---
 pkgs/applications/radio/gnuradio/default.nix | 273 +++++++++++++------
 pkgs/applications/radio/gnuradio/shared.nix  | 167 ------------
 2 files changed, 196 insertions(+), 244 deletions(-)
 delete mode 100644 pkgs/applications/radio/gnuradio/shared.nix

diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index fee07f5d325e..006deac6b5ea 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -277,84 +277,203 @@ let
       ];
     };
   };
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
+  hasFeature = feat: (if builtins.hasAttr feat features then features.${feat} else true);
+  versionAttr = {
+    major = builtins.concatStringsSep "." (lib.take 2 (lib.splitVersion version));
+    minor = builtins.elemAt (lib.splitVersion version) 2;
+    patch = builtins.elemAt (lib.splitVersion version) 3;
+  };
+  cross = stdenv.hostPlatform != stdenv.buildPlatform;
 in
 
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
-        # Needed for the patch below to be able to apply
-        (fetchpatch {
-          url = "https://github.com/gnuradio/gnuradio/commit/56d230fd33fa2e8d6dc3685c9545589f21a6a1fd.patch";
-          hash = "sha256-N6Y7B1EJKQxWlpu3E7sjNgivva8+x0V2DlBQMXYLXbA=";
-        })
-        # Fixes a test failing due to precision. See:
-        # https://github.com/gnuradio/gnuradio/pull/8181
-        (fetchpatch {
-          url = "https://github.com/gnuradio/gnuradio/commit/aee9fd3f79389c4282a98e8d62c8405c73fd91df.patch";
-          hash = "sha256-UtYAJqqmydGs2EP4JOTGrQ6OgvL/jwGVwlhG4xxj8SU=";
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
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname version;
+  src =
+    if overrideSrc != { } then
+      overrideSrc
+    else
+      fetchFromGitHub {
+        repo = "gnuradio";
+        owner = "gnuradio";
+        rev = "v${version}";
+        sha256 = sourceSha256;
       };
 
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
+  patches = [
+    # Not accepted upstream, see https://github.com/gnuradio/gnuradio/pull/5227
+    ./modtool-newmod-permissions.patch
+
+    # Finding `boost_system` fails because the stub compiled library of
+    # Boost.System, which has been a header-only library since 1.69, was
+    # removed in 1.89.
+    (fetchpatch {
+      url = "https://github.com/gnuradio/gnuradio/commit/d8814e0c3ef68372e5a1093603ef602e2119cd8a.patch";
+      hash = "sha256-TQxqsce1AhSjdwaG2IP11QTeOgdJHN6cAAnznBl8eM8=";
+    })
+    # Needed for the patch below to be able to apply
+    (fetchpatch {
+      url = "https://github.com/gnuradio/gnuradio/commit/56d230fd33fa2e8d6dc3685c9545589f21a6a1fd.patch";
+      hash = "sha256-N6Y7B1EJKQxWlpu3E7sjNgivva8+x0V2DlBQMXYLXbA=";
+    })
+    # Fixes a test failing due to precision. See:
+    # https://github.com/gnuradio/gnuradio/pull/8181
+    (fetchpatch {
+      url = "https://github.com/gnuradio/gnuradio/commit/aee9fd3f79389c4282a98e8d62c8405c73fd91df.patch";
+      hash = "sha256-UtYAJqqmydGs2EP4JOTGrQ6OgvL/jwGVwlhG4xxj8SU=";
+    })
+  ];
+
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
+
+  passthru = {
+    # Deps that are potentially overridden and are used inside GR plugins - the same version must
+    inherit
+      uhd
+      boost
+      volk
+      libiio
+      libad9361
+      python
+      ;
+    # Used by many gnuradio modules, the same attribute is present in
+    # previous gnuradio versions where there it's log4cpp.
+    logLib = spdlog;
+    inherit (libsForQt5) qwt;
+    # Inherit functions and Nix attribute sets
+    inherit
+      hasFeature
+      versionAttr
+      features
+      featuresInfo
+      ;
+    gnuradioOlder = lib.versionOlder versionAttr.major;
+    gnuradioAtLeast = lib.versionAtLeast versionAttr.major;
+  }
+  // lib.optionalAttrs (hasFeature "gr-qtgui") {
+    qt = qt5;
+  }
+  // lib.optionalAttrs (hasFeature "gnuradio-companion") {
+    gtk = gtk3;
+  };
+
+  # Wrapping is done with an external wrapper
+  dontWrapPythonPrograms = true;
+  dontWrapQtApps = true;
+
+  postInstall =
+    ""
+    # Gcc references
+    + lib.optionalString (hasFeature "gnuradio-runtime") ''
+      remove-references-to -t ${stdenv.cc} $(readlink -f $out/lib/libgnuradio-runtime${stdenv.hostPlatform.extensions.sharedLibrary})
+    ''
+    # Clang references in InstalledDir
+    + lib.optionalString (hasFeature "gnuradio-runtime" && stdenv.hostPlatform.isDarwin) ''
+      remove-references-to -t ${stdenv.cc.cc} $(readlink -f $out/lib/libgnuradio-runtime${stdenv.hostPlatform.extensions.sharedLibrary})
+    ''
+    # This is the only python reference worth removing, if needed.
+    + lib.optionalString (!hasFeature "python-support") ''
+      remove-references-to -t ${python} $out/lib/cmake/gnuradio/GnuradioConfig.cmake
+    ''
+    + lib.optionalString (!hasFeature "python-support" && hasFeature "gnuradio-runtime") ''
+      remove-references-to -t ${python} $(readlink -f $out/lib/libgnuradio-runtime${stdenv.hostPlatform.extensions.sharedLibrary})
+      remove-references-to -t ${python.pkgs.pybind11} $out/lib/cmake/gnuradio/gnuradio-runtimeTargets.cmake
+    '';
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
+
+  # NOTE: Other outputs are disabled due to upstream not using GNU InstallDIrs
+  # cmake  module. It's not that bad since it's a development package for most
+  # purposes. If closure size needs to be reduced, features should be disabled
+  # via an override.
+  outputs = [
+    "out"
+  ]
+  ++ lib.optionals (hasFeature "man-pages") [
+    "man"
+  ];
+
+  # On darwin, it requires playing with DYLD_FALLBACK_LIBRARY_PATH to make if
+  # find libgnuradio-runtim.3.*.dylib .
+  doCheck = !stdenv.hostPlatform.isDarwin;
+  preCheck = ''
+    export HOME=$(mktemp -d)
+    export QT_QPA_PLATFORM=offscreen
+  ''
+  + lib.optionalString (hasFeature "gr-qtgui") ''
+    export QT_PLUGIN_PATH="${qt5.qtbase.bin}/${qt5.qtbase.qtPluginPrefix}"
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
+})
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
