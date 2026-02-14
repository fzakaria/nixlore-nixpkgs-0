From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] guitarix: move to by-name/
Date: Sat, 14 Feb 2026 06:59:51 +0000
Message-ID: <490317.patch.dd48657bdd16@nixpkgs.nixlore.dev>
In-Reply-To: <490317@nixpkgs.nixlore.dev>
References: <490317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490317/commits/dd48657bdd16714f6750ca94d559b4669563e627
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/guitarix/default.nix | 142 -------------------
 pkgs/by-name/gu/guitarix/package.nix         | 142 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              |   4 -
 3 files changed, 142 insertions(+), 146 deletions(-)
 delete mode 100644 pkgs/applications/audio/guitarix/default.nix
 create mode 100644 pkgs/by-name/gu/guitarix/package.nix

diff --git a/pkgs/applications/audio/guitarix/default.nix b/pkgs/applications/audio/guitarix/default.nix
deleted file mode 100644
index 54ff0ff5538c..000000000000
--- a/pkgs/applications/audio/guitarix/default.nix
+++ /dev/null
@@ -1,142 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  avahi,
-  bluez,
-  boost,
-  curl,
-  eigen,
-  faust,
-  fftw,
-  gettext,
-  glib,
-  glib-networking,
-  glibmm,
-  adwaita-icon-theme,
-  gsettings-desktop-schemas,
-  gtk3,
-  gtkmm3,
-  hicolor-icon-theme,
-  intltool,
-  ladspaH,
-  libjack2,
-  libsndfile,
-  lilv,
-  lrdf,
-  lv2,
-  pkg-config,
-  python3,
-  sassc,
-  serd,
-  sord,
-  sratom,
-  wafHook,
-  wrapGAppsHook3,
-  zita-convolver,
-  zita-resampler,
-  optimizationSupport ? false, # Enable support for native CPU extensions
-}:
-
-let
-  inherit (lib) optional;
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "guitarix";
-  version = "0.47.0";
-
-  src = fetchFromGitHub {
-    owner = "brummer10";
-    repo = "guitarix";
-    rev = "V${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-YQqcpdehfC9UE1OowC1/YUw2eWgbLWMbAJ3V5tVmtiU=";
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/trunk";
-
-  nativeBuildInputs = [
-    gettext
-    hicolor-icon-theme
-    intltool
-    pkg-config
-    python3
-    wafHook
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    avahi
-    bluez
-    boost
-    curl
-    eigen
-    faust
-    fftw
-    glib
-    glib-networking.out
-    glibmm
-    adwaita-icon-theme
-    gsettings-desktop-schemas
-    gtk3
-    gtkmm3
-    ladspaH
-    libjack2
-    libsndfile
-    lilv
-    lrdf
-    lv2
-    sassc
-    serd
-    sord
-    sratom
-    zita-convolver
-    zita-resampler
-  ];
-
-  wafConfigureFlags = [
-    "--no-font-cache-update"
-    "--shared-lib"
-    "--no-desktop-update"
-    "--enable-nls"
-    "--install-roboto-font"
-  ]
-  ++ optional optimizationSupport "--optimization";
-
-  env.NIX_CFLAGS_COMPILE = toString [ "-fpermissive" ];
-
-  meta = {
-    description = "Virtual guitar amplifier for Linux running with JACK";
-    mainProgram = "guitarix";
-    longDescription = ''
-        guitarix is a virtual guitar amplifier for Linux running with
-      JACK (Jack Audio Connection Kit). It is free as in speech and
-      free as in beer. Its free sourcecode allows to build it for
-      other UNIX-like systems also, namely for BSD and for MacOSX.
-
-        It takes the signal from your guitar as any real amp would do:
-      as a mono-signal from your sound card. Your tone is processed by
-      a main amp and a rack-section. Both can be routed separately and
-      deliver a processed stereo-signal via JACK. You may fill the
-      rack with effects from more than 25 built-in modules spanning
-      from a simple noise-gate to brain-slashing modulation-fx like
-      flanger, phaser or auto-wah. Your signal is processed with
-      minimum latency. On any properly set-up Linux-system you do not
-      need to wait for more than 10 milli-seconds for your playing to
-      be delivered, processed by guitarix.
-
-        guitarix offers the range of sounds you would expect from a
-      full-featured universal guitar-amp. You can get crisp
-      clean-sounds, nice overdrive, fat distortion and a diversity of
-      crazy sounds never heard before.
-    '';
-    homepage = "https://github.com/brummer10/guitarix";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      lord-valen
-      anderscs
-    ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/gu/guitarix/package.nix b/pkgs/by-name/gu/guitarix/package.nix
new file mode 100644
index 000000000000..55cc36dfde98
--- /dev/null
+++ b/pkgs/by-name/gu/guitarix/package.nix
@@ -0,0 +1,142 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  avahi,
+  bluez,
+  boost,
+  curl,
+  eigen,
+  faust,
+  fftwSinglePrec,
+  gettext,
+  glib,
+  glib-networking,
+  glibmm,
+  adwaita-icon-theme,
+  gsettings-desktop-schemas,
+  gtk3,
+  gtkmm3,
+  hicolor-icon-theme,
+  intltool,
+  ladspaH,
+  libjack2,
+  libsndfile,
+  lilv,
+  lrdf,
+  lv2,
+  pkg-config,
+  python3,
+  sassc,
+  serd,
+  sord,
+  sratom,
+  wafHook,
+  wrapGAppsHook3,
+  zita-convolver,
+  zita-resampler,
+  optimizationSupport ? false, # Enable support for native CPU extensions
+}:
+
+let
+  inherit (lib) optional;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "guitarix";
+  version = "0.47.0";
+
+  src = fetchFromGitHub {
+    owner = "brummer10";
+    repo = "guitarix";
+    rev = "V${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-YQqcpdehfC9UE1OowC1/YUw2eWgbLWMbAJ3V5tVmtiU=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/trunk";
+
+  nativeBuildInputs = [
+    gettext
+    hicolor-icon-theme
+    intltool
+    pkg-config
+    python3
+    wafHook
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    avahi
+    bluez
+    boost
+    curl
+    eigen
+    faust
+    fftwSinglePrec
+    glib
+    glib-networking.out
+    glibmm
+    adwaita-icon-theme
+    gsettings-desktop-schemas
+    gtk3
+    gtkmm3
+    ladspaH
+    libjack2
+    libsndfile
+    lilv
+    lrdf
+    lv2
+    sassc
+    serd
+    sord
+    sratom
+    zita-convolver
+    zita-resampler
+  ];
+
+  wafConfigureFlags = [
+    "--no-font-cache-update"
+    "--shared-lib"
+    "--no-desktop-update"
+    "--enable-nls"
+    "--install-roboto-font"
+  ]
+  ++ optional optimizationSupport "--optimization";
+
+  env.NIX_CFLAGS_COMPILE = toString [ "-fpermissive" ];
+
+  meta = {
+    description = "Virtual guitar amplifier for Linux running with JACK";
+    mainProgram = "guitarix";
+    longDescription = ''
+        guitarix is a virtual guitar amplifier for Linux running with
+      JACK (Jack Audio Connection Kit). It is free as in speech and
+      free as in beer. Its free sourcecode allows to build it for
+      other UNIX-like systems also, namely for BSD and for MacOSX.
+
+        It takes the signal from your guitar as any real amp would do:
+      as a mono-signal from your sound card. Your tone is processed by
+      a main amp and a rack-section. Both can be routed separately and
+      deliver a processed stereo-signal via JACK. You may fill the
+      rack with effects from more than 25 built-in modules spanning
+      from a simple noise-gate to brain-slashing modulation-fx like
+      flanger, phaser or auto-wah. Your signal is processed with
+      minimum latency. On any properly set-up Linux-system you do not
+      need to wait for more than 10 milli-seconds for your playing to
+      be delivered, processed by guitarix.
+
+        guitarix offers the range of sounds you would expect from a
+      full-featured universal guitar-amp. You can get crisp
+      clean-sounds, nice overdrive, fat distortion and a diversity of
+      crazy sounds never heard before.
+    '';
+    homepage = "https://github.com/brummer10/guitarix";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      lord-valen
+      anderscs
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2c1855d358d7..79d485ffe518 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9589,10 +9589,6 @@ with pkgs;
     pulseaudioSupport = false;
   };
 
-  guitarix = callPackage ../applications/audio/guitarix {
-    fftw = fftwSinglePrec;
-  };
-
   tshark = wireshark-cli;
   wireshark-cli = wireshark.override { withQt = false; };
 
