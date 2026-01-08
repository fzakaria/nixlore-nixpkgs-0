From: "l1npengtul" <l1npengtul@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] socalabs-wavetable: init at 1.0.23
Date: Thu, 08 Jan 2026 15:47:56 +0000
Message-ID: <478112.patch.5e80f3bf3c5b@nixpkgs.nixlore.dev>
In-Reply-To: <478112@nixpkgs.nixlore.dev>
References: <478112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478112/commits/5e80f3bf3c5b215369e1784e5cafbd601cca6569
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/so/socalabs-wavetable/package.nix | 153 ++++++++++++++++++
 1 file changed, 153 insertions(+)
 create mode 100644 pkgs/by-name/so/socalabs-wavetable/package.nix

diff --git a/pkgs/by-name/so/socalabs-wavetable/package.nix b/pkgs/by-name/so/socalabs-wavetable/package.nix
new file mode 100644
index 000000000000..b8c135090c9e
--- /dev/null
+++ b/pkgs/by-name/so/socalabs-wavetable/package.nix
@@ -0,0 +1,153 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  cmake,
+  pkg-config,
+  alsa-lib,
+  copyDesktopItems,
+  makeDesktopItem,
+  libX11,
+  libXcomposite,
+  libXcursor,
+  libXinerama,
+  libXrandr,
+  libXtst,
+  libXdmcp,
+  libXext,
+  xvfb,
+  freetype,
+  fontconfig,
+  expat,
+  libGL,
+  libjack2,
+  curl,
+  ninja,
+  writableTmpDirAsHomeHook,
+  nix-update-script,
+  # Disable VST building by default, since its unfree
+  enableVST2 ? false,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "socalabs-wavetable";
+  version = "1.0.23";
+
+  src = fetchFromGitHub {
+    owner = "FigBug";
+    repo = "Wavetable";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-uQPa2+MT03s9vHbCOlI2QBBACu9jTRVT8kYO5G64AjY=";
+    fetchSubmodules = true;
+    preFetch = ''
+      # can't clone using ssh
+      export GIT_CONFIG_COUNT=1
+      export GIT_CONFIG_KEY_0=url.https://github.com/.insteadOf
+      export GIT_CONFIG_VALUE_0=git@github.com:
+    '';
+  };
+
+  desktopItems = [
+    (makeDesktopItem {
+      type = "Application";
+      name = "socalabs-wavetable";
+      desktopName = "Socalabs Wavetable";
+      comment = "Socalabs 2 Oscillator Wavetable Plugin (Standalone)";
+      exec = "Wavetable";
+      categories = [
+        "Audio"
+        "AudioVideo"
+      ];
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    copyDesktopItems
+    ninja
+    writableTmpDirAsHomeHook
+  ];
+
+  buildInputs = [
+    alsa-lib
+    libX11
+    libXcomposite
+    libXcursor
+    libXinerama
+    libXrandr
+    libXtst
+    libXdmcp
+    libXext
+    xvfb
+    libGL
+    libjack2
+    freetype
+    fontconfig
+    expat
+    curl
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "JUCE_COPY_PLUGIN_AFTER_BUILD" false)
+    "--preset ninja-gcc"
+  ];
+
+  patchPhase = ''
+    substituteInPlace CMakeLists.txt \
+    --replace-fail 'FORMATS Standalone VST VST3 AU LV2' 'FORMATS Standalone ${lib.optionalString enableVST2 "VST"} VST3 LV2'
+
+    # we need to patch JUCE itself to enable jack MIDI support
+    # please https://github.com/juce-framework/JUCE/issues/952
+    # TODO: remove when juce updates :D
+    substituteInPlace modules/juce/modules/juce_audio_devices/native/juce_Midi_linux.cpp \
+    --replace-fail "port = client.createPort (portName, forInput, false);" "port = client.createPort (portName, forInput, true);"
+  '';
+
+  strictDeps = true;
+
+  preBuild = ''
+    cd ../Builds/ninja-gcc
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/vst3 $out/lib/lv2 $out/bin
+
+    ${lib.optionalString enableVST2 ''
+      mkdir -p $out/lib/vst
+      cp -r Wavetable_artefacts/Release/VST/libWavetable.so $out/lib/vst
+    ''}
+
+    cp -r Wavetable_artefacts/Release/LV2/Wavetable.lv2 $out/lib/lv2
+    cp -r Wavetable_artefacts/Release/VST3/Wavetable.vst3 $out/lib/vst3
+
+    install -Dm555 Wavetable_artefacts/Release/Standalone/Wavetable $out/bin
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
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
+  meta = {
+    description = "Socalabs 2 Oscillator Flexible Wavetable Plugin";
+    homepage = "https://socalabs.com/synths/wavetable/";
+    mainProgram = "Wavetable";
+    platforms = lib.platforms.linux;
+    license = [ lib.licenses.bsd3 ] ++ lib.optional enableVST2 lib.licenses.unfree;
+    maintainers = [ lib.maintainers.l1npengtul ];
+  };
+})
