From: "Masato" <tael43@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ardour: add aarch64-darwin support
Date: Sun, 22 Mar 2026 07:33:12 +0000
Message-ID: <502132.patch.5d175ff6aa25@nixpkgs.nixlore.dev>
In-Reply-To: <502132@nixpkgs.nixlore.dev>
References: <502132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502132/commits/5d175ff6aa255aeab0a9bb276041ea69e491a102
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/ardour/ardour-lv2-stack.nix   | 144 ++++++
 pkgs/by-name/ar/ardour/arm64-fix.patch        |  26 +
 pkgs/by-name/ar/ardour/aubio-darwin.nix       |  56 +++
 .../by-name/ar/ardour/copy-tree-macho-deps.py |  65 +++
 .../ar/ardour/libwebsockets-darwin.nix        |  50 ++
 pkgs/by-name/ar/ardour/package.nix            | 467 ++++++++++++++----
 .../ar/ardour/vamp-plugin-sdk-darwin.nix      |  55 +++
 7 files changed, 773 insertions(+), 90 deletions(-)
 create mode 100644 pkgs/by-name/ar/ardour/ardour-lv2-stack.nix
 create mode 100644 pkgs/by-name/ar/ardour/arm64-fix.patch
 create mode 100644 pkgs/by-name/ar/ardour/aubio-darwin.nix
 create mode 100644 pkgs/by-name/ar/ardour/copy-tree-macho-deps.py
 create mode 100644 pkgs/by-name/ar/ardour/libwebsockets-darwin.nix
 create mode 100644 pkgs/by-name/ar/ardour/vamp-plugin-sdk-darwin.nix

diff --git a/pkgs/by-name/ar/ardour/ardour-lv2-stack.nix b/pkgs/by-name/ar/ardour/ardour-lv2-stack.nix
new file mode 100644
index 000000000000..cf504de05ba0
--- /dev/null
+++ b/pkgs/by-name/ar/ardour/ardour-lv2-stack.nix
@@ -0,0 +1,144 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fixDarwinDylibNames,
+  libsndfile,
+  pkg-config,
+  python311,
+}:
+let
+  mkWafPackage =
+    {
+      pname,
+      version,
+      url,
+      hash,
+      buildInputs ? [ ],
+      configureArgs ? "",
+      meta ? { },
+    }:
+    stdenv.mkDerivation {
+      inherit pname version buildInputs meta;
+
+      src = fetchurl {
+        inherit url hash;
+      };
+
+      strictDeps = true;
+
+      nativeBuildInputs = [
+        fixDarwinDylibNames
+        pkg-config
+        python311
+      ];
+
+      postPatch = ''
+        patchShebangs .
+      '';
+
+      configurePhase = ''
+        runHook preConfigure
+        python3 ./waf configure --prefix="$out" ${configureArgs}
+        runHook postConfigure
+      '';
+
+      buildPhase = ''
+        runHook preBuild
+        python3 ./waf build -j"$NIX_BUILD_CORES"
+        runHook postBuild
+      '';
+
+      installPhase = ''
+        runHook preInstall
+        python3 ./waf install
+        runHook postInstall
+      '';
+    };
+in
+rec {
+  lv2 = mkWafPackage {
+    pname = "lv2";
+    version = "1.18.2-g611759d";
+    url = "https://ardour.org/files/deps/lv2-1.18.2-g611759d.tar.bz2";
+    hash = "sha256-4PFSo9cxD3/BwjOixkazGdRhWoIe/im/dEkoPLN8cM4=";
+    configureArgs = "--lv2dir=$out/lib/lv2 --no-plugins";
+    meta = {
+      description = "Ardour-pinned LV2 specification bundle";
+      homepage = "https://ardour.org/";
+      license = lib.licenses.mit;
+      platforms = [ "aarch64-darwin" ];
+    };
+  };
+
+  serd = mkWafPackage {
+    pname = "serd";
+    version = "0.30.11-g36f1cecc";
+    url = "https://ardour.org/files/deps/serd-0.30.11-g36f1cecc.tar.bz2";
+    hash = "sha256-dq/phRE1HDxQAQ2fFFz9HxC1SpVly3iJ8MpRWNqAZZg=";
+    configureArgs = "--no-utils";
+    meta = {
+      description = "Ardour-pinned RDF syntax library";
+      homepage = "https://ardour.org/";
+      license = lib.licenses.isc;
+      platforms = [ "aarch64-darwin" ];
+    };
+  };
+
+  sord = mkWafPackage {
+    pname = "sord";
+    version = "0.16.9-gd2efdb2";
+    url = "https://ardour.org/files/deps/sord-0.16.9-gd2efdb2.tar.bz2";
+    hash = "sha256-QBaPwI87Rf4syXi/OisUYH3IvixZWYvKwVI8vlm5uho=";
+    buildInputs = [ serd ];
+    configureArgs = "--no-utils";
+    meta = {
+      description = "Ardour-pinned in-memory RDF store";
+      homepage = "https://ardour.org/";
+      license = [
+        lib.licenses.bsd0
+        lib.licenses.isc
+      ];
+      platforms = [ "aarch64-darwin" ];
+    };
+  };
+
+  sratom = mkWafPackage {
+    pname = "sratom";
+    version = "0.6.8-gc46452c";
+    url = "https://ardour.org/files/deps/sratom-0.6.8-gc46452c.tar.bz2";
+    hash = "sha256-nKJYiJZNBi/pxzkOI/yw3iFdoPQzzgMujlcK2b13Ltk=";
+    buildInputs = [
+      lv2
+      serd
+      sord
+    ];
+    meta = {
+      description = "Ardour-pinned LV2 atom serialisation library";
+      homepage = "https://ardour.org/";
+      license = lib.licenses.mit;
+      platforms = [ "aarch64-darwin" ];
+    };
+  };
+
+  lilv = mkWafPackage {
+    pname = "lilv";
+    version = "0.24.13-g71a2ff5";
+    url = "https://ardour.org/files/deps/lilv-0.24.13-g71a2ff5.tar.bz2";
+    hash = "sha256-/TBT90TQS71yr/hUlXb8EVSZ/YBtoPMtHuO572Wh53w=";
+    buildInputs = [
+      lv2
+      serd
+      sord
+      sratom
+      libsndfile
+    ];
+    configureArgs = "--no-utils --no-bindings";
+    meta = {
+      description = "Ardour-pinned LV2 host support library";
+      homepage = "https://ardour.org/";
+      license = lib.licenses.mit;
+      platforms = [ "aarch64-darwin" ];
+    };
+  };
+}
diff --git a/pkgs/by-name/ar/ardour/arm64-fix.patch b/pkgs/by-name/ar/ardour/arm64-fix.patch
new file mode 100644
index 000000000000..d88b86356374
--- /dev/null
+++ b/pkgs/by-name/ar/ardour/arm64-fix.patch
@@ -0,0 +1,26 @@
+diff --git a/wscript b/wscript
+index 514f1f2b44..ed125c7aef 100644
+--- a/wscript
++++ b/wscript
+@@ -1070,15 +1070,12 @@ def configure(conf):
+         #conf.env.append_value('LINKFLAGS_OSX', "-sysroot /Developer/SDKs/MacOSX10.4u.sdk")
+         #conf.env.append_value('LINKFLAGS_OSX', "-sysroot /Developer/SDKs/MacOSX10.4u.sdk")
+ 
+-        conf.env.append_value('CXXFLAGS_OSX', "-msse")
+-        conf.env.append_value('CFLAGS_OSX', "-msse")
+-        conf.env.append_value('CXXFLAGS_OSX', "-msse2")
+-        conf.env.append_value('CFLAGS_OSX', "-msse2")
+-        #
+-        #       TODO: The previous sse flags NEED to be based
+-        #       off processor type.  Need to add in a check
+-        #       for that.
+-        #
++        if not Options.options.arm64 and PLATFORM.uname()[4] not in ['arm64', 'aarch64']:
++            conf.env.append_value('CXXFLAGS_OSX', "-msse")
++            conf.env.append_value('CFLAGS_OSX', "-msse")
++            conf.env.append_value('CXXFLAGS_OSX', "-msse2")
++            conf.env.append_value('CFLAGS_OSX', "-msse2")
++
+         conf.env.append_value('LINKFLAGS_OSX', ['-framework', 'AppKit'])
+         conf.env.append_value('LINKFLAGS_OSX', ['-framework', 'CoreAudio'])
+         conf.env.append_value('LINKFLAGS_OSX', ['-framework', 'CoreAudioKit'])
diff --git a/pkgs/by-name/ar/ardour/aubio-darwin.nix b/pkgs/by-name/ar/ardour/aubio-darwin.nix
new file mode 100644
index 000000000000..751bdcb75e72
--- /dev/null
+++ b/pkgs/by-name/ar/ardour/aubio-darwin.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  apple-sdk,
+  fftw,
+  libjack2,
+  libsamplerate,
+  libsndfile,
+  pkg-config,
+  python311,
+  wafHook,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "aubio";
+  version = "0.4.9";
+
+  src = fetchurl {
+    url = "https://aubio.org/pub/aubio-${finalAttrs.version}.tar.bz2";
+    sha256 = "1npks71ljc48w6858l9bq30kaf5nph8z0v61jkfb70xb9np850nl";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    python311
+    wafHook
+  ];
+
+  buildInputs = [
+    apple-sdk
+    fftw
+    libjack2
+    libsamplerate
+    libsndfile
+  ];
+
+  strictDeps = true;
+  wafFlags = lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) "--disable-tests";
+
+  postPatch = ''
+    substituteInPlace waflib/*.py \
+      --replace "m='rU" "m='r" \
+      --replace "'rU'" "'r'"
+  '';
+
+  meta = {
+    description = "Library for audio labelling";
+    homepage = "https://aubio.org/";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [
+      marcweber
+      fpletz
+    ];
+    platforms = [ "aarch64-darwin" ];
+  };
+})
diff --git a/pkgs/by-name/ar/ardour/copy-tree-macho-deps.py b/pkgs/by-name/ar/ardour/copy-tree-macho-deps.py
new file mode 100644
index 000000000000..12cd755433aa
--- /dev/null
+++ b/pkgs/by-name/ar/ardour/copy-tree-macho-deps.py
@@ -0,0 +1,65 @@
+import os
+import shutil
+import subprocess
+from collections import deque
+
+
+ardour_lib = os.environ["ardourLib"]
+bundled_dir = os.environ["bundledLibDir"]
+out_root = os.environ["out"]
+
+
+def is_macho(path: str) -> bool:
+    try:
+        output = subprocess.check_output(["file", "-b", path], text=True)
+    except subprocess.CalledProcessError:
+        return False
+    return "Mach-O" in output
+
+
+def macho_deps(path: str) -> list[str]:
+    output = subprocess.check_output(["otool", "-L", path], text=True)
+    deps: list[str] = []
+    for line in output.splitlines()[1:]:
+        line = line.strip()
+        if not line:
+            continue
+        deps.append(line.split(" ", 1)[0])
+    return deps
+
+
+def should_bundle(dep: str) -> bool:
+    return (
+        dep.startswith("/nix/store/")
+        and not dep.startswith(out_root + "/")
+        and not dep.startswith("/System/Library/")
+        and not dep.startswith("/usr/lib/")
+    )
+
+
+queue = deque()
+seen: set[str] = set()
+
+for root, _, files in os.walk(ardour_lib):
+    for name in files:
+        path = os.path.join(root, name)
+        if is_macho(path):
+            queue.append(path)
+
+while queue:
+    path = queue.popleft()
+    if path in seen:
+        continue
+    seen.add(path)
+    if not is_macho(path):
+        continue
+
+    for dep in macho_deps(path):
+        if not should_bundle(dep):
+            continue
+
+        target = os.path.join(bundled_dir, os.path.basename(dep))
+        if not os.path.exists(target):
+            shutil.copy2(dep, target)
+            os.chmod(target, os.stat(target).st_mode | 0o200)
+            queue.append(target)
diff --git a/pkgs/by-name/ar/ardour/libwebsockets-darwin.nix b/pkgs/by-name/ar/ardour/libwebsockets-darwin.nix
new file mode 100644
index 000000000000..ddf58225fb74
--- /dev/null
+++ b/pkgs/by-name/ar/ardour/libwebsockets-darwin.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  libuv,
+  openssl,
+  zlib,
+}:
+stdenv.mkDerivation rec {
+  pname = "libwebsockets";
+  version = "4.3.0-14";
+
+  src = fetchurl {
+    url = "https://ardour.org/files/deps/libwebsockets-${version}.tar.gz";
+    hash = "sha256-kp3gkOE6NnGfxN8E2tKmZ+/2lJh7wmvdXwHWk3TpBxA=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    libuv
+    openssl
+    zlib
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+    "-DDISABLE_WERROR=ON"
+    "-DLWS_BUILD_HASH=no_hash"
+    "-DLWS_LINK_TESTAPPS_DYNAMIC=ON"
+    "-DLWS_WITH_IPV6=ON"
+    "-DLWS_WITH_PLUGINS=ON"
+    "-DLWS_WITH_SOCKS5=ON"
+    "-DLWS_WITH_STATIC=OFF"
+    "-DLWS_WITHOUT_TESTAPPS=ON"
+  ];
+
+  meta = {
+    description = "Ardour-pinned libwebsockets build";
+    homepage = "https://ardour.org/";
+    license = with lib.licenses; [
+      mit
+      publicDomain
+      bsd3
+      asl20
+    ];
+    platforms = [ "aarch64-darwin" ];
+  };
+}
diff --git a/pkgs/by-name/ar/ardour/package.nix b/pkgs/by-name/ar/ardour/package.nix
index 22bd1873cdeb..4d662505bf10 100644
--- a/pkgs/by-name/ar/ardour/package.nix
+++ b/pkgs/by-name/ar/ardour/package.nix
@@ -1,19 +1,25 @@
 {
   lib,
+  callPackage,
   stdenv,
+  stdenvNoCC,
   fetchgit,
   fetchzip,
   alsa-lib,
+  apple-sdk,
   aubio,
   boost,
   cairomm,
   cppunit,
   curl,
+  curlMinimal,
+  darwin,
   dbus,
   doxygen,
   ffmpeg,
   fftw,
   fftwSinglePrec,
+  file,
   flac,
   fluidsynth,
   glibc,
@@ -48,6 +54,7 @@
   perl,
   pkg-config,
   python3,
+  python311,
   qm-dsp,
   readline,
   rubberband,
@@ -65,50 +72,93 @@
   optimize ? true, # disable to print Lua DSP script output to stdout
   videoSupport ? true,
 }:
-stdenv.mkDerivation (
-  finalAttrs:
-  let
-    majorVersion = lib.versions.major finalAttrs.version;
-  in
-  {
-    pname = "ardour";
-    version = "9.2";
-
-    # We can't use `fetchFromGitea` here, as attempting to fetch release archives from git.ardour.org
-    # result in an empty archive. See https://tracker.ardour.org/view.php?id=7328 for more info.
-    src = fetchgit {
-      url = "git://git.ardour.org/ardour/ardour.git";
-      rev = finalAttrs.version;
-      hash = "sha256-zbEfEuWdhlKtYE0gVB/N0dFrcmNoJqgEMuvQ0wdmRpM=";
-    };
+let
+  version = "9.2";
+  majorVersion = lib.versions.major version;
+  isDarwin = stdenv.isDarwin;
 
-    bundledContent = fetchzip {
-      url = "https://web.archive.org/web/20221026200824/http://stuff.ardour.org/loops/ArdourBundledMedia.zip";
-      hash = "sha256-IbPQWFeyMuvCoghFl1ZwZNNcSvLNsH84rGArXnw+t7A=";
-      # archive does not contain a single folder at the root
-      stripRoot = false;
-    };
+  darwinLv2Stack = if isDarwin then callPackage ./ardour-lv2-stack.nix { } else null;
+  aubioForArdour = if isDarwin then callPackage ./aubio-darwin.nix { } else aubio;
+  curlForArdour = if isDarwin then curlMinimal else curl;
+  libwebsocketsForArdour =
+    if isDarwin then callPackage ./libwebsockets-darwin.nix { } else libwebsockets;
+  lilvForArdour = if isDarwin then darwinLv2Stack.lilv else lilv;
+  lv2ForArdour = if isDarwin then darwinLv2Stack.lv2 else lv2;
+  serdForArdour = if isDarwin then darwinLv2Stack.serd else serd;
+  sordForArdour = if isDarwin then darwinLv2Stack.sord else sord;
+  sratomForArdour = if isDarwin then darwinLv2Stack.sratom else sratom;
+  vampPluginSdkForArdour =
+    if isDarwin then callPackage ./vamp-plugin-sdk-darwin.nix { } else vamp-plugin-sdk;
 
-    patches = [
-      # AS=as in the environment causes build failure https://tracker.ardour.org/view.php?id=8096
-      ./as-flags.patch
-      ./default-plugin-search-paths.patch
-    ];
+  src = fetchgit {
+    url = "git://git.ardour.org/ardour/ardour.git";
+    rev = version;
+    hash = "sha256-zbEfEuWdhlKtYE0gVB/N0dFrcmNoJqgEMuvQ0wdmRpM=";
+  };
 
-    # Ardour's wscript requires git revision and date to be available.
-    # Since they are not, let's generate the file manually.
-    postPatch = ''
-      printf '#include "libs/ardour/ardour/revision.h"\nnamespace ARDOUR { const char* revision = "${finalAttrs.version}"; const char* date = ""; }\n' > libs/ardour/revision.cc
+  bundledContent = fetchzip {
+    url = "https://web.archive.org/web/20221026200824/http://stuff.ardour.org/loops/ArdourBundledMedia.zip";
+    hash = "sha256-IbPQWFeyMuvCoghFl1ZwZNNcSvLNsH84rGArXnw+t7A=";
+    stripRoot = false;
+  };
+
+  commonPatches = [
+    ./as-flags.patch
+    ./default-plugin-search-paths.patch
+  ] ++ lib.optional isDarwin ./arm64-fix.patch;
+
+  commonPostPatch =
+    ''
+      printf '#include "libs/ardour/ardour/revision.h"\nnamespace ARDOUR { const char* revision = "${version}"; const char* date = ""; }\n' > libs/ardour/revision.cc
+    ''
+    + lib.optionalString (!isDarwin) ''
       sed 's|/usr/include/libintl.h|${glibc.dev}/include/libintl.h|' -i wscript
+    ''
+    + ''
       patchShebangs ./tools/
       substituteInPlace libs/ardour/video_tools_paths.cc \
         --replace-fail 'ffmpeg_exe = X_("");' 'ffmpeg_exe = X_("${ffmpeg}/bin/ffmpeg");' \
         --replace-fail 'ffprobe_exe = X_("");' 'ffprobe_exe = X_("${ffmpeg}/bin/ffprobe");'
+    ''
+    + lib.optionalString isDarwin ''
+      substituteInPlace wscript \
+        --replace "rev, rev_date = fetch_tarball_revision_date()" "rev, rev_date = '${version}', 'unknown'" \
+        --replace "rev, rev_date = fetch_git_revision_date()" "rev, rev_date = '${version}', 'unknown'"
+      chmod +x waf
     '';
 
+  commonMeta = {
+    description = "Multi-track hard disk recording software";
+    longDescription = ''
+      Ardour is a digital audio workstation (DAW), You can use it to
+      record, edit and mix multi-track audio and midi. Produce your
+      own CDs. Mix video soundtracks. Experiment with new ideas about
+      music and sound.
+
+      Please consider supporting the ardour project financially:
+      https://community.ardour.org/donate
+    '';
+    homepage = "https://ardour.org/";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "ardour${majorVersion}";
+    platforms = lib.platforms.linux ++ [ "aarch64-darwin" ];
+    maintainers = with lib.maintainers; [
+      magnetophon
+      mitchmindtree
+      ryand56
+    ];
+  };
+
+  linuxArdour = stdenv.mkDerivation {
+    pname = "ardour";
+    inherit version src;
+
+    patches = commonPatches;
+    postPatch = commonPostPatch;
+
     nativeBuildInputs = [
       doxygen
-      graphviz # for dot
+      graphviz
       itstool
       makeWrapper
       perl
@@ -119,11 +169,11 @@ stdenv.mkDerivation (
 
     buildInputs = [
       alsa-lib
-      aubio
+      aubioForArdour
       boost
       cairomm
       cppunit
-      curl
+      curlForArdour
       dbus
       ffmpeg
       fftw
@@ -146,13 +196,13 @@ stdenv.mkDerivation (
       libsndfile
       libusb1
       libuv
-      libwebsockets
+      libwebsocketsForArdour
       libxi
       libxml2
       libxslt
-      lilv
+      lilvForArdour
       lrdf
-      lv2
+      lv2ForArdour
       pango
       pangomm
       perl
@@ -160,13 +210,13 @@ stdenv.mkDerivation (
       qm-dsp
       readline
       rubberband
-      serd
-      sord
+      serdForArdour
+      sordForArdour
       soundtouch
-      sratom
+      sratomForArdour
       suil
       taglib
-      vamp-plugin-sdk
+      vampPluginSdkForArdour
       libxinerama
       libxrandr
     ]
@@ -194,62 +244,299 @@ stdenv.mkDerivation (
 
     env = {
       NIX_CFLAGS_COMPILE = toString [
-        # 'ioprio_set' syscall support:
         "-D_GNU_SOURCE"
-        # compiler doesn't find headers without these:
-        "-I${lib.getDev serd}/include/serd-0"
-        "-I${lib.getDev sratom}/include/sratom-0"
-        "-I${lib.getDev sord}/include/sord-0"
+        "-I${lib.getDev serdForArdour}/include/serd-0"
+        "-I${lib.getDev sratomForArdour}/include/sratom-0"
+        "-I${lib.getDev sordForArdour}/include/sord-0"
       ];
       LINKFLAGS = "-lpthread";
     };
 
-    postInstall = ''
-      # wscript does not install these for some reason
-      install -vDm 644 "build/gtk2_ardour/ardour.xml" \
-        -t "$out/share/mime/packages"
-      install -vDm 644 "build/gtk2_ardour/ardour${majorVersion}.desktop" \
-        -t "$out/share/applications"
-      for size in 16 22 32 48 256 512; do
-        install -vDm 644 "gtk2_ardour/resources/Ardour-icon_''${size}px.png" \
-          "$out/share/icons/hicolor/''${size}x''${size}/apps/ardour${majorVersion}.png"
-      done
-      install -vDm 644 "ardour.1"* -t "$out/share/man/man1"
+    postInstall =
+      ''
+        install -vDm 644 "build/gtk2_ardour/ardour.xml" \
+          -t "$out/share/mime/packages"
+        install -vDm 644 "build/gtk2_ardour/ardour${majorVersion}.desktop" \
+          -t "$out/share/applications"
+        for size in 16 22 32 48 256 512; do
+          install -vDm 644 "gtk2_ardour/resources/Ardour-icon_''${size}px.png" \
+            "$out/share/icons/hicolor/''${size}x''${size}/apps/ardour${majorVersion}.png"
+        done
+        install -vDm 644 "ardour.1"* -t "$out/share/man/man1"
 
-      # install additional bundled beats, chords and progressions
-      cp -rp "${finalAttrs.bundledContent}"/* "$out/share/ardour${majorVersion}/media"
-    ''
-    + lib.optionalString videoSupport ''
-      # `harvid` and `xjadeo` must be accessible in `PATH` for video to work.
-      wrapProgram "$out/bin/ardour${majorVersion}" \
-        --prefix PATH : "${
-          lib.makeBinPath [
-            harvid
-            xjadeo
-          ]
-        }"
+        mkdir -p "$out/share/ardour${majorVersion}/media"
+        cp -rp ${bundledContent}/. "$out/share/ardour${majorVersion}/media"
+      ''
+      + lib.optionalString videoSupport ''
+        wrapProgram "$out/bin/ardour${majorVersion}" \
+          --prefix PATH : "${
+            lib.makeBinPath [
+              harvid
+              xjadeo
+            ]
+          }"
+      '';
+
+    meta = commonMeta;
+  };
+
+  darwinArdourBase = stdenv.mkDerivation {
+    pname = "ardour-unwrapped";
+    inherit version src;
+
+    patches = commonPatches;
+    postPatch = commonPostPatch;
+
+    nativeBuildInputs = [
+      itstool
+      perl
+      pkg-config
+      python311
+    ];
+
+    buildInputs = [
+      apple-sdk
+      aubioForArdour
+      boost
+      cairomm
+      cppunit
+      curlForArdour
+      ffmpeg
+      fftw
+      fftwSinglePrec
+      flac
+      fluidsynth
+      glibmm
+      hidapi
+      kissfft
+      libarchive
+      libjack2
+      liblo
+      libltc
+      libogg
+      librdf_rasqal
+      libsamplerate
+      libsigcxx
+      libsndfile
+      libusb1
+      libuv
+      libwebsocketsForArdour
+      libxml2
+      libxslt
+      lilvForArdour
+      lrdf
+      lv2ForArdour
+      pango
+      pangomm
+      perl
+      python311
+      qm-dsp
+      readline
+      rubberband
+      serdForArdour
+      sordForArdour
+      soundtouch
+      sratomForArdour
+      suil
+      taglib
+      vampPluginSdkForArdour
+    ];
+
+    CFLAGS = "-DDISABLE_VISIBILITY";
+    CXXFLAGS = "-DDISABLE_VISIBILITY";
+
+    preConfigure = ''
+      export NIX_CFLAGS_COMPILE="$(pkg-config --cflags sratom-0) $NIX_CFLAGS_COMPILE"
+    '';
+
+    configurePhase = ''
+      runHook preConfigure
+      python3 ./waf configure \
+        --prefix="$out" \
+        --strict \
+        --ptformat \
+        --libjack=weak \
+        --keepflags \
+        ${lib.optionalString stdenv.hostPlatform.isAarch64 "--arm64"} \
+        ${lib.optionalString optimize "--optimize"}
+      runHook postConfigure
     '';
 
-    meta = {
-      description = "Multi-track hard disk recording software";
-      longDescription = ''
-        Ardour is a digital audio workstation (DAW), You can use it to
-        record, edit and mix multi-track audio and midi. Produce your
-        own CDs. Mix video soundtracks. Experiment with new ideas about
-        music and sound.
+    buildPhase = ''
+      runHook preBuild
+      python3 ./waf
+      python3 ./waf i18n
+      runHook postBuild
+    '';
 
-        Please consider supporting the ardour project financially:
-        https://community.ardour.org/donate
-      '';
-      homepage = "https://ardour.org/";
-      license = lib.licenses.gpl2Plus;
-      mainProgram = "ardour9";
-      platforms = lib.platforms.linux;
-      maintainers = with lib.maintainers; [
-        magnetophon
-        mitchmindtree
-        ryand56
-      ];
+    installPhase = ''
+      runHook preInstall
+      python3 ./waf install
+
+      if [ -f build/libs/clearlooks-newer/libclearlooks.dylib ]; then
+        mkdir -p "$out/lib/ardour${majorVersion}/gtkengines/engines"
+        cp build/libs/clearlooks-newer/libclearlooks.dylib \
+          "$out/lib/ardour${majorVersion}/gtkengines/libclearlooks.dylib"
+        ln -sf ../libclearlooks.dylib \
+          "$out/lib/ardour${majorVersion}/gtkengines/engines/libclearlooks.so"
+      fi
+
+      runHook postInstall
+    '';
+
+    meta = commonMeta;
+  };
+
+  darwinArdour = stdenvNoCC.mkDerivation {
+    pname = "ardour";
+    inherit version;
+
+    dontUnpack = true;
+    dontPatchShebangs = true;
+
+    nativeBuildInputs = [
+      darwin.cctools
+      file
+      makeWrapper
+      python3
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      cp -a ${darwinArdourBase}/. "$out/"
+      chmod -R u+w "$out"
+
+      ardourLib="$out/lib/ardour${majorVersion}"
+      baseRoot="${darwinArdourBase}"
+      buildPrefix="/source/build/libs/"
+      bundledLibDir="$ardourLib/bundled"
+
+      if [ -d "$ardourLib" ]; then
+        mkdir -p "$bundledLibDir"
+        export ardourLib bundledLibDir out
+
+        python3 ${./copy-tree-macho-deps.py}
+
+        while IFS= read -r -d "" macho; do
+          if ! file -b "$macho" | grep -q "Mach-O"; then
+            continue
+          fi
+
+          machoDir="$(dirname "$macho")"
+
+          case "$macho" in
+            *.dylib)
+              install_name_tool -id "@loader_path/$(basename "$macho")" "$macho"
+              ;;
+          esac
+
+          while IFS= read -r dep; do
+            target=""
+
+            case "$dep" in
+              "$baseRoot"/*)
+                target="$out/''${dep#"$baseRoot"/}"
+                ;;
+              "$out"/*)
+                target="$dep"
+                ;;
+              /nix/store/*)
+                depBase="$(basename "$dep")"
+                if [ -f "$bundledLibDir/$depBase" ]; then
+                  target="$bundledLibDir/$depBase"
+                fi
+                ;;
+              *"$buildPrefix"*)
+                depBase="$(basename "$dep")"
+                target="$(find -L "$ardourLib" -name "$depBase" | head -n 1)"
+                ;;
+            esac
+
+            if [ -n "$target" ]; then
+              relTarget="$(python3 -c 'import os, sys; print(os.path.relpath(sys.argv[1], sys.argv[2]))' "$target" "$machoDir")"
+              install_name_tool -change "$dep" "@loader_path/$relTarget" "$macho"
+            elif [ "''${dep#"$baseRoot"/}" != "$dep" ] || [ "''${dep#"$buildPrefix"}" != "$dep" ]; then
+              echo "warning: no installed Mach-O match for $dep in $macho" >&2
+            fi
+          done < <(otool -L "$macho" | tail -n +2 | awk '{print $1}')
+        done < <(find "$ardourLib" -type f \( -perm -111 -o -name "*.dylib" \) -print0)
+      fi
+
+      if [ -d "$out/share/ardour${majorVersion}/media" ]; then
+        cp -rp ${bundledContent}/. "$out/share/ardour${majorVersion}/media"
+      fi
+
+      if [ -d "$out/lib/ardour${majorVersion}/LV2" ]; then
+        while IFS= read -r -d "" ttl; do
+          bundleName="$(basename "$(dirname "$ttl")")"
+          installDir="$out/lib/ardour${majorVersion}/LV2/$bundleName"
+          mkdir -p "$installDir"
+          cp "$ttl" "$installDir/"
+        done < <(find ${darwinLv2Stack.lv2}/lib/lv2 -mindepth 2 -maxdepth 2 -type f -name "*.ttl" -print0)
+      fi
+
+      for script in \
+        "$out/bin/ardour${majorVersion}" \
+        "$out/bin/ardour${majorVersion}-lua" \
+        "$out/bin/ardour${majorVersion}-export" \
+        "$out/bin/ardour${majorVersion}-new_session" \
+        "$out/bin/ardour${majorVersion}-new_empty_session" \
+        "$out/lib/ardour${majorVersion}/utils/ardour-util.sh"
+      do
+        [ -f "$script" ] || continue
+
+        substituteInPlace "$script" \
+          --replace "${darwinArdourBase}/share/ardour${majorVersion}" '$_ardour_root/share/ardour${majorVersion}' \
+          --replace "${darwinArdourBase}/etc/ardour${majorVersion}" '$_ardour_root/etc/ardour${majorVersion}' \
+          --replace "${darwinArdourBase}/lib/ardour${majorVersion}" '$_ardour_root/lib/ardour${majorVersion}'
+      done
+
+      for script in \
+        "$out/bin/ardour${majorVersion}" \
+        "$out/bin/ardour${majorVersion}-lua" \
+        "$out/bin/ardour${majorVersion}-export" \
+        "$out/bin/ardour${majorVersion}-new_session" \
+        "$out/bin/ardour${majorVersion}-new_empty_session"
+      do
+        [ -f "$script" ] || continue
+
+        tmp="$TMPDIR/$(basename "$script").wrapped"
+        {
+          printf '%s\n' '#!/bin/sh'
+          printf '%s\n' '_script_dir="$(CDPATH= cd -- "$(dirname "$0")" && pwd)"'
+          printf '%s\n' '_ardour_root="$(CDPATH= cd -- "$_script_dir/.." && pwd)"'
+          sed '1d' "$script"
+        } > "$tmp"
+        mv "$tmp" "$script"
+        chmod +x "$script"
+      done
+
+      if [ -f "$out/lib/ardour${majorVersion}/utils/ardour-util.sh" ]; then
+        tmp="$TMPDIR/ardour-util.sh.wrapped"
+        {
+          printf '%s\n' '#!/bin/sh'
+          printf '%s\n' '_script_dir="$(CDPATH= cd -- "$(dirname "$0")" && pwd)"'
+          printf '%s\n' '_ardour_root="$(CDPATH= cd -- "$_script_dir/../../.." && pwd)"'
+          sed '1d' "$out/lib/ardour${majorVersion}/utils/ardour-util.sh"
+        } > "$tmp"
+        mv "$tmp" "$out/lib/ardour${majorVersion}/utils/ardour-util.sh"
+        chmod +x "$out/lib/ardour${majorVersion}/utils/ardour-util.sh"
+      fi
+
+      ${lib.optionalString videoSupport ''
+        wrapProgram "$out/bin/ardour${majorVersion}" \
+          --prefix PATH : "${lib.makeBinPath [ harvid ]}"
+      ''}
+
+      runHook postInstall
+    '';
+
+    passthru = {
+      unwrapped = darwinArdourBase;
     };
-  }
-)
+
+    meta = commonMeta;
+  };
+in
+if isDarwin then darwinArdour else linuxArdour
diff --git a/pkgs/by-name/ar/ardour/vamp-plugin-sdk-darwin.nix b/pkgs/by-name/ar/ardour/vamp-plugin-sdk-darwin.nix
new file mode 100644
index 000000000000..150af0d8bf0a
--- /dev/null
+++ b/pkgs/by-name/ar/ardour/vamp-plugin-sdk-darwin.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fixDarwinDylibNames,
+  libsndfile,
+  pkg-config,
+}:
+stdenv.mkDerivation rec {
+  pname = "vamp-plugin-sdk";
+  version = "2.9.0";
+
+  src = fetchurl {
+    url = "https://ardour.org/files/deps/vamp-plugin-sdk-${version}.tar.gz";
+    hash = "sha256-typ474/4qSfcLtfmbs9MYtIyaKXXTQLaJb4rjQA0EJk=";
+  };
+
+  nativeBuildInputs = [
+    fixDarwinDylibNames
+    pkg-config
+  ];
+
+  buildInputs = [ libsndfile ];
+
+  # https://github.com/vamp-plugins/vamp-plugin-sdk/issues/12
+  enableParallelBuilding = false;
+
+  makeFlags = [
+    "AR:=$(AR)"
+    "RANLIB:=$(RANLIB)"
+    "LINK_SDK_DYNAMIC=-dynamiclib"
+    "PLUGIN_EXT=.dylib"
+    "VAMP_HOSTSDK_DYNAMIC_EXTENSION=.dylib"
+    "VAMP_SDK_DYNAMIC_EXTENSION=.dylib"
+  ] ++ lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) "-o test";
+
+  postInstall = ''
+    for dylib in "$out"/lib/*.so; do
+      if [ -f "$dylib" ]; then
+        mv "$dylib" "''${dylib%.so}.dylib"
+      fi
+    done
+
+    install_name_tool -id "$out/lib/libvamp-sdk.dylib" "$out/lib/libvamp-sdk.dylib"
+    install_name_tool -id "$out/lib/libvamp-hostsdk.dylib" "$out/lib/libvamp-hostsdk.dylib"
+  '';
+
+  meta = {
+    description = "Audio processing plugin system for descriptive audio analysis plugins";
+    homepage = "https://vamp-plugins.org/";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.marcweber ];
+    platforms = [ "aarch64-darwin" ];
+  };
+}
