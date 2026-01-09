From: "l1npengtul" <l1npengtul@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gearmulator: init at 2.1.1
Date: Fri, 09 Jan 2026 06:55:04 +0000
Message-ID: <478311.patch.fc68b03d7fd0@nixpkgs.nixlore.dev>
In-Reply-To: <478311@nixpkgs.nixlore.dev>
References: <478311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478311/commits/fc68b03d7fd087db6d2d61feaa7d217d5c5e1495
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gearmulator/package.nix | 156 ++++++++++++++++++++++++
 1 file changed, 156 insertions(+)
 create mode 100644 pkgs/by-name/ge/gearmulator/package.nix

diff --git a/pkgs/by-name/ge/gearmulator/package.nix b/pkgs/by-name/ge/gearmulator/package.nix
new file mode 100644
index 000000000000..22ce18b7d6ba
--- /dev/null
+++ b/pkgs/by-name/ge/gearmulator/package.nix
@@ -0,0 +1,156 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  cmake,
+  pkg-config,
+  alsa-lib,
+  libx11,
+  libxcomposite,
+  libxcursor,
+  libxinerama,
+  libxrandr,
+  libxtst,
+  libxdmcp,
+  libxext,
+  xvfb,
+  freetype,
+  fontconfig,
+  libGL,
+  libjack2,
+  curl,
+  expat,
+  vst2-sdk,
+  nix-update-script,
+  makeDesktopItem,
+  copyDesktopItems,
+  writableTmpDirAsHomeHook,
+  # disable since its unfree
+  enableVST2 ? false,
+}:
+let
+  plugins = [
+    "JE8086"
+    "NodalRed2x"
+    "Osirus"
+    "OsirusFX"
+    "OsTIrus"
+    "OsTIrusFX"
+    "Vavra"
+    "VavraFX"
+    "Xenia"
+    "XeniaFX"
+  ];
+  desktopItems = map (
+    pl:
+    (makeDesktopItem {
+      type = "Application";
+      name = "${lib.toLower pl}";
+      desktopName = "${pl} - DSP56300";
+      comment = "Low Level Emulation of ${pl} (DSP56300)";
+      categories = [
+        "Audio"
+        "AudioVideo"
+      ];
+    })
+  ) plugins;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gearmulator";
+  version = "2.1.1";
+  inherit desktopItems;
+
+  src = fetchFromGitHub {
+    owner = "dsp56300";
+    repo = "gearmulator";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-Q9cjYdf4sQ3ciF1yh3JpfEaGWVZjQPdBzbZjsOcSP1k=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    copyDesktopItems
+    writableTmpDirAsHomeHook
+  ];
+
+  buildInputs = [
+    alsa-lib
+    libx11
+    libxcomposite
+    libxcursor
+    libxinerama
+    libxrandr
+    libxtst
+    libxdmcp
+    libxext
+    xvfb
+    libGL
+    libjack2
+    freetype
+    fontconfig
+    curl
+    expat
+  ];
+
+  postPatch = ''
+    ${lib.optionalString enableVST2 ''
+      ln -s ${vst2-sdk}/pluginterfaces source/vstsdk2.4.2/
+      ln -s ${vst2-sdk}/public.sdk source/vstsdk2.4.2/
+    ''}
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeBool "gearmulator_BUILD_JUCEPLUGIN" true)
+    (lib.cmakeBool "gearmulator_BUILD_JUCEPLUGIN_VST2" enableVST2)
+    (lib.cmakeBool "gearmulator_BUILD_JUCEPLUGIN_VST3" true)
+    (lib.cmakeBool "gearmulator_BUILD_JUCEPLUGIN_Standalone" true)
+    (lib.cmakeBool "gearmulator_BUILD_JUCEPLUGIN_CLAP" true)
+    (lib.cmakeBool "gearmulator_BUILD_JUCEPLUGIN_LV2" true)
+    (lib.cmakeBool "gearmulator_BUILD_FX_PLUGIN" true)
+    (lib.cmakeBool "gearmulator_BUILD_JUCEPLUGIN_AU" false)
+  ];
+
+  strictDeps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/vst3 $out/lib/clap $out/lib/lv2 $out/bin
+
+    cp -r /build/source/bin/plugins/Release/CLAP/* $out/lib/clap
+    cp -r /build/source/bin/plugins/Release/LV2/* $out/lib/lv2
+    cp -r /build/source/bin/plugins/Release/Standalone/* $out/bin
+    cp -r /build/source/bin/plugins/Release/VST3/* $out/lib/vst3
+    ${lib.optionalString enableVST2 ''
+      mkdir -p $out/lib/vst
+      cp -r /build/source/bin/plugins/Release/VST/* $out/lib/vst
+    ''}
+
+     runHook postInstall
+  '';
+
+  NIX_LDFLAGS = (
+    toString [
+      "-lX11"
+      "-lXext"
+      "-lXcomposite"
+      "-lXcursor"
+      "-lXinerama"
+      "-lXrandr"
+      "-lXtst"
+      "-lXdmcp"
+    ]
+  );
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Low Level Emulation of classic VA synths & effects of the late 90s/2000s by emulating the used ICs";
+    homepage = "https://dsp56300.wordpress.com/";
+    platforms = lib.platforms.linux;
+    license = [ lib.licenses.gpl3 ] ++ lib.optional enableVST2 lib.licenses.unfree;
+    maintainers = [ lib.maintainers.l1npengtul ];
+  };
+})
