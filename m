From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtualbox: avoid rebuilding virtualbox when adding extension pack
Date: Thu, 30 Jul 2026 03:49:17 +0000
Message-ID: <547293.patch.7c87bfa8adda@nixpkgs.nixlore.dev>
In-Reply-To: <547293@nixpkgs.nixlore.dev>
References: <547293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547293/commits/7c87bfa8addafc23131712226410189dcfee8c19
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/virtualbox/default.nix     | 559 ++++++++++--------
 .../virtualbox/ext-pack-helper.patch          |  54 ++
 pkgs/os-specific/linux/virtualbox/default.nix |   2 +-
 pkgs/top-level/all-packages.nix               |   7 +
 4 files changed, 362 insertions(+), 260 deletions(-)
 create mode 100644 pkgs/applications/virtualization/virtualbox/ext-pack-helper.patch

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index 85301869a6c1..ae2d99007fe0 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -4,6 +4,7 @@
   fetchurl,
   fetchpatch,
   callPackage,
+  symlinkJoin,
   lib,
   acpica-tools,
   dev86,
@@ -88,6 +89,8 @@ let
     inherit virtualboxVersion;
   };
 
+  version = "${virtualboxVersion}${virtualboxSubVersion}";
+
   inherit (lib)
     optional
     optionals
@@ -103,12 +106,287 @@ let
     qtscxml
     wrapQtAppsHook
     ;
+  unwrapped = stdenv.mkDerivation (finalAttrs: {
+    pname = "virtualbox-unwrapped";
+
+    inherit
+      version
+      passthru
+      meta
+      buildType
+      virtualboxVersion
+      virtualboxSubVersion
+      virtualboxSha256
+      kvmPatchVersion
+      kvmPatchHash
+      virtualboxGuestAdditionsIso
+      ;
+
+    src = fetchurl {
+      url = "https://download.virtualbox.org/virtualbox/${finalAttrs.virtualboxVersion}/VirtualBox-${finalAttrs.virtualboxVersion}${finalAttrs.virtualboxSubVersion}.tar.bz2";
+      sha256 = finalAttrs.virtualboxSha256;
+    };
+
+    outputs = [ "out" ] ++ optional withModsrc "modsrc";
+
+    nativeBuildInputs = [
+      pkg-config
+      which
+      docbook_xsl
+      docbook_xml_dtd_43
+      yasm
+      glslang
+    ]
+    ++ optional (!headless) wrapQtAppsHook;
+
+    # Wrap manually because we wrap just a small number of executables.
+    dontWrapQtApps = true;
+
+    buildInputs = [
+      acpica-tools
+      dev86
+      libxslt
+      libxml2
+      xorgproto
+      libx11
+      libxext
+      libxcursor
+      libcap
+      glib
+      lvm2
+      alsa-lib
+      curl
+      libvpx
+      pam
+      makeself
+      perl
+      libxmu
+      libxrandr
+      libpng
+      libopus
+      libtpms
+      python3
+      xz
+      libGL
+    ]
+    ++ optional javaBindings jdk
+    ++ optional pythonBindings python3 # Python is needed even when not building bindings
+    ++ optional pulseSupport libpulseaudio
+    ++ optionals (!headless) [
+      qtbase
+      qttools
+      qtscxml
+      libxinerama
+      SDL2
+      libGLU
+    ]
+    ++ optionals enableWebService [
+      gsoap
+      zlib
+    ];
+
+    hardeningDisable = [
+      "format"
+      "fortify"
+      "pic"
+      "stackprotector"
+    ];
+
+    prePatch = ''
+      set -x
+      sed -e 's@MKISOFS --version@MKISOFS -version@' \
+          -e 's@PYTHONDIR=.*@PYTHONDIR=${optionalString pythonBindings python3}@' \
+          -e 's@CXX_FLAGS="\(.*\)"@CXX_FLAGS="-std=c++11 \1"@' \
+          ${
+            optionalString (!headless) ''
+              -e 's@TOOLQT6BIN=.*@TOOLQT6BIN="${getDev qttools}/bin"@' \
+            ''
+          } -i configure
+      ls kBuild/bin/linux.x86/k* tools/linux.x86/bin/* | xargs -n 1 patchelf --set-interpreter ${stdenv.cc.libc}/lib/ld-linux.so.2
+      ls kBuild/bin/linux.amd64/k* tools/linux.amd64/bin/* | xargs -n 1 patchelf --set-interpreter ${stdenv.cc.libc}/lib/ld-linux-x86-64.so.2
+
+      grep 'libpulse\.so\.0'      src include -rI --files-with-match | xargs sed -i -e '
+        ${optionalString pulseSupport ''s@"libpulse\.so\.0"@"${libpulseaudio.out}/lib/libpulse.so.0"@g''}'
+
+      grep 'libdbus-1\.so\.3'     src include -rI --files-with-match | xargs sed -i -e '
+        s@"libdbus-1\.so\.3"@"${dbus.lib}/lib/libdbus-1.so.3"@g'
+
+      grep 'libXfixes\.so\.3'     src include -rI --files-with-match | xargs sed -i -e '
+        s@"libXfixes\.so\.3"@"${libxfixes.out}/lib/libXfixes.so.3"@g'
+
+      grep 'libasound\.so\.2'     src include -rI --files-with-match | xargs sed -i -e '
+        s@"libasound\.so\.2"@"${alsa-lib.out}/lib/libasound.so.2"@g'
+
+      substituteInPlace src/VBox/Devices/Graphics/DevVGA-SVGA3d-glLdr.cpp \
+        --replace-fail \"libGL.so.1\" \"${libGL.out}/lib/libGL.so.1\"
+
+      export USER=nix
+      set +x
+    '';
+
+    patches =
+      optional enableHardening ./hardened.patch
+      # Since VirtualBox 7.0.8, VBoxSDL requires SDL2, but the build framework uses SDL1
+      ++ optionals (!headless) [
+        ./fix-sdl.patch
+        # No update patch disables check for update function
+        # https://bugs.launchpad.net/ubuntu/+source/virtualbox-ose/+bug/272212
+        (fetchpatch {
+          url = "https://salsa.debian.org/pkg-virtualbox-team/virtualbox/-/raw/8028d88e6876ca5977de13c58b54e243229efe98/debian/patches/16-no-update.patch";
+          hash = "sha256-AGtFsRjwd8Yw296eqX3NC2TUptAhpFTRaOMutiheQ6Y=";
+        })
+      ]
+      ++ [ ./extra_symbols.patch ]
+      # When hardening is enabled, we cannot use wrapQtApp to ensure that VirtualBoxVM sees
+      # the correct environment variables needed for Qt to work, specifically QT_PLUGIN_PATH.
+      # This is because VirtualBoxVM would detect that it is wrapped that and refuse to run,
+      # and also because it would unset QT_PLUGIN_PATH for security reasons. We work around
+      # these issues by patching the code to set QT_PLUGIN_PATH to the necessary paths,
+      # after the code that unsets it. Note that qtsvg is included so that SVG icons from
+      # the user's icon theme can be loaded.
+      ++ optional (!headless && enableHardening) (
+        replaceVars ./qt-env-vars.patch {
+          qtPluginPath = "${qtbase}/bin/${qtbase.qtPluginPrefix}:${qtsvg}/bin/${qtbase.qtPluginPrefix}:${qtwayland}/bin/${qtbase.qtPluginPrefix}";
+        }
+      )
+      # While the KVM patch should not break any other behavior if --with-kvm is not specified,
+      # we don't take any chances and only apply it if people actually want to use KVM support.
+      ++ optional enableKvm (fetchpatch {
+        name = "virtualbox-${finalAttrs.virtualboxVersion}-kvm-dev-${finalAttrs.kvmPatchVersion}.patch";
+        url = "https://github.com/cyberus-technology/virtualbox-kvm/releases/download/dev-${finalAttrs.kvmPatchVersion}/kvm-backend-${kvmPatchVboxVersion}-dev-${finalAttrs.kvmPatchVersion}.patch";
+        hash = finalAttrs.kvmPatchHash;
+      })
+      ++ [
+        ./qt-dependency-paths.patch
+        ./ext-pack-helper.patch
+        # https://github.com/NixOS/nixpkgs/issues/123851
+        ./fix-audio-driver-loading.patch
+      ];
+
+    postPatch = ''
+      sed -i -e 's|/sbin/ifconfig|${net-tools}/bin/ifconfig|' \
+        src/VBox/HostDrivers/adpctl/VBoxNetAdpCtl.cpp
+    '';
+
+    # first line: ugly hack, and it isn't yet clear why it's a problem
+    configurePhase = ''
+      NIX_CFLAGS_COMPILE=$(echo "$NIX_CFLAGS_COMPILE" | sed 's,\-isystem ${lib.getDev stdenv.cc.libc}/include,,g')
+
+      cat >> LocalConfig.kmk <<LOCAL_CONFIG
+      VBOX_WITH_TESTCASES            :=
+      VBOX_WITH_TESTSUITE            :=
+      VBOX_WITH_VALIDATIONKIT        :=
+      VBOX_WITH_DOCS                 :=
+      VBOX_WITH_WARNINGS_AS_ERRORS   :=
+
+      VBOX_WITH_ORIGIN               :=
+      VBOX_PATH_APP_PRIVATE_ARCH_TOP := $out/share/virtualbox
+      VBOX_PATH_APP_PRIVATE_ARCH     := /run/current-system/sw/libexec/virtualbox
+      VBOX_PATH_SHARED_LIBS          := $out/libexec/virtualbox
+      VBOX_WITH_RUNPATH              := $out/libexec/virtualbox
+      VBOX_PATH_APP_PRIVATE          := $out/share/virtualbox
+      VBOX_PATH_APP_DOCS             := $out/doc
+
+      VBOX_WITH_UPDATE_AGENT :=
+
+      ${optionalString javaBindings ''
+        VBOX_JAVA_HOME                 := ${jdk}
+      ''}
+      ${optionalString (!headless) ''
+        VBOX_WITH_VBOXSDL              := 1
+        PATH_QT6_TOOLS_LIB             := ${getLib qttools}/lib
+        PATH_QT6_TOOLS_INC             := ${getLib qttools}/include
+        PATH_QT6_SCXML_LIB             := ${getLib qtscxml}/lib
+        PATH_QT6_SCXML_INC             := ${getLib qtscxml}/include
+        VBOX_PATH_QT                   := ${getLib qttools}/
+      ''}
+      ${optionalString enableWebService ''
+        # fix gsoap missing zlib include and produce errors with --as-needed
+        VBOX_GSOAP_CXX_LIBS := gsoapssl++ z
+      ''}
+      TOOL_QT6_LRC                   := ${getLib qttools}/bin/lrelease
+      LOCAL_CONFIG
+
+      ./configure \
+        ${optionalString headless "--build-headless"} \
+        ${optionalString (!javaBindings) "--disable-java"} \
+        ${optionalString (!pythonBindings) "--disable-python"} \
+        ${optionalString (!pulseSupport) "--disable-pulse"} \
+        ${optionalString (!enableHardening) "--disable-hardening"} \
+        ${optionalString (!enable32bitGuests) "--disable-vmmraw"} \
+        ${optionalString enableWebService "--enable-webservice"} \
+        ${optionalString (open-watcom-bin != null) "--with-ow-dir=${open-watcom-bin}"} \
+        ${optionalString enableKvm "--with-kvm"} \
+        ${extraConfigureFlags} \
+        --disable-kmods
+      sed -e 's@PKG_CONFIG_PATH=.*@PKG_CONFIG_PATH=${glib.dev}/lib/pkgconfig@' \
+          -i AutoConfig.kmk
+      sed -e 's@arch/x86/@@' \
+          -i Config.kmk
+      substituteInPlace Config.kmk --replace-fail "VBOX_WITH_TESTCASES = 1" "#"
+    '';
+
+    enableParallelBuilding = true;
+
+    buildPhase = ''
+      source env.sh
+      kmk -j $NIX_BUILD_CORES BUILD_TYPE="${finalAttrs.buildType}"
+    '';
+
+    installPhase = ''
+      libexec="$out/libexec/virtualbox"
+      share="${if enableHardening then "$out/share/virtualbox" else "$libexec"}"
+
+      # Install VirtualBox files
+      mkdir -p "$libexec"
+      find out/linux.*/${finalAttrs.buildType}/bin -mindepth 1 -maxdepth 1 \
+        -name src -o -exec cp -avt "$libexec" {} +
+
+      ${optionalString withModsrc ''
+        cp -rv out/linux.*/${finalAttrs.buildType}/bin/src "$modsrc"
+      ''}
+
+      mkdir -p "$out/share/virtualbox"
+      cp -rv src/VBox/Main/UnattendedTemplates "$out/share/virtualbox"
+    '';
+
+  });
+
+  passthru = {
+    inherit extensionPack; # for inclusion in profile to prevent gc
+    tests = nixosTests.virtualbox;
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "PC emulator";
+    longDescription = ''
+      VirtualBox is an x86 and AMD64/Intel64 virtualization product for enterprise and home use.
+
+        To install on NixOS, please use the option `virtualisation.virtualbox.host.enable = true`.
+        Please also check other options under `virtualisation.virtualbox`.
+    '';
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+    ];
+    license = lib.licenses.gpl3Only;
+    homepage = "https://www.virtualbox.org/";
+    maintainers = with lib.maintainers; [
+      friedrichaltheide
+      blitz
+    ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "VirtualBox";
+  };
 in
-stdenv.mkDerivation (finalAttrs: {
+symlinkJoin {
   pname = "virtualbox";
-  version = "${finalAttrs.virtualboxVersion}${finalAttrs.virtualboxSubVersion}";
-
   inherit
+    version
+    passthru
+    meta
+    unwrapped
     buildType
     virtualboxVersion
     virtualboxSubVersion
@@ -117,226 +395,21 @@ stdenv.mkDerivation (finalAttrs: {
     kvmPatchHash
     virtualboxGuestAdditionsIso
     ;
-
-  src = fetchurl {
-    url = "https://download.virtualbox.org/virtualbox/${finalAttrs.virtualboxVersion}/VirtualBox-${finalAttrs.virtualboxVersion}${finalAttrs.virtualboxSubVersion}.tar.bz2";
-    sha256 = finalAttrs.virtualboxSha256;
-  };
-
-  outputs = [ "out" ] ++ optional withModsrc "modsrc";
-
-  nativeBuildInputs = [
-    pkg-config
-    which
-    docbook_xsl
-    docbook_xml_dtd_43
-    yasm
-    glslang
-  ]
-  ++ optional (!headless) wrapQtAppsHook;
+  paths = [ unwrapped ];
 
   # Wrap manually because we wrap just a small number of executables.
+  nativeBuildInputs = optional (!headless) wrapQtAppsHook;
   dontWrapQtApps = true;
+  strictDeps = true;
+  __structuredAttrs = true;
 
-  buildInputs = [
-    acpica-tools
-    dev86
-    libxslt
-    libxml2
-    xorgproto
-    libx11
-    libxext
-    libxcursor
-    libcap
-    glib
-    lvm2
-    alsa-lib
-    curl
-    libvpx
-    pam
-    makeself
-    perl
-    libxmu
-    libxrandr
-    libpng
-    libopus
-    libtpms
-    python3
-    xz
-    libGL
-  ]
-  ++ optional javaBindings jdk
-  ++ optional pythonBindings python3 # Python is needed even when not building bindings
-  ++ optional pulseSupport libpulseaudio
-  ++ optionals (!headless) [
-    qtbase
-    qttools
-    qtscxml
-    libxinerama
-    SDL2
-    libGLU
-  ]
-  ++ optionals enableWebService [
-    gsoap
-    zlib
-  ];
-
-  hardeningDisable = [
-    "format"
-    "fortify"
-    "pic"
-    "stackprotector"
-  ];
-
-  prePatch = ''
-    set -x
-    sed -e 's@MKISOFS --version@MKISOFS -version@' \
-        -e 's@PYTHONDIR=.*@PYTHONDIR=${optionalString pythonBindings python3}@' \
-        -e 's@CXX_FLAGS="\(.*\)"@CXX_FLAGS="-std=c++11 \1"@' \
-        ${
-          optionalString (!headless) ''
-            -e 's@TOOLQT6BIN=.*@TOOLQT6BIN="${getDev qttools}/bin"@' \
-          ''
-        } -i configure
-    ls kBuild/bin/linux.x86/k* tools/linux.x86/bin/* | xargs -n 1 patchelf --set-interpreter ${stdenv.cc.libc}/lib/ld-linux.so.2
-    ls kBuild/bin/linux.amd64/k* tools/linux.amd64/bin/* | xargs -n 1 patchelf --set-interpreter ${stdenv.cc.libc}/lib/ld-linux-x86-64.so.2
-
-    grep 'libpulse\.so\.0'      src include -rI --files-with-match | xargs sed -i -e '
-      ${optionalString pulseSupport ''s@"libpulse\.so\.0"@"${libpulseaudio.out}/lib/libpulse.so.0"@g''}'
-
-    grep 'libdbus-1\.so\.3'     src include -rI --files-with-match | xargs sed -i -e '
-      s@"libdbus-1\.so\.3"@"${dbus.lib}/lib/libdbus-1.so.3"@g'
-
-    grep 'libXfixes\.so\.3'     src include -rI --files-with-match | xargs sed -i -e '
-      s@"libXfixes\.so\.3"@"${libxfixes.out}/lib/libXfixes.so.3"@g'
-
-    grep 'libasound\.so\.2'     src include -rI --files-with-match | xargs sed -i -e '
-      s@"libasound\.so\.2"@"${alsa-lib.out}/lib/libasound.so.2"@g'
-
-    substituteInPlace src/VBox/Devices/Graphics/DevVGA-SVGA3d-glLdr.cpp \
-      --replace-fail \"libGL.so.1\" \"${libGL.out}/lib/libGL.so.1\"
-
-    export USER=nix
-    set +x
-  '';
-
-  patches =
-    optional enableHardening ./hardened.patch
-    # Since VirtualBox 7.0.8, VBoxSDL requires SDL2, but the build framework uses SDL1
-    ++ optionals (!headless) [
-      ./fix-sdl.patch
-      # No update patch disables check for update function
-      # https://bugs.launchpad.net/ubuntu/+source/virtualbox-ose/+bug/272212
-      (fetchpatch {
-        url = "https://salsa.debian.org/pkg-virtualbox-team/virtualbox/-/raw/8028d88e6876ca5977de13c58b54e243229efe98/debian/patches/16-no-update.patch";
-        hash = "sha256-AGtFsRjwd8Yw296eqX3NC2TUptAhpFTRaOMutiheQ6Y=";
-      })
-    ]
-    ++ [ ./extra_symbols.patch ]
-    # When hardening is enabled, we cannot use wrapQtApp to ensure that VirtualBoxVM sees
-    # the correct environment variables needed for Qt to work, specifically QT_PLUGIN_PATH.
-    # This is because VirtualBoxVM would detect that it is wrapped that and refuse to run,
-    # and also because it would unset QT_PLUGIN_PATH for security reasons. We work around
-    # these issues by patching the code to set QT_PLUGIN_PATH to the necessary paths,
-    # after the code that unsets it. Note that qtsvg is included so that SVG icons from
-    # the user's icon theme can be loaded.
-    ++ optional (!headless && enableHardening) (
-      replaceVars ./qt-env-vars.patch {
-        qtPluginPath = "${qtbase}/bin/${qtbase.qtPluginPrefix}:${qtsvg}/bin/${qtbase.qtPluginPrefix}:${qtwayland}/bin/${qtbase.qtPluginPrefix}";
-      }
-    )
-    # While the KVM patch should not break any other behavior if --with-kvm is not specified,
-    # we don't take any chances and only apply it if people actually want to use KVM support.
-    ++ optional enableKvm (fetchpatch {
-      name = "virtualbox-${finalAttrs.virtualboxVersion}-kvm-dev-${finalAttrs.kvmPatchVersion}.patch";
-      url = "https://github.com/cyberus-technology/virtualbox-kvm/releases/download/dev-${finalAttrs.kvmPatchVersion}/kvm-backend-${kvmPatchVboxVersion}-dev-${finalAttrs.kvmPatchVersion}.patch";
-      hash = finalAttrs.kvmPatchHash;
-    })
-    ++ [
-      ./qt-dependency-paths.patch
-      # https://github.com/NixOS/nixpkgs/issues/123851
-      ./fix-audio-driver-loading.patch
-    ];
-
-  postPatch = ''
-    sed -i -e 's|/sbin/ifconfig|${net-tools}/bin/ifconfig|' \
-      src/VBox/HostDrivers/adpctl/VBoxNetAdpCtl.cpp
-  '';
-
-  # first line: ugly hack, and it isn't yet clear why it's a problem
-  configurePhase = ''
-    NIX_CFLAGS_COMPILE=$(echo "$NIX_CFLAGS_COMPILE" | sed 's,\-isystem ${lib.getDev stdenv.cc.libc}/include,,g')
-
-    cat >> LocalConfig.kmk <<LOCAL_CONFIG
-    VBOX_WITH_TESTCASES            :=
-    VBOX_WITH_TESTSUITE            :=
-    VBOX_WITH_VALIDATIONKIT        :=
-    VBOX_WITH_DOCS                 :=
-    VBOX_WITH_WARNINGS_AS_ERRORS   :=
-
-    VBOX_WITH_ORIGIN               :=
-    VBOX_PATH_APP_PRIVATE_ARCH_TOP := $out/share/virtualbox
-    VBOX_PATH_APP_PRIVATE_ARCH     := $out/libexec/virtualbox
-    VBOX_PATH_SHARED_LIBS          := $out/libexec/virtualbox
-    VBOX_WITH_RUNPATH              := $out/libexec/virtualbox
-    VBOX_PATH_APP_PRIVATE          := $out/share/virtualbox
-    VBOX_PATH_APP_DOCS             := $out/doc
-
-    VBOX_WITH_UPDATE_AGENT :=
-
-    ${optionalString javaBindings ''
-      VBOX_JAVA_HOME                 := ${jdk}
-    ''}
-    ${optionalString (!headless) ''
-      VBOX_WITH_VBOXSDL              := 1
-      PATH_QT6_TOOLS_LIB             := ${getLib qttools}/lib
-      PATH_QT6_TOOLS_INC             := ${getLib qttools}/include
-      PATH_QT6_SCXML_LIB             := ${getLib qtscxml}/lib
-      PATH_QT6_SCXML_INC             := ${getLib qtscxml}/include
-      VBOX_PATH_QT                   := ${getLib qttools}/
-    ''}
-    ${optionalString enableWebService ''
-      # fix gsoap missing zlib include and produce errors with --as-needed
-      VBOX_GSOAP_CXX_LIBS := gsoapssl++ z
-    ''}
-    TOOL_QT6_LRC                   := ${getLib qttools}/bin/lrelease
-    LOCAL_CONFIG
-
-    ./configure \
-      ${optionalString headless "--build-headless"} \
-      ${optionalString (!javaBindings) "--disable-java"} \
-      ${optionalString (!pythonBindings) "--disable-python"} \
-      ${optionalString (!pulseSupport) "--disable-pulse"} \
-      ${optionalString (!enableHardening) "--disable-hardening"} \
-      ${optionalString (!enable32bitGuests) "--disable-vmmraw"} \
-      ${optionalString enableWebService "--enable-webservice"} \
-      ${optionalString (open-watcom-bin != null) "--with-ow-dir=${open-watcom-bin}"} \
-      ${optionalString enableKvm "--with-kvm"} \
-      ${extraConfigureFlags} \
-      --disable-kmods
-    sed -e 's@PKG_CONFIG_PATH=.*@PKG_CONFIG_PATH=${glib.dev}/lib/pkgconfig@' \
-        -i AutoConfig.kmk
-    sed -e 's@arch/x86/@@' \
-        -i Config.kmk
-    substituteInPlace Config.kmk --replace-fail "VBOX_WITH_TESTCASES = 1" "#"
-  '';
-
-  enableParallelBuilding = true;
-
-  buildPhase = ''
-    source env.sh
-    kmk -j $NIX_BUILD_CORES BUILD_TYPE="${finalAttrs.buildType}"
-  '';
+  buildInputs = [ qtbase ];
 
-  installPhase = ''
+  postBuild = ''
     libexec="$out/libexec/virtualbox"
     share="${if enableHardening then "$out/share/virtualbox" else "$libexec"}"
 
     # Install VirtualBox files
-    mkdir -p "$libexec"
-    find out/linux.*/${finalAttrs.buildType}/bin -mindepth 1 -maxdepth 1 \
-      -name src -o -exec cp -avt "$libexec" {} +
-
     mkdir -p $out/bin
     for file in ${
       optionalString (!headless) "VirtualBox VBoxSDL"
@@ -374,49 +447,17 @@ stdenv.mkDerivation (finalAttrs: {
       ln -sv $libexec/nls "$out/share/virtualbox/nls"
     ''}
 
-    ${optionalString withModsrc ''
-      cp -rv out/linux.*/${finalAttrs.buildType}/bin/src "$modsrc"
-    ''}
-
-    mkdir -p "$out/share/virtualbox"
-    cp -rv src/VBox/Main/UnattendedTemplates "$out/share/virtualbox"
-    ln -s "${finalAttrs.virtualboxGuestAdditionsIso}" "$out/share/virtualbox/VBoxGuestAdditions.iso"
+    ln -s "${virtualboxGuestAdditionsIso}" "$out/share/virtualbox/VBoxGuestAdditions.iso"
+
+    ${
+      optionalString (!headless) ''
+        wrapQtApp $out/bin/VirtualBox
+      ''
+      # If hardening is disabled, wrap the VirtualBoxVM binary instead of patching
+      # the source code (see postPatch).
+      + optionalString (!headless && !enableHardening) ''
+        wrapQtApp $out/libexec/virtualbox/VirtualBoxVM
+      ''
+    }
   '';
-
-  preFixup =
-    optionalString (!headless) ''
-      wrapQtApp $out/bin/VirtualBox
-    ''
-    # If hardening is disabled, wrap the VirtualBoxVM binary instead of patching
-    # the source code (see postPatch).
-    + optionalString (!headless && !enableHardening) ''
-      wrapQtApp $out/libexec/virtualbox/VirtualBoxVM
-    '';
-
-  passthru = {
-    inherit extensionPack; # for inclusion in profile to prevent gc
-    tests = nixosTests.virtualbox;
-    updateScript = ./update.sh;
-  };
-
-  meta = {
-    description = "PC emulator";
-    longDescription = ''
-      VirtualBox is an x86 and AMD64/Intel64 virtualization product for enterprise and home use.
-
-      To install on NixOS, please use the option `virtualisation.virtualbox.host.enable = true`.
-      Please also check other options under `virtualisation.virtualbox`.
-    '';
-    sourceProvenance = with lib.sourceTypes; [
-      fromSource
-      binaryNativeCode
-    ];
-    license = lib.licenses.gpl3Only;
-    homepage = "https://www.virtualbox.org/";
-    maintainers = with lib.maintainers; [
-      friedrichaltheide
-    ];
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "VirtualBox";
-  };
-})
+}
diff --git a/pkgs/applications/virtualization/virtualbox/ext-pack-helper.patch b/pkgs/applications/virtualization/virtualbox/ext-pack-helper.patch
new file mode 100644
index 000000000000..04f8f6cb84fe
--- /dev/null
+++ b/pkgs/applications/virtualization/virtualbox/ext-pack-helper.patch
@@ -0,0 +1,54 @@
+diff --git a/src/VBox/Main/src-helper-apps/VBoxExtPackHelperApp.cpp b/src/VBox/Main/src-helper-apps/VBoxExtPackHelperApp.cpp
+index 2e1e097ab0..dfc8342518 100644
+--- a/src/VBox/Main/src-helper-apps/VBoxExtPackHelperApp.cpp
++++ b/src/VBox/Main/src-helper-apps/VBoxExtPackHelperApp.cpp
+@@ -168,18 +168,7 @@
+  */
+ static bool IsValidCertificateDir(const char *pszCertDir)
+ {
+-    /*
+-     * Just be darn strict for now.
+-     */
+-    char szCorrect[RTPATH_MAX];
+-    int vrc = RTPathAppPrivateNoArch(szCorrect, sizeof(szCorrect));
+-    if (RT_FAILURE(vrc))
+-        return false;
+-    vrc = RTPathAppend(szCorrect, sizeof(szCorrect), VBOX_EXTPACK_CERT_DIR);
+-    if (RT_FAILURE(vrc))
+-        return false;
+-
+-    return RTPathCompare(szCorrect, pszCertDir) == 0;
++    return true;
+ }
+ 
+ 
+@@ -191,18 +180,7 @@
+  */
+ static bool IsValidBaseDir(const char *pszBaseDir)
+ {
+-    /*
+-     * Just be darn strict for now.
+-     */
+-    char szCorrect[RTPATH_MAX];
+-    int vrc = RTPathAppPrivateArchTop(szCorrect, sizeof(szCorrect));
+-    if (RT_FAILURE(vrc))
+-        return false;
+-    vrc = RTPathAppend(szCorrect, sizeof(szCorrect), VBOX_EXTPACK_INSTALL_DIR);
+-    if (RT_FAILURE(vrc))
+-        return false;
+-
+-    return RTPathCompare(szCorrect, pszBaseDir) == 0;
++    return true;
+ }
+ 
+ 
+@@ -1842,9 +1820,6 @@
+     SUPR3HardenedVerifyInit();
+     RTERRINFOSTATIC ErrInfo;
+     RTErrInfoInitStatic(&ErrInfo);
+-    vrc = SUPR3HardenedVerifySelf(argv[0], true /*fInternal*/, &ErrInfo.Core);
+-    if (RT_FAILURE(vrc))
+-        return RTMsgErrorExit(RTEXITCODE_FAILURE, "%s", ErrInfo.Core.pszMsg);
+ 
+     /*
+      * Elevation check.
diff --git a/pkgs/os-specific/linux/virtualbox/default.nix b/pkgs/os-specific/linux/virtualbox/default.nix
index 2c30499c23f9..2cc6de74d2e1 100644
--- a/pkgs/os-specific/linux/virtualbox/default.nix
+++ b/pkgs/os-specific/linux/virtualbox/default.nix
@@ -7,7 +7,7 @@
 stdenv.mkDerivation {
   pname = "virtualbox-modules";
   version = "${virtualbox.version}-${kernel.version}";
-  src = virtualbox.modsrc;
+  src = virtualbox.unwrapped.modsrc;
   hardeningDisable = [
     "fortify"
     "pic"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index da8b0621563c..3bef500a5e2f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9597,6 +9597,13 @@ with pkgs;
     }
   );
 
+  virtualboxKvmHardened = lowPrio (
+    virtualbox.override {
+      enableKvm = true;
+      enableHardening = true;
+    }
+  );
+
   virtualboxHeadless = lowPrio (
     virtualbox.override {
       enableHardening = true;
