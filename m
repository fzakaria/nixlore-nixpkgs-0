From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openj9: init at 25+0.55.0
Date: Thu, 16 Oct 2025 15:26:23 +0000
Message-ID: <452632.patch.a027d4e29c0e@nixpkgs.nixlore.dev>
In-Reply-To: <452632@nixpkgs.nixlore.dev>
References: <452632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452632/commits/a027d4e29c0efb4c749966228d2577c1b1feceb5
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openj9/package.nix            | 296 ++++++++++++++++++
 .../op/openj9/patches/25/make-4.4.1.patch     |  25 ++
 .../op/openj9/patches/25/openj9-version.diff  |  17 +
 .../25/read-truststore-from-env-jdk25.patch   |  30 ++
 .../openj9/patches/25/reproducible-nls.diff   |  11 +
 .../patches/25/reproducible-version.patch     |  11 +
 pkgs/by-name/op/openj9/sources/25.json        |  21 ++
 pkgs/top-level/all-packages.nix               |   5 +
 8 files changed, 416 insertions(+)
 create mode 100644 pkgs/by-name/op/openj9/package.nix
 create mode 100644 pkgs/by-name/op/openj9/patches/25/make-4.4.1.patch
 create mode 100644 pkgs/by-name/op/openj9/patches/25/openj9-version.diff
 create mode 100644 pkgs/by-name/op/openj9/patches/25/read-truststore-from-env-jdk25.patch
 create mode 100644 pkgs/by-name/op/openj9/patches/25/reproducible-nls.diff
 create mode 100644 pkgs/by-name/op/openj9/patches/25/reproducible-version.patch
 create mode 100644 pkgs/by-name/op/openj9/sources/25.json

diff --git a/pkgs/by-name/op/openj9/package.nix b/pkgs/by-name/op/openj9/package.nix
new file mode 100644
index 000000000000..2de3a1ac8ebf
--- /dev/null
+++ b/pkgs/by-name/op/openj9/package.nix
@@ -0,0 +1,296 @@
+{
+  lib,
+  stdenv,
+  buildPackages,
+  fetchFromGitHub,
+  pkg-config,
+  jdk25,
+  autoconf,
+  cmake,
+  m4,
+  numactl,
+  nasm,
+  unzip,
+  zip,
+  alsa-lib,
+  libjpeg,
+  zlib,
+  giflib,
+  freetype,
+  harfbuzz,
+  libpng,
+  lcms,
+  openssl,
+  cups,
+  fontconfig,
+  libX11,
+  libICE,
+  libXext,
+  libXrender,
+  libXtst,
+  libXt,
+  libXi,
+  libXinerama,
+  libXcursor,
+  libXrandr,
+  libelf,
+  libdwarf,
+  fetchpatch,
+  perl,
+  pandoc,
+  gtk3,
+  glib,
+  file,
+  ensureNewerSourcesForZipFilesHook,
+  headless ? false,
+  majorVersion ? 25,
+  enableGtk ? true,
+}:
+
+let
+  sourceFile =
+    # Explicit, to make nixpkgs-vet happy
+    if majorVersion == 25 then
+      ./sources/25.json
+    else
+      throw "Unsupported Major version: ${toString majorVersion}";
+  sourceData = lib.importJSON sourceFile;
+  sources = lib.mapAttrs (_: fetchFromGitHub) sourceData;
+  inherit (sourceData) version;
+  bootstrapJdk =
+    {
+      "25" = jdk25;
+    }
+    .${toString majorVersion};
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "openj9${lib.optionalString headless "-headless"}";
+  version = "${toString majorVersion}+${version}";
+
+  src = sources.openjdk;
+
+  postUnpack = ''
+    cp -r --no-preserve=mode ${sources.openj9} $sourceRoot/openj9
+    cp -r --no-preserve=mode ${sources.omr} $sourceRoot/omr
+  '';
+
+  patches = lib.optionals (majorVersion == 25) [
+    ./patches/25/make-4.4.1.patch
+    ./patches/25/openj9-version.diff
+    # Fix build with libdwarf 2
+    (fetchpatch {
+      url = "https://github.com/eclipse-openj9/openj9-omr/commit/3619866c6c4c1b0183389fdbf18eca41e2be8f23.patch";
+      hash = "sha256-4dsurJFBfkb6bd/M933sAUFpCRM29McodkOLufzwscs=";
+      stripLen = 1;
+      extraPrefix = "omr/";
+    })
+    # From "https://code.opensuse.org/package/java-25-openj9/raw/0e2817a7edf1b5134a93e082526135e45d40b7cc/f/reproducible-version.patch";
+    ./patches/25/reproducible-version.patch
+    # Makes java*.properties files reproducible
+    ./patches/25/reproducible-nls.diff
+    ./patches/25/read-truststore-from-env-jdk25.patch
+  ];
+
+  strictDeps = true;
+  separateDebugInfo = true;
+
+  dontUseCmakeConfigure = true;
+
+  buildFlags = [ "images" ];
+
+  __structuredAttrs = true;
+
+  # -j flag is explicitly rejected by the build system:
+  #     Error: 'make -jN' is not supported, use 'make JOBS=N'
+  # Note: it does not make build sequential. Build system
+  # still runs in parallel.
+  enableParallelBuilding = false;
+
+  hardeningDisable = [
+    "fortify"
+    "format"
+  ];
+
+  depsBuildBuild = [
+    buildPackages.stdenv.cc
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    autoconf
+    cmake
+    m4
+    nasm
+    unzip
+    zip
+    perl
+    pandoc
+    ensureNewerSourcesForZipFilesHook
+  ];
+
+  buildInputs = [
+    alsa-lib
+    libjpeg
+    zlib
+    giflib
+    freetype
+    harfbuzz
+    libpng
+    lcms
+    openssl
+    cups
+    fontconfig
+    libX11
+    libICE
+    libXext
+    libXrender
+    libXtst
+    libXt
+    libXi
+    libXinerama
+    libXcursor
+    libXrandr
+    libelf
+    libdwarf
+    file
+  ]
+  ++ lib.optionals (!headless && enableGtk) [
+    gtk3
+    glib
+  ];
+
+  configurePlatforms = [
+    "build"
+    "host"
+  ];
+
+  configureFlags = [
+    # https://github.com/openjdk/jdk/blob/471f112bca715d04304cbe35c6ed63df8c7b7fee/make/autoconf/util_paths.m4#L315
+    # Ignoring value of READELF from the environment. Use command line variables instead.
+    "READELF=${stdenv.cc.targetPrefix}readelf"
+    "AR=${stdenv.cc.targetPrefix}ar"
+    "STRIP=${stdenv.cc.targetPrefix}strip"
+    "NM=${stdenv.cc.targetPrefix}nm"
+    "OBJDUMP=${stdenv.cc.targetPrefix}objdump"
+    "OBJCOPY=${stdenv.cc.targetPrefix}objcopy"
+    "--with-boot-jdk=${bootstrapJdk.home}"
+    "--disable-warnings-as-errors"
+    # Autodetection doesn't work for some reason
+    "--with-version-feature=${toString majorVersion}"
+    "--enable-unlimited-crypto"
+    "--with-native-debug-symbols=internal"
+    "--with-stdc++lib=dynamic"
+    "--with-zlib=system"
+    "--with-giflib=system"
+    "--with-version-string=${version}"
+    "--with-vendor-version-string=(nix)"
+    "--with-version-opt=nixos"
+    "--with-freetype=system"
+    "--with-harfbuzz=system"
+    "--with-libjpeg=system"
+    "--with-libpng=system"
+    "--with-lcms=system"
+    "--with-openssl=system"
+  ]
+  ++ lib.optional headless "--enable-headless-only";
+
+  env = {
+    NIX_CFLAGS_COMPILE = "-I${lib.getDev numactl}/include -Wno-error";
+    NIX_LDFLAGS = lib.concatStringsSep " " (
+      lib.optionals (!headless) [
+        "-lfontconfig"
+        "-lcups"
+        "-lXinerama"
+        "-lXrandr"
+        "-lmagic"
+      ]
+      ++ lib.optionals (!headless && enableGtk) [
+        "-lgtk-3"
+        "-lgio-2.0"
+      ]
+    );
+  };
+
+  preConfigure =
+    # Set number of jobs to use when building.
+    ''
+      configureFlags+=("--with-jobs=''${NIX_BUILD_CORES}")
+    '';
+
+  doCheck = false;
+
+  postPatch = ''
+    chmod +x configure
+    patchShebangs --build configure
+    chmod +x make/scripts/*.{template,sh,pl}
+    patchShebangs --build make/scripts
+
+    substituteInPlace closed/autoconf/custom-hook.m4 \
+      --replace-fail '/usr/include/numa.h' '${lib.getDev numactl}/include/numa.h' \
+      --replace-fail '/usr/include/numaif.h' '${lib.getDev numactl}/include/numaif.h'
+
+    substituteInPlace closed/OpenJ9.gmk \
+      --replace-fail 'OPENJ9_TAG := $(shell $(GIT) -C $(OPENJ9_TOPDIR) describe --exact-match HEAD 2>/dev/null)' 'OPENJ9_TAG := ${sources.openjdk.tag}'
+  '';
+
+  installPhase = ''
+    mkdir -p $out/lib
+    mv build/*/images/jdk $out/lib/openjdk
+  ''
+  # Remove some broken manpages.
+  + ''
+    rm -rf $out/lib/openjdk/man/ja*
+  ''
+  # Mirror some stuff in top-level.
+  + ''
+    mkdir -p $out/share
+    ln -s $out/lib/openjdk/bin $out/bin
+    ln -s $out/lib/openjdk/include $out/include
+    ln -s $out/lib/openjdk/man $out/share/man
+  ''
+  # IDEs use the provided src.zip to navigate the Java codebase (https://github.com/NixOS/nixpkgs/pull/95081)
+  + ''
+    ln -s $out/lib/openjdk/lib/src.zip $out/lib/src.zip
+  ''
+  # jni.h expects jni_md.h to be in the header search path.
+  + ''
+    ln -s $out/include/linux/*_md.h $out/include/
+  ''
+  # Remove crap from the installation.
+  + ''
+    rm -rf $out/lib/openjdk/demo
+  ''
+  + lib.optionalString headless ''
+    rm $out/lib/openjdk/lib/{libjsound,libfontmanager}.so
+  '';
+
+  preFixup =
+    # Set JAVA_HOME automatically.
+    ''
+      mkdir -p $out/nix-support
+      cat <<EOF > $out/nix-support/setup-hook
+      if [ -z "\''${JAVA_HOME-}" ]; then export JAVA_HOME=$out/lib/openjdk; fi
+      EOF
+    '';
+
+  disallowedReferences = [ bootstrapJdk ];
+
+  passthru = {
+    home = "${finalAttrs.finalPackage}/lib/openjdk";
+  };
+
+  meta = {
+    description = "Java Development Kit ${toString majorVersion} with Eclipse OpenJ9 JVM implemenation";
+    homepage = "https://eclipse.dev/openj9/";
+    license = with lib.licenses; [
+      gpl2Only
+      classpathException20
+    ];
+    maintainers = with lib.maintainers; [
+      marie
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "java";
+  };
+})
diff --git a/pkgs/by-name/op/openj9/patches/25/make-4.4.1.patch b/pkgs/by-name/op/openj9/patches/25/make-4.4.1.patch
new file mode 100644
index 000000000000..980eed347ce4
--- /dev/null
+++ b/pkgs/by-name/op/openj9/patches/25/make-4.4.1.patch
@@ -0,0 +1,25 @@
+diff --git a/make/PreInit.gmk b/make/PreInit.gmk
+index 3df44308dd..490d7c24e9 100644
+--- a/make/PreInit.gmk
++++ b/make/PreInit.gmk
+@@ -60,13 +60,19 @@
+ # Extract non-global targets that require a spec file.
+ CALLED_SPEC_TARGETS := $(filter-out $(ALL_GLOBAL_TARGETS), $(CALLED_TARGETS))
+ 
++# GNU make-4.4 (and later) include not just single-letter form of the
++# options MAKEFILES but also long for and even some of the arguments.
++# Skip long form and use only short form:
++#     MAKEFLAGS=' --debug=basic -- LOG=trace ...'
++MAKEFLAGS_SINGLE_LETTER := $(firstword -$(MAKEFLAGS))
++
+ # If we have only global targets, or if we are called with -qp (assuming an
+ # external part, e.g. bash completion, is trying to understand our targets),
+ # we will skip SPEC location and the sanity checks.
+ ifeq ($(CALLED_SPEC_TARGETS), )
+   SKIP_SPEC := true
+ endif
+-ifeq ($(findstring p, $(MAKEFLAGS))$(findstring q, $(MAKEFLAGS)), pq)
++ifeq ($(findstring p, $(MAKEFLAGS_SINGLE_LETTER))$(findstring q, $(MAKEFLAGS_SINGLE_LETTER)), pq)
+   SKIP_SPEC := true
+ endif
+ 
diff --git a/pkgs/by-name/op/openj9/patches/25/openj9-version.diff b/pkgs/by-name/op/openj9/patches/25/openj9-version.diff
new file mode 100644
index 000000000000..96c11ae14625
--- /dev/null
+++ b/pkgs/by-name/op/openj9/patches/25/openj9-version.diff
@@ -0,0 +1,17 @@
+diff --git a/closed/OpenJ9.gmk b/closed/OpenJ9.gmk
+index cf7492a33..6c3087942 100644
+--- a/closed/OpenJ9.gmk
++++ b/closed/OpenJ9.gmk
+@@ -61,9 +61,9 @@ define ShowVersions
+ 	@$(PRINTF) "    %-$(VersionLabelWidth)s - %s\n" $(VersionPairs)
+ endef # ShowVersions
+ 
+-$(call GetVersion, openjdk,  OPENJDK_SHA,   $(TOPDIR),           required)
+-$(call GetVersion, openj9,   OPENJ9_SHA,    $(OPENJ9_TOPDIR),    required)
+-$(call GetVersion, omr,      OPENJ9OMR_SHA, $(OPENJ9OMR_TOPDIR), required)
++$(call GetVersion, openjdk,  OPENJDK_SHA,   $(TOPDIR))
++$(call GetVersion, openj9,   OPENJ9_SHA,    $(OPENJ9_TOPDIR))
++$(call GetVersion, omr,      OPENJ9OMR_SHA, $(OPENJ9OMR_TOPDIR))
+ $(call GetVersion, openssl,  OPENSSL_SHA,   $(OPENSSL_DIR))
+ $(call GetVersion, vendor,   VENDOR_SHA,    $(VENDOR_TOPDIR))
+ 
diff --git a/pkgs/by-name/op/openj9/patches/25/read-truststore-from-env-jdk25.patch b/pkgs/by-name/op/openj9/patches/25/read-truststore-from-env-jdk25.patch
new file mode 100644
index 000000000000..7ca74359c529
--- /dev/null
+++ b/pkgs/by-name/op/openj9/patches/25/read-truststore-from-env-jdk25.patch
@@ -0,0 +1,30 @@
+--- a/src/java.base/share/classes/sun/security/ssl/TrustStoreManager.java	2017-06-26 21:48:25.000000000 -0400
++++ b/src/java.base/share/classes/sun/security/ssl/TrustStoreManager.java	2017-07-05 20:45:57.491295030 -0400
+@@ -71,6 +71,7 @@
+      *
+      * The preference of the default trusted KeyStore is:
+      *    javax.net.ssl.trustStore
++     *    system environment variable JAVAX_NET_SSL_TRUSTSTORE
+      *    jssecacerts
+      *    cacerts
+      */
+@@ -125,7 +126,8 @@
+         static TrustStoreDescriptor run() {
+             // Get the system properties for trust store.
+             String storePropName = System.getProperty(
+-                    "javax.net.ssl.trustStore", jsseDefaultStore);
++                    "javax.net.ssl.trustStore",
++                    System.getenv("JAVAX_NET_SSL_TRUSTSTORE"));
+             String storePropType = System.getProperty(
+                     "javax.net.ssl.trustStoreType",
+                     KeyStore.getDefaultType());
+@@ -137,6 +139,9 @@
+             String temporaryName = "";
+             File temporaryFile = null;
+             long temporaryTime = 0L;
++            if (storePropName == null) {
++                storePropName = jsseDefaultStore;
++            }
+             if (!"NONE".equals(storePropName)) {
+                 String[] fileNames =
+                         new String[] {storePropName, defaultStore};
diff --git a/pkgs/by-name/op/openj9/patches/25/reproducible-nls.diff b/pkgs/by-name/op/openj9/patches/25/reproducible-nls.diff
new file mode 100644
index 000000000000..4770f8b027c3
--- /dev/null
+++ b/pkgs/by-name/op/openj9/patches/25/reproducible-nls.diff
@@ -0,0 +1,11 @@
+--- a/openj9/runtime/CMakeLists.txt
++++ b/openj9/runtime/CMakeLists.txt
+@@ -146,7 +146,7 @@ file(GLOB_RECURSE nls_files "${CMAKE_CURRENT_SOURCE_DIR}/nls/*.nls")
+ add_custom_command(
+ 	OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/nls.stamp"
+ 	DEPENDS j9nls ${nls_files}
+-	COMMAND "${Java_JAVA_EXECUTABLE}" -cp "$<TARGET_PROPERTY:j9nls,JAR_FILE>" com.ibm.oti.NLSTool.J9NLS -source "${CMAKE_CURRENT_SOURCE_DIR}"
++	COMMAND "${Java_JAVA_EXECUTABLE}" -Djava.properties.date=reproducibility -cp "$<TARGET_PROPERTY:j9nls,JAR_FILE>" com.ibm.oti.NLSTool.J9NLS -source "${CMAKE_CURRENT_SOURCE_DIR}"
+ 	COMMAND "${CMAKE_COMMAND}" -E touch "${CMAKE_CURRENT_BINARY_DIR}/nls.stamp"
+ 	COMMENT "Generating NLS files"
+ 	VERBATIM
diff --git a/pkgs/by-name/op/openj9/patches/25/reproducible-version.patch b/pkgs/by-name/op/openj9/patches/25/reproducible-version.patch
new file mode 100644
index 000000000000..67d8af5780ac
--- /dev/null
+++ b/pkgs/by-name/op/openj9/patches/25/reproducible-version.patch
@@ -0,0 +1,11 @@
+--- a/omr/tools/compiler/scripts/generateVersion.pl
++++ b/omr/tools/compiler/scripts/generateVersion.pl
+@@ -39,7 +39,7 @@ if (defined $ENV{"TR_BUILD_NAME"}) {
+     # FIXME: try to include a workspace name too
+     # Optionally, check if the user has defined $USER_TR_VERSION, and incorporate
+     # too.
+-    my $time = POSIX::strftime("%Y%m%d_%H%M", localtime($^T));
++    my $time = POSIX::strftime("%Y%m%d_%H%M", localtime($ENV{SOURCE_DATE_EPOCH} || $^T));
+     $snapshot_name = $rel . "_" . $time . "_" . $ENV{LOGNAME};
+ }
+ 
diff --git a/pkgs/by-name/op/openj9/sources/25.json b/pkgs/by-name/op/openj9/sources/25.json
new file mode 100644
index 000000000000..9c775a0200e4
--- /dev/null
+++ b/pkgs/by-name/op/openj9/sources/25.json
@@ -0,0 +1,21 @@
+{
+  "version": "0.55.0",
+  "openjdk": {
+    "owner": "ibmruntimes",
+    "repo": "openj9-openjdk-jdk25",
+    "tag": "openj9-0.55.0",
+    "hash": "sha256-hZXlmebTYwfkBNbM0q7DhfRSNKvUUplWFcwp/nXXhgk="
+  },
+  "openj9": {
+    "owner": "eclipse-openj9",
+    "repo": "openj9",
+    "tag": "openj9-0.55.0",
+    "hash": "sha256-PlSLDCSOfH4pnV6cPzaOjn6X9wHtY8YMh9ClHpr0nlQ="
+  },
+  "omr": {
+    "owner": "eclipse-openj9",
+    "repo": "openj9-omr",
+    "tag": "openj9-0.55.0",
+    "hash": "sha256-hFW91Zy9hj6BW+4g9Ept4Z8fGLgxIpJARBFbTmKjokQ="
+  }
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a2c59749b7bc..80664d02217f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5164,6 +5164,11 @@ with pkgs;
   graalvmPackages = recurseIntoAttrs (callPackage ../development/compilers/graalvm { });
   buildGraalvmNativeImage = callPackage ../build-support/build-graalvm-native-image { };
 
+  openj9_headless = openj9.override { headless = true; };
+
+  openj9_25 = openj9;
+  openj9_25_headless = openj9_headless;
+
   openshot-qt = libsForQt5.callPackage ../applications/video/openshot-qt { };
 
   inherit (callPackage ../development/compilers/julia { })
