From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] socalabs-organ: init at 1.0.7
Date: Sat, 15 Nov 2025 06:15:36 +0000
Message-ID: <461829.patch.a316a9ddc7c6@nixpkgs.nixlore.dev>
In-Reply-To: <461829@nixpkgs.nixlore.dev>
References: <461829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461829/commits/a316a9ddc7c696641c193a0cc9fa99d1c80da3e3
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../so/socalabs-organ/fix-strcasecmp.diff     |  12 ++
 pkgs/by-name/so/socalabs-organ/package.nix    | 153 ++++++++++++++++++
 2 files changed, 165 insertions(+)
 create mode 100644 pkgs/by-name/so/socalabs-organ/fix-strcasecmp.diff
 create mode 100644 pkgs/by-name/so/socalabs-organ/package.nix

diff --git a/pkgs/by-name/so/socalabs-organ/fix-strcasecmp.diff b/pkgs/by-name/so/socalabs-organ/fix-strcasecmp.diff
new file mode 100644
index 000000000000..46bf2bed4442
--- /dev/null
+++ b/pkgs/by-name/so/socalabs-organ/fix-strcasecmp.diff
@@ -0,0 +1,12 @@
+diff --git a/plugin/setBfree/src/tonegen.c b/plugin/setBfree/src/tonegen.c
+index 314a302..132bf7a 100644
+--- a/plugin/setBfree/src/tonegen.c
++++ b/plugin/setBfree/src/tonegen.c
+@@ -29,6 +29,7 @@
+ #include <stdio.h>
+ #include <stdlib.h>
+ #include <string.h>
++#include <strings.h>
+ 
+ #include "global_inst.h"
+ #include "main.h"
diff --git a/pkgs/by-name/so/socalabs-organ/package.nix b/pkgs/by-name/so/socalabs-organ/package.nix
new file mode 100644
index 000000000000..d07102c56637
--- /dev/null
+++ b/pkgs/by-name/so/socalabs-organ/package.nix
@@ -0,0 +1,153 @@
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
+  libxcursor,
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
+stdenv.mkDerivation (finalAttrs: {
+  pname = "socalabs-organ";
+  version = "1.0.7";
+
+  src = fetchFromGitHub {
+    owner = "FigBug";
+    repo = "Organ";
+
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rTWT3iW3b21/uyl70ezjAH9htxvbcy0KYUYe3703bEM=";
+
+    fetchSubmodules = true;
+
+    preFetch = ''
+      export GIT_CONFIG_COUNT=1
+      export GIT_CONFIG_KEY_0=url.https://github.com/.insteadOf
+      export GIT_CONFIG_VALUE_0=git@github.com:
+    '';
+  };
+
+  patches = [
+    ./fix-strcasecmp.diff
+  ];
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
+    pushd Organ_artefacts/Release
+      ${lib.optionalString buildStandalone ''
+        install -Dm755 Standalone/Organ -t $out/bin
+      ''}
+
+      ${lib.optionalString buildVST3 ''
+        mkdir -p $out/lib/vst3
+        cp -r VST3/Organ.vst3 $out/lib/vst3
+      ''}
+
+      ${lib.optionalString buildLV2 ''
+        mkdir -p $out/lib/lv2
+        cp -r LV2/Organ.lv2 $out/lib/lv2
+      ''}
+
+      mkdir -p $out/lib/clap
+      cp -r CLAP/Organ.clap $out/lib/clap
+    popd
+
+    runHook postInstall
+  '';
+
+  # JUCE dlopens these at runtime, standalone executable crashes without them
+  NIX_LDFLAGS = [ "-lX11" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  desktopItems = [
+    (makeDesktopItem {
+      type = "Application";
+      name = "socalabs-organ";
+      desktopName = "Socalabs Organ";
+      comment = "Socalabs Electric Organ Emulation Plugin (Standalone)";
+      exec = "Organ";
+      categories = [
+        "Audio"
+        "AudioVideo"
+      ];
+    })
+  ];
+
+  meta = {
+    description = "Electric organ emulation based on setBfree";
+    homepage = "https://socalabs.com/synths/organ/";
+    platforms = [ "x86_64-linux" ];
+    license = [ lib.licenses.bsd3 ];
+    maintainers = [ lib.maintainers.mrtnvgr ];
+  }
+  // lib.optionalAttrs buildStandalone {
+    mainProgram = "Organ";
+  };
+})
