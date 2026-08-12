From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] gst_all_1.gst-plugins-bad: refactor meson flags
Date: Wed, 12 Aug 2026 11:53:51 +0000
Message-ID: <551844.patch.e3ac1e12eef5@nixpkgs.nixlore.dev>
In-Reply-To: <551844@nixpkgs.nixlore.dev>
References: <551844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551844/commits/e3ac1e12eef56b9cbb312e5f2719fb4a7cb1a978
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/gstreamer/bad/default.nix       | 221 +++++++++---------
 1 file changed, 115 insertions(+), 106 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index d0ecc9ffb662..4299e613e7fc 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -112,6 +112,7 @@
   guiSupport ? false,
   gst-plugins-bad,
   apple-sdk_gstreamer,
+  libexif,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -277,23 +278,66 @@ stdenv.mkDerivation (finalAttrs: {
     apple-sdk_gstreamer
   ];
 
+  checkInputs = [
+    # for jifmux test, optional
+    libexif
+  ];
+
   mesonFlags = [
-    "-Dexamples=disabled" # requires many dependencies and probably not useful for our users
-    "-Dglib_debug=disabled" # cast checks should be disabled on stable releases
-
-    "-Damfcodec=disabled" # Windows-only
-    "-Dandroidmedia=disabled" # Requires Android system.
-    "-Davtp=disabled"
-    "-Dcuda-nvmm=disabled"
-    "-Ddirectshow=disabled" # Windows-only
-    "-Dqt6d3d11=disabled" # Windows-only
-    "-Ddts=disabled" # required `libdca` library not packaged in nixpkgs as of writing, and marked as "BIG FAT WARNING: libdca is still in early development"
-    "-Dzbar=${if enableZbar then "enabled" else "disabled"}"
-    "-Dfaac=${if faacSupport then "enabled" else "disabled"}"
-    "-Diqa=disabled" # required `dssim` library not packaging in nixpkgs as of writing, also this is AGPL so update license when adding support
-    "-Dlcevcencoder=disabled" # not packaged in nixpkgs as of writing
-    "-Dmagicleap=disabled" # required `ml_audio` library not packaged in nixpkgs as of writing
-    "-Dmsdk=disabled" # not packaged in nixpkgs as of writing / no Windows support
+    (lib.mesonBool "gst_play_tests" false)
+  ]
+  ++ lib.mapAttrsToList lib.mesonEnable {
+    tests = finalAttrs.finalPackage.doCheck;
+    tools = true;
+    examples = false; # requires many dependencies and probably not useful for our users
+    glib_debug = false; # cast checks should be disabled on stable releases
+
+    # needs gstcuda to be enabled which is Linux-only
+    doc = enableDocumentation && stdenv.hostPlatform.isLinux;
+
+    # Windows-only
+    amfcodec = false;
+    directshow = false;
+    qt6d3d11 = false;
+
+    # Android-only
+    androidmedia = false;
+    avtp = false;
+
+    cuda-nvmm = false;
+    zbar = enableZbar;
+    faac = faacSupport;
+    magicleap = false; # required `ml_audio` library not packaged in nixpkgs as of writing
+    msdk = false; # not packaged in nixpkgs as of writing / no Windows support
+    nvcomp = false;
+    nvdswrapper = false;
+    openni2 = false; # not packaged in nixpkgs as of writing
+    opensles = false; # not packaged in nixpkgs as of writing
+    svthevcenc = false; # required `SvtHevcEnc` library not packaged in nixpkgs as of writing
+    svtjpegxs = false; # not packaged in nixpkgs as of writing
+    teletext = false;
+    tinyalsa = false;
+    voamrwbenc = false;
+    vulkan = false; # Linux-only, and we haven't figured out yet which of the vulkan nixpkgs it needs
+    wasapi = false; # not packaged in nixpkgs as of writing / no Windows support
+    wasapi2 = false; # not packaged in nixpkgs as of writing / no Windows support
+    wpe = false; # required `wpe-webkit` library not packaged in nixpkgs as of writing
+    wpe2 = false;
+    gs = false; # depends on `google-cloud-cpp`
+    onnx = false;
+    openaptx = true; # since gstreamer-1.20.1 `libfreeaptx` is supported for circumventing the dubious license conflict with `libopenaptx`
+    opencv = opencvSupport; # Reduces rebuild size when `config.cudaSupport = true`
+    aja = ajaSupport;
+    microdns = microdnsSupport;
+    bluez = bluezSupport;
+    openh264 = openh264Support;
+    lcevcencoder = false; # not packaged in nixpkgs as of writing
+    lcevcdecoder = lcevcdecSupport;
+    ldac = ldacbtSupport;
+    webrtc = true;
+    webrtcdsp = webrtcAudioProcessingSupport;
+    isac = webrtcAudioProcessingSupport;
+
     # As of writing, with `libmpcdec` in `buildInputs` we get
     #   "Could not find libmpcdec header files, but Musepack was enabled via options"
     # This is likely because nixpkgs has the header in libmpc/mpcdec.h
@@ -304,100 +348,65 @@ stdenv.mkDerivation (finalAttrs: {
     # Fixing it likely requires to first figure out with upstream which one
     # is needed, and then patching upstream to find it (though it probably
     # already works on Arch?).
-    "-Dmusepack=disabled"
-    "-Dnvcomp=disabled"
-    "-Dnvdswrapper=disabled"
-    "-Dopenni2=disabled" # not packaged in nixpkgs as of writing
-    "-Dopensles=disabled" # not packaged in nixpkgs as of writing
-    "-Dsvthevcenc=disabled" # required `SvtHevcEnc` library not packaged in nixpkgs as of writing
-    "-Dsvtjpegxs=disabled" # not packaged in nixpkgs as of writing
-    "-Dteletext=disabled" # required `zvbi` library not packaged in nixpkgs as of writing
-    "-Dtinyalsa=disabled" # not packaged in nixpkgs as of writing
-    "-Dvoamrwbenc=disabled" # required `vo-amrwbenc` library not packaged in nixpkgs as of writing
-    "-Dvulkan=disabled" # Linux-only, and we haven't figured out yet which of the vulkan nixpkgs it needs
-    "-Dwasapi=disabled" # not packaged in nixpkgs as of writing / no Windows support
-    "-Dwasapi2=disabled" # not packaged in nixpkgs as of writing / no Windows support
-    "-Dwpe=disabled" # required `wpe-webkit` library not packaged in nixpkgs as of writing
-    "-Dwpe2=disabled"
-    "-Dgs=disabled" # depends on `google-cloud-cpp`
-    "-Donnx=disabled" # depends on `libonnxruntime` not packaged in nixpkgs as of writing
-    "-Dopenaptx=enabled" # since gstreamer-1.20.1 `libfreeaptx` is supported for circumventing the dubious license conflict with `libopenaptx`
-    "-Dopencv=${if opencvSupport then "enabled" else "disabled"}" # Reduces rebuild size when `config.cudaSupport = true`
-    "-Daja=${if ajaSupport then "enabled" else "disabled"}"
-    "-Dmicrodns=${if microdnsSupport then "enabled" else "disabled"}"
-    "-Dbluez=${if bluezSupport then "enabled" else "disabled"}"
-    (lib.mesonEnable "openh264" openh264Support)
-    (lib.mesonEnable "doc" enableDocumentation)
-    (lib.mesonEnable "directfb" false)
-    (lib.mesonEnable "lcevcdecoder" lcevcdecSupport)
-    (lib.mesonEnable "ldac" ldacbtSupport)
-    (lib.mesonEnable "webrtcdsp" webrtcAudioProcessingSupport)
-    (lib.mesonEnable "isac" webrtcAudioProcessingSupport)
-  ]
-  ++ lib.mapAttrsToList lib.mesonEnable {
+    musepack = false;
+
+    # directfb can't be added to buildInputs due to dependency cycle
+    # gst-plugins-bad -> directfb -> sdl12-compat -> sdl2-compat -> sdl3 -> zenity -> gtk4 -> gst-plugins-bad
+    directfb = false;
+
     mpeghdec = false; # mpeghdec not packaged
     tflite = false;
-  }
-  ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
-    "-Ddoc=disabled" # needs gstcuda to be enabled which is Linux-only
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isLinux || !stdenv.hostPlatform.isx86) [
-    "-Dnvcodec=disabled" # Linux-only, broken on non-x86
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isLinux || !gst-plugins-base.waylandEnabled) [
-    "-Dva=disabled" # see comment on `libva` in `buildInputs`
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "-Daja=disabled"
-    "-Dchromaprint=disabled"
-    "-Dflite=disabled"
-    "-Dkms=disabled" # renders to libdrm output
-    "-Dlv2=disabled"
-    "-Dsbc=disabled"
-    "-Dspandsp=disabled"
-    "-Ddvb=disabled"
-    "-Dfbdev=disabled"
-    "-Duvcgadget=disabled" # requires gudev
-    "-Duvch264=disabled" # requires gudev
-    "-Dv4l2codecs=disabled" # requires gudev
-    "-Dladspa=disabled" # requires lrdf
-  ]
-  ++
-    lib.optionals
-      (!stdenv.hostPlatform.isLinux || !stdenv.hostPlatform.isx86_64 || !gst-plugins-base.waylandEnabled)
-      [
-        "-Dqsv=disabled" # Linux (and Windows) x86 only, makes va required
-      ]
-  ++ lib.optionals (!gst-plugins-base.glEnabled) [
-    "-Dgl=disabled"
-  ]
-  ++ lib.optionals (!guiSupport) [
-    "-Dgtk3=disabled" # Wayland-based GTK sink
-  ]
-  ++ lib.optionals (!gst-plugins-base.waylandEnabled) [
-    "-Dwayland=disabled"
-  ]
-  ++ lib.optionals (!gst-plugins-base.glEnabled) [
+
+    # Linux (and Windows) x86 only, makes va required
+    qsv =
+      stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64 && gst-plugins-base.waylandEnabled;
+
+    gl = gst-plugins-base.glEnabled;
     # `applemedia/videotexturecache.h` requires `gst/gl/gl.h`,
     # but its meson build system does not declare the dependency.
-    "-Dapplemedia=disabled"
-  ]
-  ++ (
-    if enableGplPlugins then
-      [
-        "-Dgpl=enabled"
-      ]
-    else
-      [
-        "-Ddts=disabled"
-        "-Dfaad=disabled"
-        "-Diqa=disabled"
-        "-Dmpeg2enc=disabled"
-        "-Dmplex=disabled"
-        "-Dresindvd=disabled"
-        "-Dx265=disabled"
-      ]
-  );
+    applemedia = gst-plugins-base.glEnabled;
+
+    gtk3 = guiSupport;
+    wayland = gst-plugins-base.waylandEnabled;
+
+    # Linux-only, broken on non-x86
+    nvcodec = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86;
+
+    va = gst-plugins-base.waylandEnabled && lib.meta.availableOn stdenv.hostPlatform libva;
+
+    gpl = enableGplPlugins;
+
+    faad = enableGplPlugins;
+    mpeg2enc = enableGplPlugins;
+    mplex = enableGplPlugins;
+    resindvd = enableGplPlugins;
+    x265 = enableGplPlugins;
+
+    # NOTE:
+    # The following plugins are explicitly mentioned here for reference even though they are always disabled
+    # because they would make the package (A)GPL if they ever get included in the future
+
+    # required `libdca` library not packaged in nixpkgs as of writing
+    dts = false;
+
+    # required `dssim` library not packaging in nixpkgs as of writing,
+    # also this is AGPL so update license when adding support
+    iqa = false;
+  }
+  ++ lib.map (f: lib.mesonEnable f (!stdenv.hostPlatform.isDarwin)) [
+    "chromaprint"
+    "flite"
+    "kms" # renders to libdrm output
+    "lv2"
+    "sbc"
+    "spandsp"
+    "dvb"
+    "fbdev"
+    "uvcgadget" # requires gudev
+    "uvch264" # requires gudev
+    "v4l2codecs" # requires gudev
+    "ladspa" # requires lrdf
+  ];
 
   postPatch = ''
     patchShebangs \
