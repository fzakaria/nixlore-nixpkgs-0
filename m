From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] socalabs-piano: init at 1.0.8
Date: Sat, 15 Nov 2025 12:04:50 +0000
Message-ID: <461894.patch.997dc00f387d@nixpkgs.nixlore.dev>
In-Reply-To: <461894@nixpkgs.nixlore.dev>
References: <461894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461894/commits/997dc00f387de6f6b558c0be10fe04c27fc2cbd8
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/socalabs-piano/package.nix | 141 +++++++++++++++++++++
 1 file changed, 141 insertions(+)
 create mode 100644 pkgs/by-name/so/socalabs-piano/package.nix

diff --git a/pkgs/by-name/so/socalabs-piano/package.nix b/pkgs/by-name/so/socalabs-piano/package.nix
new file mode 100644
index 000000000000..773afcbc739a
--- /dev/null
+++ b/pkgs/by-name/so/socalabs-piano/package.nix
@@ -0,0 +1,141 @@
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
+  expat,
+  freetype,
+  fontconfig,
+  curl,
+  alsa-lib,
+
+  buildStandalone ? false, # TODO: `__structuredAttrs` breaks standalone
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
+stdenv.mkDerivation (finalAttrs: {
+  name = "socalabs-piano";
+  version = "1.0.8";
+
+  src = fetchFromGitHub {
+    owner = "FigBug";
+    repo = "piano";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/tikuRtigVNgAzCkG+4HOrOvh/SJFl7DHY3dovzoC88=";
+    fetchSubmodules = true;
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
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  cmakeFlags = [
+    "--preset ninja-gcc"
+    (lib.cmakeBool "JUCE_COPY_PLUGIN_AFTER_BUILD" false)
+
+    (lib.cmakeFeature "CMAKE_EXE_LINKER_FLAGS" "-L${lib.getLib curl}/lib")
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
+    pushd Piano_artefacts/Release
+      ${lib.optionalString buildStandalone ''
+        install -Dm755 Standalone/Piano -t $out/bin
+      ''}
+
+      ${lib.optionalString buildVST3 ''
+        mkdir -p $out/lib/vst3
+        cp -r VST3/Piano.vst3 $out/lib/vst3
+      ''}
+
+      ${lib.optionalString buildLV2 ''
+        mkdir -p $out/lib/lv2
+        cp -r LV2/Piano.lv2 $out/lib/lv2
+      ''}
+    popd
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  desktopItems = lib.optional buildStandalone (makeDesktopItem {
+    type = "Application";
+    name = "socalabs-piano";
+    desktopName = "Socalabs Piano";
+    comment = "Socalabs Piano Plugin (Standalone)";
+    exec = "Piano";
+    categories = [
+      "Audio"
+      "AudioVideo"
+    ];
+  });
+
+  meta = {
+    description = "Digital waveguide piano physical model with VST and command line interface";
+    homepage = "https://socalabs.com/synths/piano/";
+    platforms = [ "x86_64-linux" ];
+    license = [ lib.licenses.bsd3 ];
+    maintainers = [ lib.maintainers.mrtnvgr ];
+  }
+  // lib.optionalAttrs buildStandalone {
+    mainProgram = "Piano";
+  };
+})
