From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] socalabs-wavetable: init at 0-unstable-2025-11-14
Date: Sun, 16 Nov 2025 14:05:27 +0000
Message-ID: <462243.patch.b25809085862@nixpkgs.nixlore.dev>
In-Reply-To: <462243@nixpkgs.nixlore.dev>
References: <462243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462243/commits/b25809085862765f731d2b9d01d4377f1e42fbd3
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/so/socalabs-wavetable/package.nix | 144 ++++++++++++++++++
 1 file changed, 144 insertions(+)
 create mode 100644 pkgs/by-name/so/socalabs-wavetable/package.nix

diff --git a/pkgs/by-name/so/socalabs-wavetable/package.nix b/pkgs/by-name/so/socalabs-wavetable/package.nix
new file mode 100644
index 000000000000..250412b4f2c9
--- /dev/null
+++ b/pkgs/by-name/so/socalabs-wavetable/package.nix
@@ -0,0 +1,144 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  cmake,
+  ninja,
+  pkg-config,
+  writableTmpDirAsHomeHook,
+  copyDesktopItems,
+  makeDesktopItem,
+  libx11,
+  libxrandr,
+  libxinerama,
+  libxext,
+  libxcursor,
+  freetype,
+  fontconfig,
+  curl,
+  alsa-lib,
+  expat,
+
+  buildStandalone ? true,
+  buildVST3 ? true,
+  buildLV2 ? true,
+}:
+
+let
+  cmakeFormats = [
+    (lib.optionalString buildStandalone "Standalone")
+    (lib.optionalString buildVST3 "VST3")
+    (lib.optionalString buildLV2 "LV2")
+  ];
+in
+
+stdenv.mkDerivation {
+  pname = "socalabs-wavetable";
+  version = "0-unstable-2025-11-14";
+
+  src = fetchFromGitHub {
+    owner = "FigBug";
+    repo = "Wavetable";
+    rev = "49ef84e93ac11ec9e3f92304e35bb730ce767b39";
+    fetchSubmodules = true;
+    hash = "sha256-i1XCDBeakcyysdvAAqa/H3QQDN9p1pgFRuJZp8aX1s8=";
+
+    preFetch = ''
+      export GIT_CONFIG_COUNT=1
+      export GIT_CONFIG_KEY_0=url.https://github.com/.insteadOf
+      export GIT_CONFIG_VALUE_0=git@github.com:
+    '';
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "FORMATS Standalone VST VST3 AU LV2" "FORMATS ${lib.concatStringsSep " " cmakeFormats}"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    writableTmpDirAsHomeHook
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    libx11
+    libxcursor
+    libxrandr
+    libxinerama
+    libxext
+    freetype
+    fontconfig
+    expat
+    alsa-lib
+    curl
+  ];
+
+  cmakeFlags = [
+    "--preset ninja-gcc"
+    (lib.cmakeBool "JUCE_COPY_PLUGIN_AFTER_BUILD" false)
+  ];
+
+  # Fontconfig error: Cannot load default config file: No such file: (null)
+  env.FONTCONFIG_FILE = "${fontconfig.out}/etc/fonts/fonts.conf";
+
+  preBuild = "cd ../Builds/ninja-gcc";
+
+  installPhase = ''
+    runHook preInstall
+
+    pushd Wavetable_artefacts/Release
+      ${lib.optionalString buildStandalone ''
+        install -Dm755 Standalone/Wavetable -t $out/bin
+      ''}
+
+      ${lib.optionalString buildVST3 ''
+        mkdir -p $out/lib/vst3
+        cp -r VST3/Wavetable.vst3 $out/lib/vst3
+      ''}
+
+      ${lib.optionalString buildLV2 ''
+        mkdir -p $out/lib/lv2
+        cp -r LV2/Wavetable.lv2 $out/lib/lv2
+      ''}
+    popd
+
+    runHook postInstall
+  '';
+
+  # Needed for standalone
+  NIX_LDFLAGS = [
+    "-lX11"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  desktopItems = [
+    (makeDesktopItem {
+      type = "Application";
+      name = "socalabs-wavetable";
+      desktopName = "Socalabs Wavetable";
+      comment = "Socalabs Wavetable Plugin (Standalone)";
+      exec = "Wavetable";
+      categories = [
+        "Audio"
+        "AudioVideo"
+      ];
+    })
+  ];
+
+  meta = {
+    description = "Socalabs wavetable synth";
+    homepage = "https://socalabs.com/synths/wavetable";
+    platforms = [ "x86_64-linux" ];
+    license = [ lib.licenses.bsd3 ];
+    maintainers = [ lib.maintainers.mrtnvgr ];
+    mainProgram = lib.optionalString buildStandalone "Wavetable";
+  }
+  // lib.optionalAttrs buildStandalone {
+    mainProgram = "Wavetable";
+  };
+}
