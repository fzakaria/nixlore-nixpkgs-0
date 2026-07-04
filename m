From: "Aaron Honeycutt" <aaron.honeycutt@yorkspacesystems.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] easyspeak: init at 0.8.0
Date: Sat, 04 Jul 2026 20:47:22 +0000
Message-ID: <538487.patch.42a85974d7e4@nixpkgs.nixlore.dev>
In-Reply-To: <538487@nixpkgs.nixlore.dev>
References: <538487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538487/commits/42a85974d7e4f232ab7dc6f4b0096c6160c5737a
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easyspeak-lang-en/package.nix | 83 +++++++++++++++++++
 pkgs/by-name/ea/easyspeak/package.nix         | 75 +++++++++++++++++
 2 files changed, 158 insertions(+)
 create mode 100644 pkgs/by-name/ea/easyspeak-lang-en/package.nix
 create mode 100644 pkgs/by-name/ea/easyspeak/package.nix

diff --git a/pkgs/by-name/ea/easyspeak-lang-en/package.nix b/pkgs/by-name/ea/easyspeak-lang-en/package.nix
new file mode 100644
index 000000000000..5b90ec6d6e86
--- /dev/null
+++ b/pkgs/by-name/ea/easyspeak-lang-en/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+
+let
+  whisperRev = "3d3d5dee26484f91867d81cb899cfcf72b96be6c";
+  whisperBase = "https://huggingface.co/Systran/faster-whisper-base.en/resolve/${whisperRev}";
+
+  whisperFile =
+    name: hash:
+    fetchurl {
+      url = "${whisperBase}/${name}";
+      inherit hash;
+    };
+
+  whisperFiles = {
+    "config.json" = whisperFile "config.json" "sha256-87w4Ien8dqJ7rlOOEa5bZ33N01K0YAQpznlR05hWmus=";
+    "model.bin" = whisperFile "model.bin" "sha256-KhZpJVOaFgBfFP8yg1n5ua253E+2Mbs7InUmhi6T4u8=";
+    "tokenizer.json" =
+      whisperFile "tokenizer.json" "sha256-kpxSUkCUNtzhs4p10au8teEy0XDY4yTk4E7ZFfotIt8=";
+    "vocabulary.txt" =
+      whisperFile "vocabulary.txt" "sha256-/3dYh0bTolldMqtbaf/XuVziRBrFdTPLZvw+tXWhFc8=";
+  };
+
+  piperBase = "https://huggingface.co/rhasspy/piper-voices/resolve/v1.0.0/en/en_US/amy/medium";
+
+  piperOnnx = fetchurl {
+    url = "${piperBase}/en_US-amy-medium.onnx";
+    hash = "sha256-s6bke1e4x/vmoM4lGBYaUPWanN2KUINcAssCvdYgbBg=";
+  };
+
+  piperJson = fetchurl {
+    url = "${piperBase}/en_US-amy-medium.onnx.json";
+    hash = "sha256-laI+tNQpCdON9zu5rH9F9Zfb/N4tG/lSb96vVGaXfXc=";
+  };
+
+in
+stdenvNoCC.mkDerivation {
+  pname = "easyspeak-lang-en";
+  version = "1.0.0";
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/models/whisper/base.en" "$out/models/piper"
+
+    ${lib.concatStringsSep "\n    " (
+      lib.mapAttrsToList (
+        name: file: "ln -s ${file} \"$out/models/whisper/base.en/${name}\""
+      ) whisperFiles
+    )}
+
+    ln -s ${piperOnnx} "$out/models/piper/en_US-amy-medium.onnx"
+    ln -s ${piperJson} "$out/models/piper/en_US-amy-medium.onnx.json"
+
+    runHook postInstall
+  '';
+
+  passthru.models = {
+    whisper = "models/whisper/base.en";
+    piper = "models/piper/en_US-amy-medium.onnx";
+  };
+
+  meta = {
+    description = "English speech models for EasySpeak (Whisper base.en + Piper en_US-amy-medium)";
+    homepage = "https://easyspeak.dev";
+    license = [
+      lib.licenses.mit
+      lib.licenses.cc-by-sa-40
+    ];
+    maintainers = [ lib.maintainers.ahoneybun ];
+    platforms = lib.platforms.linux;
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+  };
+}
diff --git a/pkgs/by-name/ea/easyspeak/package.nix b/pkgs/by-name/ea/easyspeak/package.nix
new file mode 100644
index 000000000000..9ae1139ac123
--- /dev/null
+++ b/pkgs/by-name/ea/easyspeak/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  python314Packages,
+  fetchFromGitHub,
+
+  pulseaudio,
+  piper-tts,
+  sound-theme-freedesktop,
+  easyspeak-lang-en,
+
+  makeWrapper,
+}:
+
+python314Packages.buildPythonPackage (finalAttrs: {
+  pname = "easyspeak";
+  version = "0.8.0";
+  __structuredAttrs = true;
+  strictDeps = true;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ctsdownloads";
+    repo = "easyspeak";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-gITbTDSqOt0g+ofvvfO1idQM4Mfz7kEh9T43X2IyRvo=";
+  };
+
+  build-system = with python314Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = with python314Packages; [
+    evdev
+    faster-whisper
+    jeepney
+    numpy
+    onnxruntime
+    opencv4
+    pyaudio
+    pyopen-wakeword
+  ];
+
+  pythonRemoveDeps = [
+    "evdev-binary"
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  postFixup = ''
+    wrapProgram $out/bin/easyspeak \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          pulseaudio
+          piper-tts
+        ]
+      } \
+      --prefix XDG_DATA_DIRS : "${sound-theme-freedesktop}/share" \
+      --set LC_ALL C.UTF-8 \
+      --set EASYSPEAK_SOUNDS_DIR "${sound-theme-freedesktop}/share/sounds/freedesktop/stereo" \
+      --set EASYSPEAK_WHISPER_MODEL "${easyspeak-lang-en}/${easyspeak-lang-en.models.whisper}" \
+      --set EASYSPEAK_PIPER_MODEL "${easyspeak-lang-en}/${easyspeak-lang-en.models.piper}"
+  '';
+
+  meta = {
+    description = "Voice control for Linux desktops. Fully local, no cloud, Wayland-native.";
+    homepage = "https://easyspeak.dev";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.ahoneybun ];
+    platforms = lib.platforms.linux;
+    mainProgram = "easyspeak";
+  };
+})
