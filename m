From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] socalabs-loser-ports: init at 0-unstable-2025-09-01
Date: Mon, 17 Nov 2025 11:11:18 +0000
Message-ID: <462546.patch.a628fe1708e6@nixpkgs.nixlore.dev>
In-Reply-To: <462546@nixpkgs.nixlore.dev>
References: <462546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462546/commits/a628fe1708e691ee209e3e23450f86588e062f77
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../so/socalabs-loser-ports/package.nix       | 142 ++++++++++++++++++
 .../use-plugin-formats.diff                   |  48 ++++++
 2 files changed, 190 insertions(+)
 create mode 100644 pkgs/by-name/so/socalabs-loser-ports/package.nix
 create mode 100644 pkgs/by-name/so/socalabs-loser-ports/use-plugin-formats.diff

diff --git a/pkgs/by-name/so/socalabs-loser-ports/package.nix b/pkgs/by-name/so/socalabs-loser-ports/package.nix
new file mode 100644
index 000000000000..8f27e06f6aef
--- /dev/null
+++ b/pkgs/by-name/so/socalabs-loser-ports/package.nix
@@ -0,0 +1,142 @@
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
+  libx11,
+  libxcursor,
+  libxrandr,
+  libxinerama,
+  libxext,
+  freetype,
+  fontconfig,
+  expat,
+  alsa-lib,
+  curl,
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
+  pname = "socalabs-loser-ports";
+  version = "0-unstable-2025-09-01";
+
+  src = fetchFromGitHub {
+    owner = "FigBug";
+    repo = "LoserPorts";
+    rev = "eeeff7eedd6456224a92ba8fad968abbcec628f3";
+    hash = "sha256-u1Q2Vx/aebvtRryqegYFr8eqTigjpRvc7Wc6jD+fLUU=";
+    fetchSubmodules = true;
+
+    preFetch = ''
+      export GIT_CONFIG_COUNT=1
+      export GIT_CONFIG_KEY_0=url.https://github.com/.insteadOf
+      export GIT_CONFIG_VALUE_0=git@github.com:
+    '';
+  };
+
+  patches = [ ./use-plugin-formats.diff ];
+
+  postPatch = ''
+    substituteInPlace plugins/*/CMakeLists.txt \
+      --replace-fail "juce::juce_recommended_lto_flags" "# no lto"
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
+    (lib.cmakeFeature "PLUGIN_FORMATS" (lib.concatStringsSep ";" cmakeFormats))
+  ];
+
+  # Fontconfig error: Cannot load default config file: No such file: (null)
+  env.FONTCONFIG_FILE = "${fontconfig.out}/etc/fonts/fonts.conf";
+
+  preBuild = "cd ../Builds/ninja-gcc";
+
+  installPhase =
+    let
+      plugins = [
+        "SimpleVerb"
+        "StereoEnhancer"
+        "StereoProcessor"
+      ];
+
+      mkPlugin = plugin: ''
+        pushd ${plugin}/${plugin}_artefacts/Release
+          ${lib.optionalString buildStandalone ''
+            install -Dm755 Standalone/${plugin} -t $out/bin
+          ''}
+
+          ${lib.optionalString buildVST3 ''
+            mkdir -p $out/lib/vst3
+            cp -r VST3/${plugin}.vst3 $out/lib/vst3
+          ''}
+
+          ${lib.optionalString buildLV2 ''
+            mkdir -p $out/lib/lv2
+            cp -r LV2/${plugin}.lv2 $out/lib/lv2
+          ''}
+        popd
+      '';
+    in
+    ''
+      runHook preInstall
+
+      pushd plugins
+        ${lib.concatStringsSep "\n" (map mkPlugin plugins)}
+      popd
+
+      runHook postInstall
+    '';
+
+  # Needed for standalone
+  NIX_LDFLAGS = [
+    "-lX11"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Various plugins by Michael Gruhn ported to JUCE";
+    homepage = "https://github.com/FigBug/LoserPorts";
+    platforms = [ "x86_64-linux" ];
+    license = [ lib.licenses.bsd3 ];
+    maintainers = [ lib.maintainers.mrtnvgr ];
+  };
+}
diff --git a/pkgs/by-name/so/socalabs-loser-ports/use-plugin-formats.diff b/pkgs/by-name/so/socalabs-loser-ports/use-plugin-formats.diff
new file mode 100644
index 000000000000..2852257b0e20
--- /dev/null
+++ b/pkgs/by-name/so/socalabs-loser-ports/use-plugin-formats.diff
@@ -0,0 +1,48 @@
+--- a/plugins/SimpleVerb/CMakeLists.txt
++++ b/plugins/SimpleVerb/CMakeLists.txt
+@@ -12,12 +12,7 @@ juce_add_plugin(SimpleVerb
+   COMPANY_WEBSITE "www.socalabs.com"
+   COMPANY_EMAIL "info@socalabs.com"
+ 
+-  FORMATS
+-    "VST3"
+-    "AU"
+-    "Standalone"
+-    "VST"
+-    "LV2"
++  FORMATS "${PLUGIN_FORMATS}"
+   PLUGIN_NAME "SimpleVerb"
+   DESCRIPTION "SimpleVerb"
+   PLUGIN_MANUFACTURER_CODE "Soca"
+--- a/plugins/StereoEnhancer/CMakeLists.txt
++++ b/plugins/StereoEnhancer/CMakeLists.txt
+@@ -12,12 +12,7 @@ juce_add_plugin(StereoEnhancer
+   COMPANY_WEBSITE "www.socalabs.com"
+   COMPANY_EMAIL "info@socalabs.com"
+ 
+-  FORMATS
+-    "VST3"
+-    "AU"
+-    "Standalone"
+-    "VST"
+-    "LV2"
++  FORMATS "${PLUGIN_FORMATS}"
+   PLUGIN_NAME "StereoEnhancer"
+   DESCRIPTION "StereoEnhancer"
+   PLUGIN_MANUFACTURER_CODE "Soca"
+--- a/plugins/StereoProcessor/CMakeLists.txt
++++ b/plugins/StereoProcessor/CMakeLists.txt
+@@ -12,12 +12,7 @@ juce_add_plugin(StereoProcessor
+   COMPANY_WEBSITE "www.socalabs.com"
+   COMPANY_EMAIL "info@socalabs.com"
+ 
+-  FORMATS
+-    "VST3"
+-    "AU"
+-    "Standalone"
+-    "VST"
+-    "LV2"
++  FORMATS "${PLUGIN_FORMATS}"
+   PLUGIN_NAME "StereoProcessor"
+   DESCRIPTION "StereoProcessor"
+   PLUGIN_MANUFACTURER_CODE "Soca"
